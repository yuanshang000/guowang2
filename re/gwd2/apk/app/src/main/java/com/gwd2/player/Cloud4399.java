package com.gwd2.player;

import android.util.Base64;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.zip.Deflater;
import java.util.zip.Inflater;

/**
 * 4399 云存档客户端（协议来自 4399 平台控制器 ctrl_mo_v4.swf 的 ctrl4399.proxy.SaveProxy）。
 *
 * 与电脑版共用同一份云端存档：gameid=100011479，api=save.api.4399.com。
 * 协议字段：
 *  - gamekey = md5(md5(gameid + KEY_SALT + gameid)).substr(4,16)
 *  - 三重 md5 签名 verify（见各方法）
 *  - save data = base64( zlib( AMF3 字符串(存档字符串) ) )
 */
public class Cloud4399 {
    private static final String GAME_ID = "100011479";
    private static final String SALT_A = "SDALPlsldlnSLWPElsdslSE";
    private static final String SALT_B = "PKslsO";
    private static final String KEY_SALT = "LPislKLodlLKKOSNlSDOAADLKADJAOADALAklsd";
    private static final String REFER = "https://www.4399.com/";
    private static final String UA = "Mozilla/5.0 (Linux; Android 13; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/120.0 Mobile Safari/537.36";

    private static final Cloud4399 INSTANCE = new Cloud4399();

    public static Cloud4399 get() {
        return INSTANCE;
    }

    private String gameKey;
    private volatile String cookie = "";
    private boolean tokenUnavailable = false;
    private boolean sessionUnavailable = false;
    private final Map<String, String> sessionCache = new HashMap<>();

    private Cloud4399() {
    }

    /** 4399 存档接口需要登录态（Pauth 等 cookie），由 WebView 登录后提供。 */
    public void setCookie(String c) {
        cookie = (c == null) ? "" : c;
    }

    // ---------- hash / encoding helpers ----------
    private static String md5(String s) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] d = md.digest(s.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder(d.length * 2);
            for (byte b : d) sb.append(Character.forDigit((b >> 4) & 0xF, 16)).append(Character.forDigit(b & 0xF, 16));
            return sb.toString();
        } catch (Exception e) {
            return "";
        }
    }

    private static String md5x3(String s) {
        return md5(md5(md5(s)));
    }

    private String gameKey() {
        if (gameKey == null) {
            String h = md5(md5(GAME_ID + KEY_SALT + GAME_ID));
            gameKey = h.length() >= 20 ? h.substring(4, 20) : h;
        }
        return gameKey;
    }

    // ---------- HTTP ----------
    private String post(String urlStr, LinkedHashMap<String, String> form) {
        HttpURLConnection c = null;
        long t0 = System.currentTimeMillis();
        String shortUrl = urlStr.length() > 70 ? urlStr.substring(0, 70) : urlStr;
        DebugLog.log("HTTP > " + shortUrl + " bodyLen=" + form.toString().length());
        try {
            StringBuilder sb = new StringBuilder();
            for (Map.Entry<String, String> e : form.entrySet()) {
                if (sb.length() > 0) sb.append('&');
                sb.append(URLEncoder.encode(e.getKey(), "UTF-8")).append('=')
                  .append(URLEncoder.encode(e.getValue() == null ? "" : e.getValue(), "UTF-8"));
            }
            byte[] body = sb.toString().getBytes(StandardCharsets.UTF_8);
            URL url = new URL(urlStr);
            c = (HttpURLConnection) url.openConnection();
            c.setConnectTimeout(8000);
            c.setReadTimeout(12000);
            c.setRequestMethod("POST");
            c.setDoOutput(true);
            c.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
            c.setRequestProperty("User-Agent", UA);
            c.setRequestProperty("Referer", REFER);
            c.setRequestProperty("Origin", "https://www.4399.com");
            if (cookie != null && !cookie.isEmpty()) {
                c.setRequestProperty("Cookie", cookie);
            }
            c.setFixedLengthStreamingMode(body.length);
            OutputStream os = c.getOutputStream();
            os.write(body);
            os.flush();
            os.close();
            int code = c.getResponseCode();
            DebugLog.log("HTTP code=" + code + " dt=" + (System.currentTimeMillis() - t0));
            InputStream is = code >= 400 ? c.getErrorStream() : c.getInputStream();
            if (is == null) return "";
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = is.read(buf)) > 0) bo.write(buf, 0, n);
            is.close();
            String res = new String(bo.toByteArray(), StandardCharsets.UTF_8).trim();
            DebugLog.log("HTTP < len=" + res.length() + " totalMs=" + (System.currentTimeMillis() - t0));
            return res;
        } catch (Exception e) {
            DebugLog.log("HTTP ex " + e + " dt=" + (System.currentTimeMillis() - t0));
            return "";
        } finally {
            if (c != null) try { c.disconnect(); } catch (Exception ignored) {}
        }
    }

    // ---------- AMF3 / zlib / base64 ----------
    // AMF3 U29：每字节 7 位数据 + 最高位续位，高位组在前（大端序，与 Flash ByteArray.writeObject 一致）
    private static void writeU29(ByteArrayOutputStream out, int v) {
        if (v < 0x80) {
            out.write(v);
        } else if (v < 0x4000) {
            out.write(((v >> 7) & 0x7F) | 0x80);
            out.write(v & 0x7F);
        } else if (v < 0x200000) {
            out.write(((v >> 14) & 0x7F) | 0x80);
            out.write(((v >> 7) & 0x7F) | 0x80);
            out.write(v & 0x7F);
        } else {
            out.write(((v >> 21) & 0x7F) | 0x80);
            out.write(((v >> 14) & 0x7F) | 0x80);
            out.write(((v >> 7) & 0x7F) | 0x80);
            out.write(v & 0x7F);
        }
    }

    private static int readU29(byte[] raw, int[] posRef) {
        int pos = posRef[0];
        int u = 0;
        int count = 0;
        while (pos < raw.length && count < 4) {
            int b = raw[pos++] & 0xFF;
            u = (u << 7) | (b & 0x7F);
            count++;
            if ((b & 0x80) == 0) break;
        }
        posRef[0] = pos;
        return u;
    }

    private static String encodeData(String data) {
        try {
            byte[] utf = data.getBytes(StandardCharsets.UTF_8);
            ByteArrayOutputStream amf = new ByteArrayOutputStream();
            amf.write(0x06); // AMF3 String marker
            writeU29(amf, (utf.length << 1) | 1);
            amf.write(utf);
            byte[] raw = amf.toByteArray();

            Deflater def = new Deflater();
            def.setInput(raw);
            def.finish();
            ByteArrayOutputStream z = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            while (!def.finished()) {
                int n = def.deflate(buf);
                if (n > 0) z.write(buf, 0, n);
            }
            def.end();
            return Base64.encodeToString(z.toByteArray(), Base64.NO_WRAP);
        } catch (Exception e) {
            return "";
        }
    }

    private static String decodeData(String b64) {
        try {
            byte[] comp = Base64.decode(b64, Base64.DEFAULT);
            Inflater inf = new Inflater();
            inf.setInput(comp);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            while (!inf.finished()) {
                int n = inf.inflate(buf);
                if (n == 0) {
                    if (inf.needsInput() || inf.needsDictionary()) break;
                } else {
                    out.write(buf, 0, n);
                }
            }
            inf.end();
            byte[] raw = out.toByteArray();
            if (raw.length < 2 || (raw[0] & 0xFF) != 0x06) return "";
            int[] posRef = new int[]{1};
            int u = readU29(raw, posRef);
            if ((u & 1) == 0) return ""; // reference, not inline
            int len = u >>> 1;
            int pos = posRef[0];
            if (pos + len > raw.length) len = raw.length - pos;
            return new String(raw, pos, len, StandardCharsets.UTF_8);
        } catch (Exception e) {
            return "";
        }
    }

    // ---------- 4399 save api ----------
    private static boolean err(String r) {
        return r == null || r.isEmpty() || r.startsWith("Error") || r.startsWith("<");
    }

    private String getSession(String uid) {
        if (sessionUnavailable) return "";
        String cached = sessionCache.get(uid);
        if (cached != null && !cached.isEmpty()) return cached;
        LinkedHashMap<String, String> f = new LinkedHashMap<>();
        f.put("gameid", GAME_ID);
        f.put("uid", uid);
        f.put("gamekey", gameKey());
        f.put("verify", md5x3(SALT_A + gameKey() + uid + GAME_ID + SALT_B));
        f.put("refer", REFER);
        String r = post("https://save.api.4399.com/?ac=get_session&ran=" + (long) (Math.random() * 100000), f);
        // 4399 现在主要靠登录 cookie 鉴权；get_session 可能返回 "-1"/Error，此时用空 session 即可
        if (err(r) || r.equals("-1")) {
            sessionUnavailable = true;
            return "";
        }
        sessionCache.put(uid, r);
        return r;
    }

    private String getToken(String uid) {
        if (tokenUnavailable) return "";
        LinkedHashMap<String, String> f = new LinkedHashMap<>();
        f.put("gameid", GAME_ID);
        f.put("uid", uid);
        String r = post("https://save.api.4399.com/index.php?ac=get_token&ran=" + (long) (Math.random() * 100000), f);
        // 新接口下 get_token 可能返回空；此时以 token="" 继续（已实测 get_list/get/save 均可工作）
        if (err(r)) {
            tokenUnavailable = true;
            return "";
        }
        return r;
    }

    /** 返回原始 4399 get_list JSON（数组），无存档返回 "0"；失败返回 ""。 */
    public String list(String uid) {
        if (uid == null || uid.isEmpty()) return "";
        String token = getToken(uid);
        LinkedHashMap<String, String> f = new LinkedHashMap<>();
        f.put("gameid", GAME_ID);
        f.put("uid", uid);
        f.put("token", token);
        f.put("gamekey", gameKey());
        f.put("verify", md5x3(SALT_A + gameKey() + uid + GAME_ID + token + SALT_B));
        String r = post("https://save.api.4399.com/?ac=get_list", f);
        if (err(r)) return "";
        return r;
    }

    /** 读取某个槽（0-7）的存档字符串（已解码 AMF3 字符串），没有返回 ""。 */
    public String get(String uid, int index) {
        if (uid == null || uid.isEmpty()) return "";
        String token = getToken(uid);
        String session = getSession(uid);
        LinkedHashMap<String, String> f = new LinkedHashMap<>();
        f.put("gameid", GAME_ID);
        f.put("uid", uid);
        f.put("index", String.valueOf(index));
        f.put("token", token);
        f.put("gamekey", gameKey());
        f.put("verify", md5x3(SALT_A + index + gameKey() + uid + GAME_ID + token + SALT_B));
        f.put("session", session);
        f.put("refer", REFER);
        String r = post("https://save.api.4399.com/?ac=get", f);
        if (err(r) || r.equals("0")) return "";
        try {
            JSONObject jo = new JSONObject(r);
            String status = jo.optString("status", "0");
            if (!status.isEmpty() && !status.equals("0")) return "";
            String b64 = jo.optString("data", "");
            if (b64.isEmpty()) return "";
            return decodeData(b64);
        } catch (Exception e) {
            return "";
        }
    }

    /** 保存某个槽（0-7）。返回 "1" 表示成功，其他为错误信息。 */
    public String save(String uid, int index, String title, String data) {
        if (uid == null || uid.isEmpty()) return "0";
        String token = getToken(uid);
        String session = getSession(uid);
        String enc = encodeData(data == null ? "" : data);
        if (enc.isEmpty()) return "0";
        LinkedHashMap<String, String> f = new LinkedHashMap<>();
        f.put("gameid", GAME_ID);
        f.put("uid", uid);
        f.put("index", String.valueOf(index));
        f.put("title", title == null ? "" : title);
        f.put("data", enc);
        f.put("token", token);
        f.put("gamekey", gameKey());
        f.put("verify", md5x3(SALT_A + index + gameKey() + enc + (title == null ? "" : title) + uid + GAME_ID + token + SALT_B));
        f.put("session", session);
        f.put("refer", REFER);
        String r = post("https://save.api.4399.com/?ac=save", f);
        if (err(r)) return "0";
        return r;
    }
}
