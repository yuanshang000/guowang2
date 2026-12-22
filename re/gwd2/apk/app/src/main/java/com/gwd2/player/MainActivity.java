package com.gwd2.player;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.pm.ActivityInfo;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.webkit.CookieManager;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.FrameLayout;

public class MainActivity extends Activity {
    private WebView webView;
    private volatile String cachedSaveCookie = "";

    @SuppressLint("SetJavaScriptEnabled")
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        DebugLog.init(this);
        DebugLog.log("onCreate");

        requestWindowFeature(Window.FEATURE_NO_TITLE);
        getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN,
                WindowManager.LayoutParams.FLAG_FULLSCREEN);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
            WebView.setWebContentsDebuggingEnabled(true);
        }

        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(Color.BLACK);

        webView = new WebView(this);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        webView.setLayoutParams(lp);

        WebSettings s = webView.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setAllowFileAccess(true);
        s.setAllowContentAccess(true);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setCacheMode(WebSettings.LOAD_NO_CACHE);
        s.setUseWideViewPort(true);
        s.setLoadWithOverviewMode(true);
        s.setSupportZoom(false);
        s.setBuiltInZoomControls(false);
        s.setDisplayZoomControls(false);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            s.setMixedContentMode(WebSettings.MIXED_CONTENT_ALWAYS_ALLOW);
        }

        webView.setWebViewClient(new AssetWebViewClient(this));
        webView.setWebChromeClient(new WebChromeClient());
        try {
            CookieManager cm = CookieManager.getInstance();
            cm.setAcceptCookie(true);
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                cm.setAcceptThirdPartyCookies(webView, true);
            }
        } catch (Throwable ignored) {
        }
        webView.addJavascriptInterface(new CloudBridge(this), "Android4399");
        webView.setBackgroundColor(Color.BLACK);
        webView.setKeepScreenOn(true);

        root.addView(webView);
        setContentView(root);

        webView.loadUrl(AssetWebViewClient.BASE_URL + "www/index.html?g=game.swf");

        hideSystemUi();
    }

    private void hideSystemUi() {
        View decor = getWindow().getDecorView();
        decor.setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) hideSystemUi();
    }

    @Override
    public void onBackPressed() {
        if (webView != null && webView.canGoBack()) {
            webView.goBack();
        }
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (webView != null) webView.onPause();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (webView != null) webView.onResume();
        hideSystemUi();
    }

    // ---------- 4399 账号登录 / 云存档 ----------

    private SharedPreferences prefs4399() {
        return getSharedPreferences("gwd2_4399", MODE_PRIVATE);
    }

    public String get4399Uid() {
        return prefs4399().getString("uid", "");
    }

    public String get4399Uname() {
        return prefs4399().getString("uname", "");
    }

    public void open4399Login() {
        if (webView == null) return;
        webView.post(new Runnable() {
            @Override
            public void run() {
                webView.loadUrl("https://my.4399.com/account/login");
            }
        });
    }

    public void logout4399() {
        cachedSaveCookie = "";
        prefs4399().edit().clear().apply();
        try {
            CookieManager cm = CookieManager.getInstance();
            cm.removeAllCookies(null);
            cm.flush();
        } catch (Throwable ignored) {
        }
    }

    /** 退出 4399 登录并回到登录界面（清 cookie、原生记录、本地账号与云存档标记）。 */
    public void logout4399AndReload() {
        DebugLog.log("logout4399AndReload");
        logout4399();
        if (webView == null) return;
        webView.post(new Runnable() {
            @Override
            public void run() {
                try {
                    webView.evaluateJavascript(
                        "try{localStorage.removeItem('gwd2_4399_uid');" +
                        "localStorage.removeItem('gwd2_4399_uname');" +
                        "localStorage.removeItem('gwd2_account');" +
                        "sessionStorage.removeItem('gwd2_autostart');}catch(e){}", null);
                } catch (Throwable ignored) {
                }
                // 重新加载，boot.js 会显示登录界面（无 uid 参数）
                webView.loadUrl(AssetWebViewClient.BASE_URL + "www/index.html?g=game.swf");
            }
        });
    }

    // ---------- 虚拟按键布局持久化 ----------

    public String getLayoutJson() {
        try {
            return getSharedPreferences("gwd2_layout", MODE_PRIVATE).getString("json", "");
        } catch (Throwable t) {
            return "";
        }
    }

    public void saveLayoutJson(String json) {
        try {
            getSharedPreferences("gwd2_layout", MODE_PRIVATE).edit().putString("json", json == null ? "" : json).apply();
            DebugLog.log("saveLayoutJson len=" + (json == null ? -1 : json.length()));
        } catch (Throwable ignored) {
        }
    }

    public void clearLayoutJson() {
        try {
            getSharedPreferences("gwd2_layout", MODE_PRIVATE).edit().remove("json").apply();
        } catch (Throwable ignored) {
        }
    }

    /** 供 4399 存档接口使用的登录 cookie（需要 Pauth 等）。 */
    public String get4399Cookie() {
        String ck = cachedSaveCookie;
        if (ck == null || ck.length() == 0) {
            DebugLog.log("get4399Cookie: cache empty, query CookieManager on " + Thread.currentThread().getName());
            try {
                ck = CookieManager.getInstance().getCookie("https://save.api.4399.com/");
            } catch (Throwable ignored) {
            }
            if (ck == null) ck = "";
            cachedSaveCookie = ck;
            DebugLog.log("get4399Cookie: got len=" + ck.length());
        }
        return ck;
    }

    public void refresh4399Cookie() {
        try {
            String ck = CookieManager.getInstance().getCookie("https://save.api.4399.com/");
            if (ck != null) cachedSaveCookie = ck;
            DebugLog.log("refresh4399Cookie len=" + (ck == null ? -1 : ck.length()));
        } catch (Throwable ignored) {
        }
    }

    public void handle4399Login(String pauth) {
        DebugLog.log("handle4399Login len=" + (pauth == null ? -1 : pauth.length()));
        if (pauth == null || pauth.length() == 0) return;
        int p1 = pauth.indexOf('|');
        int p2 = p1 >= 0 ? pauth.indexOf('|', p1 + 1) : -1;
        String uid = (p1 >= 0 ? pauth.substring(0, p1) : pauth).trim();
        String uname = "";
        if (p1 >= 0) {
            uname = (p2 >= 0 ? pauth.substring(p1 + 1, p2) : pauth.substring(p1 + 1)).trim();
        }
        if (uid.length() == 0) return;
        if (uname.length() == 0) uname = "4399_" + uid;
        final String fUid = uid;
        final String fUname = uname;
        prefs4399().edit().putString("uid", fUid).putString("uname", fUname).apply();
        if (webView == null) return;
        webView.post(new Runnable() {
            @Override
            public void run() {
                refresh4399Cookie();
                try {
                    String u = java.net.URLEncoder.encode(fUname, "UTF-8");
                    String id = java.net.URLEncoder.encode(fUid, "UTF-8");
                    webView.loadUrl(AssetWebViewClient.BASE_URL + "www/index.html?g=game.swf&uid=" + id + "&uname=" + u);
                } catch (Exception e) {
                    webView.loadUrl(AssetWebViewClient.BASE_URL + "www/index.html?g=game.swf");
                }
            }
        });
    }

    public void onPageFinished(String url) {
        if (url == null || webView == null) return;
        DebugLog.log("onPageFinished " + (url.length() > 90 ? url.substring(0, 90) : url));
        if (url.startsWith(AssetWebViewClient.BASE_URL)) {
            refresh4399Cookie();
            // 从 4399 登录页跳回游戏页后清掉历史，避免按返回键又回到登录页
            try { webView.clearHistory(); } catch (Throwable ignored) {
            }
            return;
        }
        if (!url.contains("4399.com")) return;
        refresh4399Cookie();
        // 4399 登录页：自动切到"账号密码登录"标签，并轮询 Pauth cookie（登录成功后含 uid|username|...）
        final String js = "(function(){"
                + "if(window.__gwd2poll) return;"
                + "var tabClicked=false;"
                + "window.__gwd2poll=setInterval(function(){"
                + "try{"
                + "if(!tabClicked){var els=document.querySelectorAll('a,li,span');for(var i=0;i<els.length;i++){if((els[i].textContent||'').trim()==='账号密码登录'){els[i].click();tabClicked=true;break;}}}"
                + "var parts=document.cookie.split('Pauth=');"
                + "if(parts.length>1){"
                + "var v=parts[1].split(';')[0];"
                + "clearInterval(window.__gwd2poll);window.__gwd2poll=null;"
                + "try{v=decodeURIComponent(v);}catch(e){}"
                + "if(window.Android4399){window.Android4399.onLoginCookie(v);}"
                + "}"
                + "}catch(e){}"
                + "},800);"
                + "})();";
        webView.post(new Runnable() {
            @Override
            public void run() {
                webView.evaluateJavascript(js, null);
            }
        });
    }

    @Override
    protected void onDestroy() {
        if (webView != null) {
            webView.loadUrl("about:blank");
            webView.destroy();
            webView = null;
        }
        super.onDestroy();
    }
}
