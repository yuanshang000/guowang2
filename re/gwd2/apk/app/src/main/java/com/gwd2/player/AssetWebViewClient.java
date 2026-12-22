package com.gwd2.player;

import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.util.HashMap;
import java.util.Map;

public class AssetWebViewClient extends WebViewClient {
    public static final String HOST = "appassets.local";
    public static final String BASE_URL = "https://" + HOST + "/";

    private final MainActivity activity;

    public AssetWebViewClient(MainActivity activity) {
        this.activity = activity;
    }

    @Override
    public WebResourceResponse shouldInterceptRequest(WebView view, WebResourceRequest request) {
        if (request == null) return null;
        return intercept(request.getUrl() == null ? null : request.getUrl().toString());
    }

    @Override
    @SuppressWarnings("deprecation")
    public WebResourceResponse shouldInterceptRequest(WebView view, String url) {
        return intercept(url);
    }

    private WebResourceResponse intercept(String url) {
        if (url == null) return null;
        // 非本应用页面：
        // - 4399 域名放行（用于 4399 账号登录页）
        // - 其余外部请求（统计/广告等）拦截，直接返回空响应
        if (!url.startsWith(BASE_URL)) {
            if (url.startsWith("http://") || url.startsWith("https://")) {
                try {
                    String host = new URL(url).getHost();
                    if (host != null && host.contains("4399")) {
                        return null; // 放行 4399 登录页及其资源
                    }
                } catch (Exception ignored) {
                }
                return new WebResourceResponse("text/plain", "utf-8",
                        new ByteArrayInputStream(new byte[0]));
            }
            return null;
        }
        String path = url.substring(BASE_URL.length());
        int q = path.indexOf('?');
        if (q >= 0) path = path.substring(0, q);
        int h = path.indexOf('#');
        if (h >= 0) path = path.substring(0, h);
        if (path.length() == 0) path = "www/index.html";
        try {
            InputStream is = activity.getAssets().open(path);
            Map<String, String> headers = new HashMap<String, String>();
            headers.put("Access-Control-Allow-Origin", "*");
            headers.put("Cache-Control", "no-cache");
            WebResourceResponse resp = new WebResourceResponse(guessMime(path), "utf-8", is);
            resp.setResponseHeaders(headers);
            return resp;
        } catch (IOException e) {
            return new WebResourceResponse("text/plain", "utf-8",
                    new ByteArrayInputStream("not found".getBytes()));
        }
    }

    @Override
    public void onPageFinished(WebView view, String url) {
        if (activity != null) activity.onPageFinished(url);
    }

    private String guessMime(String p) {
        String lp = p.toLowerCase();
        if (lp.endsWith(".html") || lp.endsWith(".htm")) return "text/html";
        if (lp.endsWith(".js")) return "application/javascript";
        if (lp.endsWith(".wasm")) return "application/wasm";
        if (lp.endsWith(".swf")) return "application/x-shockwave-flash";
        if (lp.endsWith(".json")) return "application/json";
        if (lp.endsWith(".png")) return "image/png";
        if (lp.endsWith(".ttf")) return "font/ttf";
        if (lp.endsWith(".otf")) return "font/otf";
        if (lp.endsWith(".css")) return "text/css";
        return "application/octet-stream";
    }
}
