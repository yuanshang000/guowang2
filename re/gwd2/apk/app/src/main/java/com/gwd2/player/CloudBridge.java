package com.gwd2.player;

import android.webkit.JavascriptInterface;

/**
 * 暴露给网页 JS 的桥：4399 云存档 + 4399 账号登录。
 * 在 boot.js 中通过 window.Android4399.* 调用。
 */
public class CloudBridge {
    private final MainActivity activity;

    public CloudBridge(MainActivity activity) {
        this.activity = activity;
    }

    private Cloud4399 client() {
        Cloud4399 c = Cloud4399.get();
        try {
            c.setCookie(activity.get4399Cookie());
        } catch (Throwable ignored) {
        }
        return c;
    }

    @JavascriptInterface
    public String cloudList(String uid) {
        try {
            DebugLog.log("cloudList start uid=" + uid);
            String r = client().list(uid);
            DebugLog.log("cloudList end len=" + (r == null ? -1 : r.length()));
            return r;
        } catch (Throwable t) {
            DebugLog.log("cloudList ex " + t);
            return "";
        }
    }

    @JavascriptInterface
    public String cloudGet(String uid, String index) {
        try {
            DebugLog.log("cloudGet start uid=" + uid + " idx=" + index);
            int i = 0;
            try { i = Integer.parseInt(index); } catch (Exception ignored) {}
            String r = client().get(uid, i);
            DebugLog.log("cloudGet end idx=" + i + " len=" + (r == null ? -1 : r.length()));
            return r;
        } catch (Throwable t) {
            DebugLog.log("cloudGet ex " + t);
            return "";
        }
    }

    @JavascriptInterface
    public String cloudSave(String uid, String index, String title, String data) {
        try {
            DebugLog.log("cloudSave start uid=" + uid + " idx=" + index + " title=" + title + " len=" + (data == null ? -1 : data.length()));
            int i = 0;
            try { i = Integer.parseInt(index); } catch (Exception ignored) {}
            String r = client().save(uid, i, title, data);
            DebugLog.log("cloudSave end idx=" + i + " r=" + r);
            return r;
        } catch (Throwable t) {
            DebugLog.log("cloudSave ex " + t);
            return "0";
        }
    }

    @JavascriptInterface
    public String getUid() {
        return activity.get4399Uid();
    }

    @JavascriptInterface
    public String getUname() {
        return activity.get4399Uname();
    }

    @JavascriptInterface
    public void openLogin() {
        activity.open4399Login();
    }

    /** 退出 4399 登录：清 cookie + 原生账号记录，并重载页面回到登录界面。 */
    @JavascriptInterface
    public void logout() {
        activity.logout4399AndReload();
    }

    @JavascriptInterface
    public void onLoginCookie(String pauth) {
        activity.handle4399Login(pauth);
    }

    // ---------- 虚拟按键布局持久化（原生 SharedPreferences，重启/清缓存也不丢） ----------

    @JavascriptInterface
    public String loadLayout() {
        return activity.getLayoutJson();
    }

    @JavascriptInterface
    public void saveLayout(String json) {
        activity.saveLayoutJson(json);
    }

    @JavascriptInterface
    public void clearLayout() {
        activity.clearLayoutJson();
    }
}
