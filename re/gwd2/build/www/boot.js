// 国王的勇士2 - 移动端启动器 + 虚拟按键 + 账号 + 按键布局
(function () {
  "use strict";

  var SAME_HOST = location.host;

  // ---------- 0. 预加载设备字体 ----------
  // Ruffle 的 canvas 设备字体渲染依赖浏览器 CSS 字体解析。Android WebView 没有
  // Windows 的 SimHei/SimSun，会回退到 Noto CJK（行高 fAsc+fDesc=17px，Windows 字体是 12px），
  // 导致存档槽第 3 行“等级”被裁掉、任务说明/传送说明显示不全、文字整体偏移。
  // 用 FontFace 把打包的 Windows 字体注册成同名 family，让 canvas 排版与电脑版一致。
  var FONT_FACES = [
    ["SimHei", "fonts/simhei.ttf"],
    ["SimSun", "fonts/simsun.ttf"],
    ["SimSun_12pt_st", "fonts/simsun.ttf"],
    ["_sans", "fonts/simhei.ttf"],
    ["Times New Roman", "fonts/simhei.ttf"],
    ["Arial", "fonts/simhei.ttf"],
    ["Arial Black", "fonts/simhei.ttf"]
  ];
  var fontsReady = (function () {
    if (!window.FontFace || !document.fonts) return Promise.resolve();
    var jobs = [];
    for (var i = 0; i < FONT_FACES.length; i++) {
      (function (name, url) {
        try {
          var ff = new FontFace(name, "url(\"" + url + "\")");
          jobs.push(ff.load().then(function (f) {
            try { document.fonts.add(f); } catch (e) {}
          }).catch(function (e) { console.warn("[boot] font load failed: " + name, e); }));
        } catch (e) {}
      })(FONT_FACES[i][0], FONT_FACES[i][1]);
    }
    return Promise.all(jobs);
  })();
  var fontsLoaded = false;
  fontsReady.then(function () { fontsLoaded = true; }, function () { fontsLoaded = true; });

  // ---------- 1. 拦截 fetch / XHR ----------
  // - 把 game.swf 里相对的 image.swf/voice.swf/menu.swf 等重写到 assets/
  // - 拦截所有外网请求（4399 统计/广告/存档等），直接失败，避免卡顿
  function rewriteUrl(url) {
    if (!url) return url;
    var s = String(url);
    var m = s.match(/(^|\/)(image|voice|menu|enemy|horse|pet|pame|ranger|soldier|magicer)\.swf(\?|$)/);
    if (m) {
      var mm = s.match(/([A-Za-z0-9_]+\.swf)(\?.*)?$/);
      if (mm) return "assets/" + mm[1] + (mm[2] || "");
    }
    return s;
  }
  function isExternal(url) {
    try {
      var u = new URL(url, location.href);
      if (u.protocol !== "http:" && u.protocol !== "https:") return false;
      return u.host !== SAME_HOST;
    } catch (e) { return false; }
  }

  // 1x1 透明 GIF：外网图片（如游戏内每 1800 帧加载的 4399logo.gif）直接返回成功，避免
  // MovieClipLoader 的 onLoadError("LoadNeverCompleted") 无限重试导致卡死
  var TRANSPARENT_GIF = new Uint8Array([
    0x47,0x49,0x46,0x38,0x39,0x61, 1,0, 1,0, 0x80,0,0, 0,0,0, 0xff,0xff,0xff,
    0x21,0xf9,0x04,0x01,0,0,0,0, 0x2c,0,0,0,0, 1,0, 1,0, 0, 0x02,0x02,0x44,0x01,0, 0x3b
  ]);
  function isImageUrl(url) {
    return /\.(gif|png|jpe?g|bmp|webp)(\?|#|$)/i.test(String(url));
  }

  var origFetch = window.fetch;
  window.fetch = function (input, init) {
    try {
      var url = (typeof input === "string") ? input : (input && input.url) || "";
      if (isExternal(url)) {
        if (isImageUrl(url)) {
          return Promise.resolve(new Response(TRANSPARENT_GIF, {
            status: 200,
            statusText: "OK",
            headers: { "Content-Type": "image/gif", "Content-Length": String(TRANSPARENT_GIF.length) }
          }));
        }
        return Promise.reject(new TypeError("blocked external: " + url));
      }
      var rw = rewriteUrl(url);
      if (rw !== url) {
        if (typeof input === "string") input = rw;
        else input = new Request(rw, input);
      }
    } catch (e) { console.warn(e); }
    return origFetch.call(this, input, init);
  };

  var origOpen = XMLHttpRequest.prototype.open;
  var origSend = XMLHttpRequest.prototype.send;
  XMLHttpRequest.prototype.open = function (method, url) {
    try {
      if (isExternal(url)) this.__extBlocked = true;
      else {
        var rw = rewriteUrl(url);
        if (rw !== url) url = rw;
      }
    } catch (e) { console.warn(e); }
    return origOpen.call(this, method, url, arguments[2], arguments[3], arguments[4]);
  };
  XMLHttpRequest.prototype.send = function () {
    if (this.__extBlocked) {
      try { this.dispatchEvent(new Event("error")); } catch (e) {}
      return;
    }
    return origSend.apply(this, arguments);
  };

  var player = null;
  var editMode = false;

  // ---------- 2. 键盘事件 ----------
  // 游戏用 Key.isDown 逐帧轮询。若按下+抬起发生在同一帧内，会完全丢失 → 表现为"按了没反应"。
  // 解决：保证最短按住时间 MIN_HOLD_MS。
  var KEYMAP = {
    up:    { key: "w", code: "KeyW", kc: 87 },
    down:  { key: "s", code: "KeyS", kc: 83 },
    left:  { key: "a", code: "KeyA", kc: 65 },
    right: { key: "d", code: "KeyD", kc: 68 },
    attack:{ key: "j", code: "KeyJ", kc: 74 },
    jump:  { key: "k", code: "KeyK", kc: 75 },
    t1:    { key: "1", code: "Digit1", kc: 49 },
    t2:    { key: "2", code: "Digit2", kc: 50 },
    t3:    { key: "3", code: "Digit3", kc: 51 },
    t4:    { key: "4", code: "Digit4", kc: 52 },
    t5:    { key: "5", code: "Digit5", kc: 53 },
    s1:    { key: "h", code: "KeyH", kc: 72 },
    s2:    { key: "u", code: "KeyU", kc: 85 },
    s3:    { key: "i", code: "KeyI", kc: 73 },
    s4:    { key: "o", code: "KeyO", kc: 79 },
    s5:    { key: "l", code: "KeyL", kc: 76 },
    horse: { key: "q", code: "KeyQ", kc: 81 }
  };
  var MIN_HOLD_MS = 70;

  var state = {}; // action -> {down:bool, downAt:number, timer:null}
  var resyncing = false;

  // Ruffle 只在 has_focus=true 时处理键盘事件（web/src/lib.rs 的 keydown/keyup handler 里有
  // `if instance.has_focus`）。点到 DOM 按钮（⚙ 菜单 / 调整按键位置里的 完成、重置 / 登录按钮等）
  // 或窗口失焦后，焦点离开 ruffle-player，Ruffle 会把之后所有 keydown/keyup 丢掉：
  // 虚拟按键颜色照常变化，但游戏收不到按键、没有任何动作，直到再点一下游戏画面才恢复。
  // 修复：发键前先把焦点还给 ruffle-player，并补发 keyup 清掉可能卡在 as.ikey._down 里的状态。
  function ensureGameFocus() {
    if (resyncing) return;
    try {
      if (!player || typeof player.focus !== "function") return;
      if (document.hidden) return;
      if (document.hasFocus && !document.hasFocus()) return;
      var ae = document.activeElement;
      if (ae === player) return;
      resyncing = true;
      try {
        if (ae && ae !== document.body && typeof ae.blur === "function") { try { ae.blur(); } catch (e) {} }
        player.focus({ preventScroll: true });
        replayKeyUps();
      } finally { resyncing = false; }
    } catch (e) {}
  }
  // 窗口失焦/切后台回来时，activeElement 可能仍是 ruffle-player 但 Ruffle 的 has_focus 已变 false，
  // 这时必须 blur+focus 走一轮才会触发 focusin 恢复 has_focus。
  function refocusGameForce() {
    if (resyncing) return;
    try {
      if (!player || typeof player.focus !== "function") return;
      resyncing = true;
      try {
        var ae = document.activeElement;
        if (ae === player) {
          try { player.blur(); } catch (e) {}
        } else if (ae && ae !== document.body && typeof ae.blur === "function") {
          try { ae.blur(); } catch (e) {}
        }
        player.focus({ preventScroll: true });
        replayKeyUps();
      } finally { resyncing = false; }
    } catch (e) {}
  }
  // 对当前未按下的按键补发 keyup：Ruffle 对不存在的 keydown 会忽略它，
  // 但如果之前有 keyup 因失焦被丢掉，这次还能清掉 Ruffle/as.ikey 里残留的按下状态。
  function replayKeyUps() {
    for (var a in KEYMAP) {
      var st = state[a];
      if (st && (st.down || st.timer)) continue;
      rawDispatchKey("keyup", KEYMAP[a]);
    }
  }

  function rawDispatchKey(type, d) {
    var opts = {
      key: d.key, code: d.code, keyCode: d.kc, which: d.kc,
      bubbles: true, cancelable: true, composed: true
    };
    var ev;
    try { ev = new KeyboardEvent(type, opts); } catch (e) {
      ev = document.createEvent("KeyboardEvent");
      ev.initKeyboardEvent(type, true, true, window, d.key, 0, "", false, d.key);
      try { Object.defineProperty(ev, "keyCode", { get: function () { return d.kc; } }); } catch (x) {}
      try { Object.defineProperty(ev, "which", { get: function () { return d.kc; } }); } catch (x) {}
    }
    // 只派发一次（冒泡到 window）；重复派发会让 Ruffle 收到两次 keydown
    try {
      var target = player || document;
      target.dispatchEvent(ev);
    } catch (e) {}
  }

  function dispatchKey(type, d) {
    if (!resyncing) ensureGameFocus();
    rawDispatchKey(type, d);
  }

  function pressKey(action) {
    var d = KEYMAP[action];
    if (!d) return;
    var st = state[action];
    if (!st) st = state[action] = { down: false, downAt: 0, timer: null };
    if (st.timer) { clearTimeout(st.timer); st.timer = null; }
    if (st.down) return;
    st.down = true;
    st.downAt = Date.now();
    dispatchKey("keydown", d);
  }

  function releaseKey(action) {
    var d = KEYMAP[action];
    if (!d) return;
    var st = state[action];
    if (!st || !st.down) return;
    var elapsed = Date.now() - st.downAt;
    var finish = function () {
      if (!state[action] || !state[action].down) return;
      state[action].down = false;
      state[action].timer = null;
      dispatchKey("keyup", d);
    };
    if (elapsed < MIN_HOLD_MS) {
      st.timer = setTimeout(finish, MIN_HOLD_MS - elapsed);
    } else {
      finish();
    }
  }

  function releaseAllKeys() {
    for (var a in state) {
      var st = state[a];
      if (st && st.timer) { clearTimeout(st.timer); st.timer = null; }
      if (st && st.down) {
        st.down = false;
        dispatchKey("keyup", KEYMAP[a]);
      }
    }
  }

  // ---------- 3. 虚拟按键（可拖动布局） ----------
  var LAYOUT_KEY = "gwd2_layout_v1";
  var buttons = [];

  function loadLayout() {
    // 优先读原生 SharedPreferences（卸载重装/清 WebView 缓存都不会丢），退回 localStorage
    try {
      if (window.Android4399 && window.Android4399.loadLayout) {
        var s0 = String(window.Android4399.loadLayout() || "");
        if (s0) return JSON.parse(s0);
      }
    } catch (e) {}
    try {
      var s = localStorage.getItem(LAYOUT_KEY);
      return s ? JSON.parse(s) : null;
    } catch (e) { return null; }
  }
  function saveLayout(pos) {
    var json = JSON.stringify(pos);
    try { localStorage.setItem(LAYOUT_KEY, json); } catch (e) {}
    try {
      if (window.Android4399 && window.Android4399.saveLayout) window.Android4399.saveLayout(json);
    } catch (e) {}
  }
  function clearLayout() {
    try { localStorage.removeItem(LAYOUT_KEY); } catch (e) {}
    try {
      if (window.Android4399 && window.Android4399.clearLayout) window.Android4399.clearLayout();
    } catch (e) {}
  }

  function applyLayoutPos(b, xPct, yPct) {
    b.classList.add("cust");
    b.style.left = xPct.toFixed(2) + "%";
    b.style.top = yPct.toFixed(2) + "%";
  }
  function resetLayoutDom() {
    buttons.forEach(function (b) {
      b.classList.remove("cust");
      b.style.left = "";
      b.style.top = "";
    });
  }

  function makeButton(label, action, cls, parent) {
    var b = document.createElement("div");
    b.className = "vk " + (cls || "");
    b.textContent = label;
    b.setAttribute("data-act", action);
    var pid = null;

    function press(e) {
      if (editMode) return;          // 编辑模式不触发按键
      if (pid !== null) return;
      pid = e.pointerId;
      try { b.setPointerCapture(e.pointerId); } catch (x) {}
      b.classList.add("on");
      pressKey(action);
      e.preventDefault();
      e.stopPropagation();
    }
    function release(e) {
      if (pid === null) return;
      if (e && e.pointerId !== undefined && e.pointerId !== pid) return;
      pid = null;
      b.classList.remove("on");
      releaseKey(action);
      if (e) { e.preventDefault(); e.stopPropagation(); }
    }

    b.addEventListener("pointerdown", press, { passive: false });
    b.addEventListener("pointerup", release, { passive: false });
    b.addEventListener("pointercancel", release, { passive: false });
    b.addEventListener("lostpointercapture", release, { passive: false });
    b.addEventListener("contextmenu", function (e) { e.preventDefault(); });

    parent.appendChild(b);
    buttons.push(b);
    return b;
  }

  function buildVirtualKeys() {
    var wrap = document.createElement("div");
    wrap.id = "vk-root";

    var dpad = document.createElement("div");
    dpad.className = "vk-dpad";
    makeButton("▲", "up", "d-up", dpad);
    makeButton("◀", "left", "d-left", dpad);
    makeButton("▶", "right", "d-right", dpad);
    makeButton("▼", "down", "d-down", dpad);
    wrap.appendChild(dpad);

    var rightPad = document.createElement("div");
    rightPad.className = "vk-right";
    makeButton("跳", "jump", "big jump", rightPad);
    makeButton("攻", "attack", "big atk", rightPad);
    makeButton("骑", "horse", "mid horse", rightPad);
    wrap.appendChild(rightPad);

    var skills = document.createElement("div");
    skills.className = "vk-skills";
    ["s1","s2","s3","s4","s5"].forEach(function (a, i) {
      makeButton(["H","U","I","O","L"][i], a, "skillkey", skills);
    });
    wrap.appendChild(skills);

    var tools = document.createElement("div");
    tools.className = "vk-tools";
    ["t1","t2","t3","t4","t5"].forEach(function (a, i) {
      makeButton(String(i + 1), a, "toolkey", tools);
    });
    wrap.appendChild(tools);

    document.body.appendChild(wrap);

    // 应用已保存的布局
    var saved = loadLayout();
    if (saved) {
      buttons.forEach(function (b) {
        var act = b.getAttribute("data-act");
        if (saved[act]) applyLayoutPos(b, saved[act].x, saved[act].y);
      });
    }
  }

  // 进入/退出按键编辑模式
  function enterEdit() {
    editMode = true;
    releaseAllKeys();
    var wrap = document.getElementById("vk-root");
    if (!wrap) return;
    // 先把当前实际位置固化为百分比，避免跳变
    var W = window.innerWidth, H = window.innerHeight;
    buttons.forEach(function (b) {
      var r = b.getBoundingClientRect();
      var cx = (r.left + r.width / 2) / W * 100;
      var cy = (r.top + r.height / 2) / H * 100;
      applyLayoutPos(b, cx, cy);
      b.classList.add("edit");
    });
    wrap.classList.add("layedingiting");
    document.getElementById("editbar").classList.add("on");
    document.getElementById("menu").classList.remove("on");

    // 拖拽
    buttons.forEach(function (b) {
      var dragPid = null, dx = 0, dy = 0;
      b.addEventListener("pointerdown", function (e) {
        if (!editMode) return;
        dragPid = e.pointerId;
        try { b.setPointerCapture(e.pointerId); } catch (x) {}
        var r = b.getBoundingClientRect();
        dx = (r.left + r.width / 2) - e.clientX;
        dy = (r.top + r.height / 2) - e.clientY;
        e.preventDefault(); e.stopPropagation();
      }, { passive: false });
      b.addEventListener("pointermove", function (e) {
        if (!editMode || dragPid === null || e.pointerId !== dragPid) return;
        var W2 = window.innerWidth, H2 = window.innerHeight;
        var x = (e.clientX + dx) / W2 * 100;
        var y = (e.clientY + dy) / H2 * 100;
        x = Math.max(2, Math.min(98, x)); y = Math.max(2, Math.min(98, y));
        applyLayoutPos(b, x, y);
        e.preventDefault(); e.stopPropagation();
      }, { passive: false });
      function endDrag(e) {
        if (dragPid === null) return;
        if (e && e.pointerId !== undefined && e.pointerId !== dragPid) return;
        dragPid = null;
        saveAllPositions();
      }
      b.addEventListener("pointerup", endDrag);
      b.addEventListener("pointercancel", endDrag);
      b.addEventListener("lostpointercapture", endDrag);
    });
  }

  function saveAllPositions() {
    var W = window.innerWidth, H = window.innerHeight;
    var pos = {};
    buttons.forEach(function (b) {
      var r = b.getBoundingClientRect();
      pos[b.getAttribute("data-act")] = {
        x: Math.round(((r.left + r.width / 2) / W) * 10000) / 100,
        y: Math.round(((r.top + r.height / 2) / H) * 10000) / 100
      };
    });
    saveLayout(pos);
  }

  function exitEdit() {
    editMode = false;
    document.getElementById("vk-root").classList.remove("layedingiting");
    document.getElementById("editbar").classList.remove("on");
    buttons.forEach(function (b) { b.classList.remove("edit"); });
  }

  function resetLayout() {
    clearLayout();
    resetLayoutDom();
  }

  // ---------- 4399 云存档接口（给 SWF 的 ExternalInterface.call 调用） ----------
  function get4399Uid() { try { return localStorage.getItem("gwd2_4399_uid") || ""; } catch (e) { return ""; } }
  function get4399Uname() { try { return localStorage.getItem("gwd2_4399_uname") || ""; } catch (e) { return ""; } }
  function set4399Account(uid, uname) {
    try {
      localStorage.setItem("gwd2_4399_uid", String(uid));
      localStorage.setItem("gwd2_4399_uname", String(uname || ("4399_" + uid)));
    } catch (e) {}
  }
  function clear4399Account() {
    try { localStorage.removeItem("gwd2_4399_uid"); localStorage.removeItem("gwd2_4399_uname"); } catch (e) {}
  }
  // 由 Android 原生完成 4399 save.api.4399.com 请求（MD5 签名 + zlib/AMF3 + base64 + token/session）
  window.gwd2CloudList = function () {
    try {
      var uid = get4399Uid();
      if (!uid || !window.Android4399) return "";
      return String(window.Android4399.cloudList(uid) || "");
    } catch (e) { return ""; }
  };
  window.gwd2CloudGet = function (index) {
    try {
      var uid = get4399Uid();
      if (!uid || !window.Android4399) return "";
      return String(window.Android4399.cloudGet(uid, String(index)) || "");
    } catch (e) { return ""; }
  };
  window.gwd2CloudSave = function (index, title, data) {
    try {
      var uid = get4399Uid();
      if (!uid || !window.Android4399) return "0";
      return String(window.Android4399.cloudSave(uid, String(index), String(title), String(data)) || "0");
    } catch (e) { return "0"; }
  };

  // ---------- 4. 账号 + 启动 ----------
  function showLogin() {
    var box = document.getElementById("login");
    var input = document.getElementById("acc");
    box.classList.remove("hide");
    try { input.value = localStorage.getItem("gwd2_account") || ""; } catch (e) {}
    // 4399 云存档登录状态
    try {
      var uid = get4399Uid();
      var cl = document.getElementById("cloudLogged");
      var cb = document.getElementById("cloudLoginBtn");
      if (cl && cb) {
        if (uid) {
          document.getElementById("cloudName").textContent = get4399Uname() || uid;
          cl.style.display = "flex";
          cb.style.display = "none";
        } else {
          cl.style.display = "none";
          cb.style.display = "inline-block";
        }
      }
    } catch (e) {}
    input.focus();
  }
  function show4399LoginNative() {
    if (window.Android4399 && window.Android4399.openLogin) {
      try { window.Android4399.openLogin(); } catch (e) {}
    } else {
      var err = document.getElementById("accErr");
      if (err) err.textContent = "4399 账号登录仅在手机 APK 中可用";
    }
  }
  function hideLogin() {
    document.getElementById("login").classList.add("hide");
  }

  function doLogin() {
    var input = document.getElementById("acc");
    var err = document.getElementById("accErr");
    var name = (input.value || "").trim();
    if (!name) name = "玩家";
    if (name.length > 16) name = name.substring(0, 16);
    try { localStorage.setItem("gwd2_account", name); } catch (e) {}
    err.textContent = "";
    hideLogin();
    if (player) {
      // 已有 player：换账号 → 重新加载页面（用本机账号自动进入）
      try { sessionStorage.setItem("gwd2_autostart", "1"); } catch (e) {}
      location.reload();
      return;
    }
    startGame(name);
  }

  function enterCloud(uid, uname) {
    if (player) {
      // 已在游戏中：带 uid 参数重载，boot 入口会走云模式自动进入
      try { sessionStorage.removeItem("gwd2_autostart"); } catch (e) {}
      location.href = location.pathname + "?g=game.swf&uid=" + encodeURIComponent(uid) +
        "&uname=" + encodeURIComponent(uname || ("4399_" + uid));
      return;
    }
    hideLogin();
    startGame(uname, { uid: uid });
  }

  function startGame(account, cloud) {
    if (!fontsLoaded) {
      // 等字体注册完再创建 Ruffle（微任务，几乎无延迟）
      fontsReady.then(function () { fontsLoaded = true; startGame(account, cloud); });
      return;
    }
    if (!window.RufflePlayer || !window.RufflePlayer.newest) {
      document.getElementById("accErr").textContent = "Ruffle 加载失败，请重启应用";
      return;
    }
    var ruffle = window.RufflePlayer.newest();
    player = ruffle.createPlayer();
    var host = document.getElementById("game");
    host.appendChild(player);
    player.style.width = "100%";
    player.style.height = "100%";

    window.addEventListener("resize", layout);
    window.addEventListener("orientationchange", function () { setTimeout(layout, 200); });
    function layout() {
      var w = window.innerWidth, h = window.innerHeight;
      var scale = Math.min(w / 940, h / 600);
      player.style.width = Math.floor(940 * scale) + "px";
      player.style.height = Math.floor(600 * scale) + "px";
    }
    layout();

    var q = new URLSearchParams(location.search);
    var swf = q.get("g") || window.GAME_SWF || "game.swf";
    var parameters = { user: String(account) };
    if (cloud && cloud.uid) {
      parameters.uid = String(cloud.uid);
      parameters.cloud = "1";
    }
    var loadOpts = { url: swf, base: "assets/", parameters: parameters };
    player.load(loadOpts).then(function () {
      console.log("[boot] swf loaded, user=" + account);
      window.__player = player;
    }).catch(function (e) {
      console.error("[boot] load failed", e);
    });

    var unlocked = false;
    function unlock() {
      if (unlocked) return;
      unlocked = true;
      try {
        player.play();
        var ac = player.instance && player.instance.audio_context && player.instance.audio_context();
        if (ac && ac.state !== "running") ac.resume();
      } catch (e) {}
      var hint = document.getElementById("hint");
      if (hint) hint.style.display = "none";
    }
    document.addEventListener("pointerdown", unlock);
    document.addEventListener("touchstart", unlock, { passive: true });

    buildVirtualKeys();

    // 隐藏 Ruffle 的"硬件加速不可用"误报弹窗（软件渲染环境会弹出并挡住点击）
    function hideHwModal() {
      try {
        if (!player || !player.shadowRoot) return;
        var m = player.shadowRoot.getElementById("hardware-acceleration-modal");
        if (m) m.classList.add("hidden");
      } catch (e) {}
    }
    setInterval(hideHwModal, 500);
    hideHwModal();

    var gear = document.getElementById("gear");
    gear.style.display = "flex";
    gear.addEventListener("click", function (e) {
      e.stopPropagation();
      document.getElementById("menu").classList.toggle("on");
    });
    document.addEventListener("pointerdown", function (e) {
      var m = document.getElementById("menu");
      if (m && m.classList.contains("on") && !m.contains(e.target) && e.target !== gear) {
        m.classList.remove("on");
      }
    });

    document.getElementById("m-layout").addEventListener("click", enterEdit);
    document.getElementById("m-reset").addEventListener("click", resetLayout);
    document.getElementById("m-account").addEventListener("click", function () {
      document.getElementById("menu").classList.remove("on");
      releaseAllKeys();
      showLogin();
    });

    document.getElementById("e-done").addEventListener("click", function () {
      exitEdit();
      refocusGameForce();
    });
    document.getElementById("e-reset").addEventListener("click", function () {
      clearLayout();
      exitEdit();
      enterEdit();
    });

    // 失焦/切后台时释放所有按键（避免卡键）；回来后强制把焦点还给 Ruffle 并清残留按键
    window.addEventListener("blur", releaseAllKeys);
    window.addEventListener("focus", refocusGameForce);
    document.addEventListener("visibilitychange", function () {
      if (document.hidden) releaseAllKeys();
      else refocusGameForce();
    });
  }

  // ---------- 5. 入口 ----------
  var loginBtn = document.getElementById("loginBtn");
  var accInput = document.getElementById("acc");
  loginBtn.addEventListener("click", doLogin);
  accInput.addEventListener("keydown", function (e) {
    if (e.key === "Enter") { e.preventDefault(); doLogin(); }
    e.stopPropagation();
  });

  // 4399 云存档登录按钮
  var cloudLoginBtn = document.getElementById("cloudLoginBtn");
  var cloudEnterBtn = document.getElementById("cloudEnterBtn");
  var cloudSwitchBtn = document.getElementById("cloudSwitchBtn");
  if (cloudLoginBtn) cloudLoginBtn.addEventListener("click", show4399LoginNative);
  if (cloudSwitchBtn) cloudSwitchBtn.addEventListener("click", function () {
    // 真正退出：清 4399 cookie + 原生账号记录 + 本地账号，然后重载回到登录界面
    clear4399Account();
    try { localStorage.removeItem("gwd2_account"); } catch (e) {}
    try {
      if (window.Android4399 && window.Android4399.logout) {
        window.Android4399.logout();
        return;
      }
    } catch (e) {}
    show4399LoginNative();
  });
  if (cloudEnterBtn) cloudEnterBtn.addEventListener("click", function () {
    var uid = get4399Uid();
    var uname = get4399Uname() || ("4399_" + uid);
    if (!uid) { show4399LoginNative(); return; }
    enterCloud(uid, uname);
  });

  // 原生登录页登录成功后跳回：index.html?g=game.swf&uid=..&uname=..
  try {
    var q = new URLSearchParams(location.search);
    var loginUid = q.get("uid");
    if (loginUid) {
      set4399Account(loginUid, q.get("uname"));
      var clean = location.pathname + "?g=" + (q.get("g") || "game.swf");
      history.replaceState(null, "", clean);
      hideLogin();
      // 推迟到页面 load 后再启动（与手动点击进入路径一致，避免 Ruffle 过早初始化渲染管线崩溃）
      var beginCloud = function () {
        setTimeout(function () {
          startGame(get4399Uname() || ("4399_" + loginUid), { uid: loginUid });
        }, 1500);
      };
      if (document.readyState === "complete") beginCloud();
      else window.addEventListener("load", beginCloud);
    } else {
      // 换账号后自动进入（本机账号）
      var auto = "";
      try { auto = sessionStorage.getItem("gwd2_autostart") || ""; } catch (e) {}
      if (auto) {
        try { sessionStorage.removeItem("gwd2_autostart"); } catch (e) {}
        var savedAcc = "";
        try { savedAcc = localStorage.getItem("gwd2_account") || ""; } catch (e) {}
        if (savedAcc) {
          hideLogin();
          var beginLocal = function () { setTimeout(function () { startGame(savedAcc); }, 300); };
          if (document.readyState === "complete") beginLocal();
          else window.addEventListener("load", beginLocal);
        } else {
          showLogin();
        }
      } else {
        // 进入时显示账号登录界面
        showLogin();
      }
    }
  } catch (e) {
    showLogin();
  }
})();
