# 国王的勇士2 — 手机版（APK）逆向与重打包报告

## 结论

`国王的勇士2-手机版.apk`（107,821,204 字节，已签名，sha256 `3b395a80…`）安装到 vivo V2230A
(Android 13, WebView 148) 后，**完整还原电脑版流程**：公告页 → 标题动画 → 开始游戏 →
3 存档槽（含新建/删除/读取）→ 开场动漫（可点击跳过）→ 职业选择（战士/游侠）→ 新手村剧情 → 游戏。

**4399 账号 + 云存档（与电脑版通用）**：登录界面可点"使用 4399 账号登录（云存档）"，
在应用内 WebView 打开 `my.4399.com/account/login` 登录 4399 账号（自动切到"账号密码登录"，
从 `Pauth` cookie 读取 uid/昵称）；登录后点"进入 4399 云存档"以云模式启动，
存档槽直接读取该账号在 4399 云端的存档（`save.api.4399.com`，gameid=100011479，
与电脑版共用同一份数据：主存档 0-2 / itembag 3-5 / Updatas 7）。
真机实测已用真实 4399 账号读到电脑版的 3 个存档（`玩家_1_60` 游侠 Lv60、`4399小勇士_1_120`、
`4399小勇士_0_22`），成功读档进入亚丁城；在游戏内"设置 → 保存游戏"把主存档/itembag/Updatas
写回 4399 云端。本机账号模式（存档存本机、按账号隔离）保留，两种方式并存。

**上一轮三项修复（真机已验证）**：
1. **退出登录 / 切换账号真正生效**——清原生 prefs + 全部 WebView cookie + localStorage/sessionStorage
   后回到登录界面，不再需要"删掉账号记录"。
2. **按键布局持久化**——改存原生 `SharedPreferences("gwd2_layout")`，强停重开仍保留。
3. **人物名字 / 任务内容等文字显示**——根因是 Ruffle `deviceFontRenderer` 默认 `"embedded"`
   无法绘制"先 createTextField 再 BitmapData.draw()"的设备字体文本（角色头顶名、NPC 名、任务列表），
   改为 `"canvas"` 后全部正常（`4399小勇士`、`娜娜`、`- 任务列表（共1个）` 等）。

**本轮四项修复（真机已验证，2026-12-22 晚）**：

1. **存档槽少了"等级"一行 + 文字位置偏移 / 任务与传送说明显示不全（裁切）**：
   根因是 **Android WebView 没有 Windows 的 SimHei/SimSun 字体**。Ruffle 的 canvas 设备字体渲染
   直接把字体名交给浏览器 canvas；找不到就回退到系统 Noto CJK，行高/宽度与 Windows 字体不同
   （回退字体 `fontBoundingBoxAscent+Descent = 13+4 = 17px`，Windows SimHei/SimSun 是 `10+2 = 12px`、
   宽度 177.3 vs 180），于是固定高度的多行文本第 3 行被裁（存档槽"等级：N"消失）、对话框文字整体下移/偏移。
   修复：`boot.js` 在创建 Ruffle 前用 `FontFace` 把打包的 `fonts/simhei.ttf`、`fonts/simsun.ttf`
   （从 Windows `simsun.ttc` 提取的 SimSun，按 GB2312 子集化 2.0 MB）注册为 `SimHei / SimSun /
   SimSun_12pt_st / _sans / Times New Roman / Arial / Arial Black`，canvas 解析到与电脑版相同的字体和度量。
2. **任务介绍 / 传送介绍只剩数字和英文（`NPC`、`HI`、`x1`、`+10`）**：
   根因不在字体缺失，而在 **Ruffle 的 `_sans` 默认字体**：任务/传送/打宝等说明用的是 Flash MX
   组件 `mx.controls.TextArea`（`textT`），其内部 `label` 文本框的默认 `fontFamily` 来自
   `mx.skins.halo.Defaults` 的 `_global.style.fontFamily = "_sans"`。Ruffle 中 `_sans` 走内置
   `DefaultFont::Sans`；而 web 版只在 `deviceFontRenderer="embedded"` 时才调用 `setup_fonts()`
   应用 `defaultFonts` 配置（canvas 模式直接跳过），所以 `_sans` 始终解析到 Ruffle 自带
   Noto Sans（只有拉丁字形）→ 中文空白、数字/英文/颜色标签正常。
   修复：把 `mx.skins.halo.Defaults.as` 里 `fontFamily = "_sans"` 改为 `"SimHei"`，重编译 game.swf；
   之后 TextArea 文本走 `SimHei` 设备字体 → canvas 渲染，中文完整显示。
   （`index.html` 的 `defaultFonts` 也改成了 Ruffle 文档规定的 6 个键 `sans/serif/typewriter/japanese*`。
   参考：ruffle-core `library.rs` 的 `default_font()`、`html/layout.rs` 的 `DefaultFont::from_name`、
   `web/src/builder.rs` 的 `setup_fonts` 调用条件。）
3. **手机上点存档槽没有"亮起来"**：
   PC 上是 `onRollOver` 点亮（`lightMc` + 立绘 `alpha=100`）；触屏没有 hover，tap 直接触发
   `onPress` 弹出确认框，且抬手时还会触发 `onRollOut` 把高亮复位。
   修复（`menu.swf` frame_2）：`onPress` 里同步点亮（`P{id}._alpha=100`、`lightMc._visible=true`、
   `lightMc._x=this._x`）；`onRollOut` 在确认框正打开且 `newsMc.id==this.id` 时直接 return 不熄灭。
   真机触摸点击已见立绘变亮 + 光圈出现，点"不"后恢复，点"是"读档。
4. **存档槽文字被虚拟按键挡住时点不到**（验证中发现的补充）：拖动布局后的虚拟按键位于最上层，
   会拦截落在其上的点击；重置/调整按键布局即可避开（属虚拟按键叠加层的固有行为，未改）。

**本轮补充（真机已验证，2026-12-22 傍晚）：背包 / 装备 / 仓库 物品属性查看**
- 现象：PC 上鼠标**悬停**物品会显示属性浮窗（名称/类型/数量/等级/职业/属性加成/效果/介绍），
  手机上点物品只弹出 使用/装备/出售/丢弃/关闭 菜单，看不到属性。
- 根因：这些属性和数量信息由 `onRollOver` 构建 `T` 文本浮窗显示，`onPress` 会先 `T._visible=false`
  再 `openmenu`；触屏没有 hover，且按下后抬手还会触发 `onRollOut` 复位。
- 修复：`Bag_mc`(423) / `Depot_mc`(478) / `Perty_mc`(625) 把原 onRollOver 里拼 HTML 的代码抽成
  `setinfo($o)`，新增 `showinfo($o)`（固定位置、330px 宽、`wordWrap=true`、`autoSize="none"`、
  `_height = textHeight+12`、`swapDepths(getNextHighestDepth())` 提到菜单下方）和 `hideinfo()`；
  `onRollOut` 在 `T.pin` 时不再隐藏；`onPress` 改为 `showinfo(this); openmenu(this.id)`；
  菜单创建改为 `getNextHighestDepth()`（保证在信息面板之上）；各菜单按钮关闭菜单/点菜单外
  （`menumc.onMouseDown`）时调用 `hideinfo()`。`onMouseMove` 在 `T.pin` 时不再跟随鼠标。
  信息面板放在窗口旁的空白区（背包 local x=-345 → 舞台 155..485；仓库 405 → 455..785；
  人物属性 420 → 470..800），避开虚拟按键列（舞台 72..139 / 800..868）和游戏窗口，不遮挡菜单。

**本轮补充 2（真机已验证）：虚拟按键"颜色变但游戏没反应"——Ruffle 焦点丢失**
- 现象：多键/频繁按或点过界面后，虚拟按键照常按下高亮（DOM `.on` 切换，说明 boot.js 的
  pointerdown/up 正常），但游戏角色完全不动，过一会/再点一下游戏画面后才恢复。
- 根因（Ruffle 源码 `web/src/lib.rs`）：Ruffle 的 `window` keydown/keyup 监听器第一行是
  `if instance.has_focus { ... }`，`has_focus` 只由 `ruffle-player` 宿主元素上的 focusin/focusout
  维护（`set_up_focus_management`）。boot.js 的虚拟按键是覆盖在 Ruffle 上方的普通 DOM；只要焦点
  不在 `ruffle-player` 上（例如点了 ⚙ / 菜单里的 `<button>` / 编辑布局的 完成/重置，或 WebView
  窗口短暂失焦；甚至只是点一下非聚焦的 ⚙ div，Chrome 也会把 activeElement 从 Ruffle 宿主变成 BODY），
  `has_focus` 变 false，此后所有合成 keydown/keyup 都被 Ruffle 丢弃 → 按钮亮、游戏无动作。
  只有再下一下游戏画面（Ruffle 自己的 `focus_on_press_callback` 调 `focus()`）才会恢复。
  另一风险：失焦期间被丢弃的 keyup 会留在游戏 `as.ikey._down[]` 里（`onKeyUp` 之前 `_down=true`，
  `onKeyDown` 对已 down 的键直接忽略）导致单键卡住，直到补发同键 keyup。
- 修复（`boot.js`）：
  - 新增 `ensureGameFocus()`：每次 `dispatchKey`（keydown/keyup）前若 `document.activeElement`
    不是 `player`（且在后台不可见/窗口无焦点时跳过），先 `blur()` 旧焦点元素并 `player.focus()`，
    把 `has_focus` 拉回 true，再发键。
  - 新增 `refocusGameForce()`：窗口 `focus` / `visibilitychange→visible` / 点“完成”退出布局编辑后，
    blur+focus 强制触发一次 focusin，确保 Ruffle 的 `has_focus` 复位。
  - 新增 `replayKeyUps()`：恢复焦点时给所有"当前未按下"的动作补发 keyup（Ruffle 对无匹配 keydown
    的 keyup 直接忽略，不会误触；能清掉失焦时丢失 keyup 造成的卡键）。
  - `window blur` 仍 `releaseAllKeys()`；`visibilitychange→hidden` 释放、`visible` 强制回焦。
  - 保留原有 MIN_HOLD_MS=70ms（防同帧按下+抬起丢失）不变。
- 真机复现与验证（旧 APK `4f0f59c3…` → 新 APK `c7da066b…`）：
  - 旧版复现：点 ⚙（activeElement 变 BODY）→ `Input.dispatchTouchEvent` 按 ▶ 0.5s：窗口收到
    keydown/keyup 事件、▶ 高亮但角色原地不动（旧版截图已随临时截图清理）。
  - 新版：点 ⚙ 开/关菜单（activeElement=BODY）→ 按 ▶：`ensureGameFocus` 先回焦
    （activeElement 变回 RUFFLE-PLAYER，并补发 16 个未按下动作的 keyup）→ 角色正常向右移动；
    ⚙ → 调整按键位置 → 完成（`e-done`）后 activeElement 直接回到 RUFFLE-PLAYER。
  - 多键/快按压测（`scripts/dev_keytest.py`，CDP 触摸）：30 次"左+上"短按 15-45ms 交替
    "右+下" 短按（fast 模式）、10 次 250-600ms 双键交替（stress 模式）、双键长按 4.2s：
    keylog 全部配对（downs=ups=30/30/31/30，无 double-down/up-no-down）、无 focusout；
    测试后按 ▶ 角色正常移动。
- 仍属原版游戏行为的短暂"无输入"（未改，和电脑版一致，不是按键 bug）：
  - 走到地图边界切换地图：`MoveLock→createExcess` 把 `Player.action=false` 约 40 帧（~1.7s），
    `Excess_mc` 动画结束 `JumpMap` 才恢复；新手村↔阳光沙滩来回走会反复触发（真机走 22s 录像
    `captures/v3/walk_sheet.png` 可见黑条转场）。
  - 被怪击飞 `setfly`（`flyMode`，约 0.5-1.5s）或死亡重伤提示框（需点"原地复活/返回主城"）期间
    同样不响应方向键；测试存档在阳光沙滩被 1 级三角龙打死即见"你已身受重伤"框。


**本轮补充 3：内置 `百分百橙装2.0.swf`**
- 核对结论：当前 APK 的 `game.swf` 本来就来自 `百分百橙装2.0.swf` 内嵌的 `DefineBinaryData(id=3)`（解压后 8,785,941 字节 = `build/www/rawgame.swf`），修改内容都在：把最终 `game.swf` 与未修改对照 `orig.swf` 比对——
  - 整数常量 `1000000000`：rawgame/game 2 处（`便便`、`动物头骨` `sell:1000000000`，出售价 = /10 = 1 亿/个），orig.swf 0 处；
  - 字符串 `月饼999` / `双倍掉宝999` / `魔石999` / `霸王角龙坐骑`：rawgame/game 分别 2/2/2/5 处，orig.swf 0 处（`as.store` 商店修改）；
  - `config.as itemlvup()` 全部 `pc:100`（强化 100% 成功）。
- 除确认外，按“增加内置”字面把原始外壳文件原样打包进 APK：`assets/www/百分百橙装2.0.swf`（SHA-256 `cfef…`，7,511,099 字节），APK 100,296,773 → 107,808,916 字节。
- 登录界面底部说明改为：`内置版本：百分百橙装2.0 修改版 · 离线单机版 · 存档保存在本机 · 流程与电脑版一致：…`（`index.html` 新哈希 `f7a4aebf…`）。
- 尝试直接用 Ruffle 加载外壳 `百分百橙装2.0.swf`（`test_main.html`）：Ruffle 能载入 SWF v9 940×600@30fps，但画面全黑——外壳 `L4399Main` 是 AS3 4399 登录/控制壳，依赖 4399 网页接口与外部 ctrl swf，所以游戏仍用提取版 `game.swf` 运行（保留全部补丁与云存档）。
- 真机装新 APK：`sha256 53d75649…`，`lastUpdateTime 2026-12-22 19:20:41`；直接进入游戏时（用户在玩云存档 亚丁城 Lv61 游侠）可见属性浮窗等既有功能正常。


**本轮补充 4：启动兼容性——别的手机打开是 Ruffle“出了些问题 :(”**
- 现象：同一 APK 在测试机 vivo 正常，分享到另一台手机出现 Ruffle 自己的崩溃页
  “出了些问题 :( / Ruffle 在试图显示此 Flash 内容时遇到了一个重大问题。这不应该发生…… [反馈问题][查看错误详情]”
  （虚拟按键已画出，说明登录/启动脚本已运行，是 Ruffle 在 WebView 里加载/渲染 SWF 时崩溃）。
- 原因：Ruffle 跑在**系统 Android System WebView**（WASM + WebGL）里。截图文案对应 Ruffle 的
  “未知错误”panic（不是 SWF 取不到/CORS/WASM 下载失败）。在 Ruffle 0.9 nightly 里，渲染器创建失败会自动按
  `wgpu-webgl → webgpu → webgl → canvas` 降级，但**如果 wgpu-webgl 创建成功、首次渲染/着色器阶段发生
  wasm panic（常见于不同手机 GPU/驱动，如较老 Mali/Adreno、WebGL2 驱动 bug）或其它运行期 panic，
  Ruffle 不会自己换渲染器**，而是直接显示该崩溃页；另一台手机 WebView 版本旧/内存小也会触发。
- 修复（`boot.js`，新 APK `3b395a80…`）：
  - 记录 `console.error`、`window.error`、`unhandledrejection` 到 `BOOT_ERRORS`（过滤统计/广告噪音）。
  - `detectEnv()` 检测 WebAssembly / WebGL2 / WebGL1 / Android / Chrome(WebView) 版本；无 WebAssembly 时
    不启动 Ruffle，直接显示中文说明（请更新 Android System WebView / Chrome）。
  - `startGame()` 渲染器重试链：`auto`(wgpu-webgl 优先) → `webgl`(Ruffle 自带 WebGL1 渲染器，老 GPU 更稳) →
    `canvas`(纯软件兜底)；通过每次 `loadOpts.preferredRenderer` 指定；400ms 轮询 `ruffle-player.shadowRoot`
    里的 `#panic` 节点 + `load().catch()` 捕获失败，销毁旧 player 后自动换下一个渲染器重试。
  - 全部失败时显示自有诊断面板（不是 Ruffle 的英文/模糊崩溃页）：设备 UA/Android/WebView 版本、
    WebGL1/2、已尝试渲染器、错误日志；按钮：复制错误信息 / 重试（默认）/ 兼容重试 WebGL /
    兼容重试 Canvas / 返回登录（通过 `sessionStorage.gwd2_renderer` 强制指定渲染器重载）。
- 验证：
  - Playwright：正常路径仍用 `auto`(wgpu-webgl) 加载成功；禁用 WebAssembly 时显示中文说明面板；
    拦截 `game.swf` 返回坏数据强制触发 Ruffle panic → 自动尝试 `auto -> webgl -> canvas` 3 次后显示
    诊断面板（含 UA/WebView/渲染器列表/错误日志）。
  - 真机 vivo（APK `3b395a80…`，20:15 安装）：默认 auto 正常进入公告页；`sessionStorage.gwd2_renderer='webgl'`
    强制 WebGL1 渲染器也正常进入公告页（无 panic/fatal），说明降级渲染器在真机可用。
  - 分享给别人的排查建议：让对方装新 APK（`3b395a80…`）；若仍失败，点“复制错误信息”把诊断面板内容发来
    （含 WebView 版本与真实错误）；同时可先在对方手机应用商店更新 “Android System WebView”和“Chrome”。

## 产物

| 文件 | SHA-256 | 说明 |
|---|---|---|
| `国王的勇士2-手机版.apk` / `apk/build/gwd2-signed.apk` | `3b395a80e538808c43292ee805ec71ad9ce352a35c6c3dcf2b87deacca243882` | 最终签名 APK，107,821,204 字节（PC 完整流程 + 字库 + 可拖动按键 + 4399 登录/云存档 + 本机账号 + 输入修复 + canvas 字体渲染修复 + 真退出登录/切换账号 + 按键布局原生持久化 + 设备字体 FontFace 预加载（SimHei/SimSun） + mx TextArea 默认字体 SimHei 修复 + 存档槽点击高亮修复 + 背包/装备/仓库点击显示物品属性 + 虚拟按键焦点恢复 + 内置 百分百橙装2.0.swf 原文件 + **启动兼容性（渲染器自动降级 + 诊断面板）**） |
| `build/www/game.swf` | `6e6ed14006e6924b1bd39252fb9f896620648c9a319e068910af66a20963276f` | Net=true + Bridge 本地/云存档分支 + 保存回调防重入修复 + `mx.skins.halo.Defaults.fontFamily="SimHei"` + **Bag_mc/Depot_mc/Perty_mc setinfo/showinfo/hideinfo（点击显示物品属性）** |
| `build/www/boot.js` | `54c9bc3518ddfebdb646dbf45aba8369a9295c5a09ad4d96e2c199dca5c5e74d` | 云存档 JS 桥、登录界面、外网图片占位（修卡死）、虚拟按键、输入修复、真退出登录、原生布局持久化、启动前 FontFace 预加载（7 个字体名）、发键前恢复 Ruffle 焦点 + 失焦回来补发 keyup 清卡键、**启动诊断 + 渲染器自动降级（auto→webgl→canvas）** |
| `build/www/index.html` | `f7a4aebf5da1ad28a2a2e8b2d3200409658151b48ead7a548cbb50acdb74871d` | Ruffle 配置（`deviceFontRenderer:"canvas"`、`defaultFonts` 按文档 6 键映射 SimHei/SimSun）、登录界面（本机账号 + 4399 云存档登录区 + 底部“内置版本：百分百橙装2.0 修改版”说明） |
| `assets/www/百分百橙装2.0.swf` | `cfef609755f4258e72ae2732d63206a75bbfd2c50475e90ee45995a4e27e549f` | 用户提供的 4399 外壳原文件，原样内置进 APK（7,511,099 字节；游戏运行时仍用从其内嵌提取并打好补丁的 `game.swf`） |
| `build/www/assets/menu.swf` | `c1f99293f268626943e0423436d40d51e2f6dc36ef4ffb77a0129a576295be07` | 去掉 4399 域名检查 + 修复删档 + 标题/开场动漫可点击跳过 + **存档槽 onPress 高亮 & 触屏 rollOut 保活** |
| `build/www/fonts/simhei.ttf` | `aa4560dd8fe5645745fed3ffa301c3ca4d6c03cbd738145b613303961ba733b8` | Windows SimHei（9,753,388 字节） |
| `build/www/fonts/simsun.ttf` | `d3b80047bad8173ea573ec33fd29dafbc8b723a8443ab9a83459d1d6711eb1a7` | 从 Windows `simsun.ttc` 提取的 SimSun，GB2312 子集（2,086,764 字节） |
| `captures/cloud_backup_account.json` | `a33c750cb291a8af9ef8fcdc55ba6dde77ba3de44dc52bddc9efe37b8ba1da2f` | 真机测试前备份的真实 4399 云存档（index 0-7 原始响应，可用于恢复） |
| `original/百分百橙装2.0.swf` | `cfef609755f4258e72ae2732d63206a75bbfd2c50475e90ee45995a4e27e549f` | 用户提供的修改版外壳（只读副本） |
| `original/国王的勇士2.htm` | `f8b46ad48aa61212a5639f31f540fd7d9e2fcf26c531c2ba3b15ffe19dbeacad` | 4399 入口页 |

## 原理（关键发现）

1. **外层是 4399 AS3 加载器**。`百分百橙装2.0.swf` 是 4399 通用外壳（L4399Main），
   真正的游戏以 `DefineBinaryData`(id=3) 内嵌 CWS SWF。解压后得到游戏本体（8.7 MB，AS2/AVM1，940×600，8 帧）。
   外壳的 AS3 代码里写死 `gameid = "100011479"`。

2. **原版流程全在 `Net = true` 分支里**（见 `notes/pc-flow.md`）：
   - 根时间轴帧 1-2 → 加载页（image/voice/menu.swf，`loadMc` 进度，90 帧倒计时）
   - 帧 3 → 初始化 + `公告页`（sprite 2164,"新版本更新啦"），`stop()`
   - 点击"进入游戏" → 帧 4 `MenuLibraryMc.attach()`（menu.swf 标题动画 sprite 540/538，1230 帧）
     → 帧 5 `if(Net) stop()` 停住等待菜单
   - 标题动画结束 → `_parent.menu()` → Menu_mc frame1（"开始游戏/开发团队/游戏论坛"）→
     `islog` 登录通过 → frame2 **3 个存档槽**（`bridge.getListData` 返回 `[{index,title}]`，
     title 格式 `名字_职业_等级`；点槽确认 → `yesfunc`：已有档 `gameLoad`，空槽 `_parent.op()`）
   - `op()` → `OP_mc`（sprite 280，1650 帧）= 开场动漫 + 剧情 + **职业选择**（1627 帧：
     战士 M / 游侠 G / 魔法师 暂未开放）→ 取名 → 1650 帧 `gotoAndStop("game")`
   - 帧 7 `game` → 加载 figure/enemy/horse + `getData(7)`(Updatas) → 帧 8 → 新手装备/药水

3. **存档协议（Bridge index 语义）**：0,1,2=3 个存档槽主数据；3,4,5=对应槽 itembag；7=Updatas。
   存档字符串是 `dataChange(as.iso.save(...))` 编码的 AS2 字符串；`gameSave/gameLoad` 都经
   `islogFunc({type:"data_save"/"data_load", index})` → `Bridge.saveData/getData`。
   游戏内"设置(P) → 保存游戏"按钮调用 `gameSave(callback)`：主存档 → `saveBack`(itembag) →
   `saveUpdata`(Updatas) 的链式回调。

4. **之前的 "Net=false" 是错的**：它跳过菜单/标题/选职，直接以默认 `select=0`（战士）进游戏，
   导致"一进来就是战士、没有标题动画、没有存档选择"。本次改为 `Net=true` + 完整本地/云 Bridge。

5. **4399 云存档协议**（来自 4399 平台控制器 `ctrl_mo_v4.swf` 反编译 `unpacked/ctrl/scripts`，
   并对照真实服务器校正）：
   - 主机 `https://save.api.4399.com/`；`gamekey = MD5(MD5(gameid + "LPislKLodlLKKOSNlSDOAADLKADJAOADALAklsd" + gameid)).substr(4,16)`
   - `verify = MD5(MD5(MD5(saltA + ... + saltB)))`：saltA=`SDALPlsldlnSLWPElsdslSE`，saltB=`PKslsO`
   - `index.php?ac=get_token`（gameid, uid）→ **现在常返回空**；实测 token="" 继续即可
   - `?ac=get_session`（gameid, uid, gamekey, verify）→ 现在返回 `-1`；实测 session="" 继续即可
   - `?ac=get_list`（gameid, uid, token, gamekey, verify）→ JSON 数组 `[{index,title,datetime,status}]`
   - `?ac=get`（gameid, uid, index, token, gamekey, verify, session, refer）→ `{data, title, status}`
   - `?ac=save`（gameid, uid, index, title, data, token, gamekey, verify, session, refer）→ `"1"`
   - **鉴权靠 WebView 里的登录 cookie**：必须带上 `Pauth=uid|userName|...`（`CookieManager.getCookie("https://save.api.4399.com/")`）；
     不带 cookie 时服务器返回 `"Error: no login."`
   - **data 编码**：`base64( zlib( AMF3 String(存档字符串) ) )`；
     AMF3 字符串 = `0x06` + U29 `(len<<1)|1`（**7 位分组、高位组在前/大端序**，与 Flash ByteArray.writeObject 一致）
     + UTF-8 字节。注意：U29 大端序是本轮用真实云端存档抓出并修正的关键点（原以为小端会导致中文/长串长度头错误）。
   - 4399 服务器上的 index 6 未使用（测试写入过 `Empty/Empty`）；index 8 会报 `Index is out of range`。

## 改动清单

### SWF 补丁（FFDec 反编译 → 改源码 → `-importScript` 重编译）

**game.swf**（`build/import_clean/scripts`）

| 文件 | 改动 |
|---|---|
| `frame_1/DoAction.as` | `var Net = false` → **`var Net = true`**（启用原版完整流程）；`setLogoutCallBackFunc` 去掉 `javascript:window.location.reload()`；`LoginCallBackFunc`/`setLoginCallBackFunc` 加 `logincallbackfunc` 存在性检查 |
| `frame_3/DoAction.as` | 移除先前注入的 `_root.job` 覆盖；`saveUpdata` 中先取出并清空 `gameSaveBack` 再调用（防同步存档回调重入） |
| `DefineSprite_670_Setting_mc/frame_1/DoAction.as` | 去掉 `callback` 里重复的 `_global.Config.root.saveBack(ret)`（原版异步流程遗留；同步云存档下会导致 itembag 保存无限循环） |
| `__Packages/AS2_4399_API/Bridge.as` | • 本地实现（SharedObject `gwd2_save`+账号 charCode）与**云分支**（`isCloud()`/`cloudCall`/`cloudLoadData`/`cloudSaveData`/`cloudListData`，经 `ExternalInterface.call("gwd2CloudList/Get/Save")` 调 JS）<br>• `_saveDataCallBackFunc` 对 `callBackFunc=null` 置空并在 `saveProcessFunc("saveuserdata")` 判空（updata 保存回调为 null）<br>• `isLog`/`showLogPanel` 返回当前账号 `{name, uid}`；`getListData` 云模式过滤 index 0-2<br>• `saveData` 大数据分块仅本地模式启用（云模式不分块） |
| `__Packages/mx/skins/halo/Defaults.as` | `_global.style.fontFamily = "_sans"` → `"SimHei"`（修 `mx.controls.TextArea` 任务/传送/打宝说明只剩英文数字；原因见"文字不显示（字体）修复 3"） |
| `DefineSprite_423_Bag_mc/frame_1/DoAction.as` | 我的背包：抽 `setinfo($o)`/`showinfo($o)`/`hideinfo()`；`onRollOver` 用 `setinfo(this)`；`onPress` 先 `showinfo(this)` 再 `openmenu`；`onRollOut` 在 `T.pin` 时不隐藏；`This.onMouseMove` 在 `T.pin` 时不跟随；菜单 `getNextHighestDepth()`；菜单关闭/点外部时 `hideinfo()` |
| `DefineSprite_478_Depot_mc/frame_1/DoAction.as` | 我的仓库：同上（与 Bag_mc 同一套 `setinfo/showinfo/hideinfo`） |
| `DefineSprite_625_Perty_mc/frame_1/DoAction.as` | 人物属性（已装备栏）：同上，`setinfo` 输出 等级/类型/位置/value/valuex 效果/介绍（与原 onRollOver 文本一致） |

**assets/menu.swf**（`unpacked/menu_patch`）

| 文件 | 改动 |
|---|---|
| `DefineSprite_411_Menu_mc/frame_1/DoAction_2.as` | 删除 4399 域名检查（原版非 4399 域名会 `_root.loadMovie("")` 清空游戏） |
| `DefineSprite_411_Menu_mc/frame_2/DoAction.as` | `delfunc()` 改为：写空槽 + 重置槽位文字 + 重新 `getListData` 刷新；`M{i}.onPress` 增加点亮（`P{id}._alpha=100`、`lightMc._visible=true`、`lightMc._x=this._x`）；`M{i}.onRollOut` 在 `newsMc._visible && newsMc.id==this.id` 时不复位（触屏抬手会触发 rollOut） |
| `DefineSprite_540_FLV/frame_1/DoAction.as` | 标题动画点击跳过：`onMouseDown → gotoAndStop(_totalframes)` |
| `DefineSprite_280_OP_mc/frame_1/DoAction.as` | 开场动漫任意点击跳到 1609 帧，之后可继续点过剧情/选职业 |

### 4399 登录 / 云存档（Android 侧）

- 新增 `Cloud4399.java`：4399 save API 客户端（MD5 三次签名、gamekey、token/session 容错、
  **Cookie 头**、AMF3 大端 U29 + UTF-8 → Deflater(zlib) → Base64；反向解码）。
  token/session 首次探测失败后缓存“不可用”，之后每次 list/get/save 只发 1 个 HTTP 请求（~70-300ms）。
- 新增 `CloudBridge.java`（`@JavascriptInterface`，JS 名 `Android4399`）：
  `cloudList/cloudGet/cloudSave/getUid/getUname/openLogin/logout/onLoginCookie`。
- `MainActivity.java`：
  - 挂载 `Android4399`；`CookieManager` 接受 cookie 与第三方 cookie
  - `open4399Login()` → WebView 打开 `https://my.4399.com/account/login`
  - `onPageFinished(4399 页面)` 注入 JS：每 800ms 轮询，自动点击"账号密码登录"标签；
    检测到 `document.cookie` 含 `Pauth=` 后 `decodeURIComponent` 并调 `Android4399.onLoginCookie(pauth)`
  - `handle4399Login(pauth)`：按 `|` 拆出 uid/姓名（Pauth 字段：`uid|username|...`，已用 4399 `header.js` 核对），
    存 `SharedPreferences("gwd2_4399")`，刷新云存档 cookie 缓存，跳
    `https://appassets.local/www/index.html?g=game.swf&uid=..&uname=..`（boot.js 延迟 1.5s 启动，避免 Ruffle 初始渲染时序崩溃）
  - 回到 appassets 页面时 `clearHistory()`（按返回键不会回到 4399 登录页）
  - `get4399Cookie()/refresh4399Cookie()`：缓存 `CookieManager.getCookie("https://save.api.4399.com/")`
- `AssetWebViewClient.java`：非 `appassets.local` 的 http(s) 请求中，**host 含 `4399` 的放行**
  （登录页资源 `my.4399.com` / `s1.img4399.com` / `ptlogin.4399.com` / `ptlogin.3304399.net` 等），
  其余仍返回空响应；`onPageFinished` 转交 `MainActivity.onPageFinished`。
- `boot.js`：`window.gwd2CloudList/Get/Save` 调 `Android4399.cloudList/cloudGet/cloudSave(uid,...)`；
  登录界面显示"已登录 4399 账号：xxx / 进入 4399 云存档 / 换个账号"；云模式启动时 FlashVars
  传 `uid` 与 `cloud="1"`；`Bridge.isCloud()` 据此切换云存档分支。
- `DebugLog.java`：把云调用/HTTP 摘要写到 `/sdcard/Android/data/com.gwd2.player/files/cloud_log.txt`
  （adb 可读，便于排查；每次启动清空）。

### 本轮修复的两个卡死/循环问题（重要）

1. **主城约 55 秒后必卡死（本地/云端模式都会）**：
   - 游戏 `Health_mc.func()` 在主城（`MapConfig.home`）每 1800 帧调用
     `imgloader("http://imga5.4399.com/imageyx/4399logo.gif", netmc)`；
     `frame_2.imgloader.onLoadError` 对 `"LoadNeverCompleted"` 立即重试 `loadClip`；
   - 我们的 `boot.js` fetch 拦截对外网请求直接 `Promise.reject` → Ruffle 报
     `FetchError("Got JS error")` → 游戏无限同步重试 → 渲染线程 CPU 100% 卡死。
   - 修复：`boot.js` fetch 拦截器对**外网图片 URL**（`.gif/.png/.jpg/.bmp/.webp`）返回
     1x1 透明 GIF 的 `Response(200, image/gif)`，加载“成功”不再重试；其余外网请求仍拒绝。
   - 验证：Playwright 进游戏后挂机 120s+ 响应正常；真机进亚丁城 72s+ 无卡死。

2. **游戏内"设置 → 保存游戏"导致 itembag 无限保存循环**：
   - `Setting_mc.callback(true)` 里调用 `_global.Config.root.saveBack(ret)`（原版异步流程遗留），
     而 `saveUpdata` 又调用 `gameSaveBack(true)`（= `Setting_mc.callback`）后才 `gameSaveBack = null`；
     同步桥回调下形成 saveBack → saveData(3) → saveUpdata → callback → saveBack… 递归，
     `cloudSave` 被每 ~100ms 调用一次（4399 日志实测 28 次+）。
   - 修复：`Setting_mc.callback` 去掉重复的 `root.saveBack`；`saveUpdata` 先取出并清空
     `gameSaveBack` 再调用；`Bridge` 对 null 回调判空并跳过。
   - 验证：真机点"保存游戏" → 依次 `save idx=0(玩家_1_60, 4310字) → idx=3(itembag) → idx=7(updata)`，
     均返回 `"1"`（各 1 次，总耗时 ~0.7s），游戏继续正常运行。

### 文字不显示 / 裁切 / 位置偏移（字体）修复

分三层，全部叠加才与电脑版显示一致：

1. **字形来源**：game.swf 里动态文本用设备字体（`SimHei` / `SimSun` / `SimSun_12pt_st` 等），
   Ruffle 在 WebView 里找不到系统字体 → 空白（日志：`Unknown device font "SimHei"`）。
   修复：打包 `fonts/simhei.ttf` + `fontSources: ["fonts/simhei.ttf"]`。

2. **字形渲染路径**：Ruffle 的 `deviceFontRenderer` 默认是 `"embedded"`，
   只把设备字体当作"嵌入式字体"处理——而 SWF 里 SimSun/SimSun_12pt_st 等标签本身**没有任何字形**。
   结果：**先 `createTextField` 再 `BitmapData.draw()` 的文本全部空白**——`npc.as create()` 的 NPC 名字
   （`nameT`）、`DefineSprite_2165 CreateName()` 的角色头顶名字、`News_mc T.htmlText = mission.alltext()`
   的任务列表。修复：`index.html` 配置 `deviceFontRenderer: "canvas"`（设备字体改由 canvas 绘制）。
   验证：真机 + Playwright 均可见 `4399小勇士`、`娜娜`、`- 任务列表（共1个）`、怪物名/宠物信息/商店文字。

3. **canvas 字体度量 & Flash 默认字体（本轮根因）**：
   - Ruffle canvas 渲染器直接把 SWF 的字体名当 CSS font-family 交给浏览器 canvas
     （源码 `web/src/ui/font_renderer.rs` `CanvasFontRenderer::to_font_str`，64px 逐字 `fillText`）。
     Android WebView 没有 Windows 的 SimHei/SimSun → 回退到 Noto CJK：
     `fontBoundingBoxAscent+Descent` 13+4=17px、宽度 177.3 vs Windows 的 10+2=12px、180。
     行高变大 → 固定高度多行文本第 3 行被裁（**存档槽"等级：N"消失**）、所有文字基线/居中偏移、
     部分对话框文字溢出被裁。
     修复：`boot.js` 在创建 Ruffle 前用 `FontFace` 把 `fonts/simhei.ttf` 与 `fonts/simsun.ttf`
     （Windows `simsun.ttc` 提取 SimSun，GB2312 子集 2.0MB）注册为 `SimHei / SimSun / SimSun_12pt_st /
     _sans / Times New Roman / Arial / Arial Black`（`startGame` 等 `fontsReady` 后再 `createPlayer`）。
     注册后 canvas 探测：这些名字全部解析到 `w=180, fAsc=10, fDesc=2`，与 Windows Chromium 完全一致。
   - **`_sans` 默认字体**：任务/传送/打宝说明是 Flash MX 组件 `mx.controls.TextArea`（`textT`），
     其 `label` 文本框的默认 `fontFamily` 来自 `mx.skins.halo.Defaults` 的 `_global.style.fontFamily = "_sans"`。
     Ruffle 里 `_sans` 走 `DefaultFont::Sans`；而 web 版只在 `deviceFontRenderer="embedded"` 时才在
     `create_player()` 里调用 `setup_fonts()` 应用 `defaultFonts`（canvas 模式整个跳过，见
     `web/src/builder.rs`）→ `_sans` 始终解析到 Ruffle 自带 Noto Sans（仅拉丁字形）→
     中文全部空白，只剩 `1`、`NPC`、`HI`、`x1`、`+10`（颜色标签正常）。桌面 Chromium 同样复现，
     所以与 Android 字体无关。修复：`Defaults.as` 的 `fontFamily` 改为 `"SimHei"`，重编译 game.swf；
     TextArea 文本走 `SimHei` 设备字体 → canvas 渲染 → 中文完整。
   - `index.html` 的 `defaultFonts` 顺便改为 Ruffle 文档规定的 6 个键
     （`sans/serif/typewriter/japaneseGothic/japaneseGothicMono/japaneseMincho`）；canvas 模式下不使用，
     仅供 embedded 模式/其他播放器参考。

### 退出登录 / 切换账号（本轮修复）

之前"换个账号"只清了 JS 侧的 `localStorage`，原生 `SharedPreferences("gwd2_4399")` 和 WebView 的
4399 cookie（`Pauth`）都还在，所以下次仍直接进入原账号（用户只能靠"删掉账号记录"绕过）。

- `MainActivity.logout4399AndReload()`：`logout4399()`（清 `gwd2_4399` 的 uid/uname +
  `CookieManager.removeAllCookies` + `flush`）→ `webView.post` 里 `evaluateJavascript` 清
  `localStorage.gwd2_4399_uid/gwd2_4399_uname/gwd2_account` 与 `sessionStorage.gwd2_autostart`
  → 重新加载 `index.html?g=game.swf`（无 uid 参数 → boot.js 显示登录界面）。
- `CloudBridge.logout()` → 上述方法；`boot.js` 的"换个账号"先清本地记录再调
  `window.Android4399.logout()`。
- 验证：真机点"换个账号" → 日志 `logout4399AndReload` → 回到登录界面，账号输入框为空，
  4399 登录区回到"使用 4399 账号登录"按钮（cookie 已清）。

### 按键布局持久化（本轮修复）

之前只写 `localStorage.gwd2_layout_v1`，WebView 数据被清/换设备就丢，且部分场景不落盘。

- 原生：`MainActivity.getLayoutJson()/saveLayoutJson()/clearLayoutJson()` →
  `SharedPreferences("gwd2_layout")` key `json`；`CloudBridge` 暴露
  `loadLayout()/saveLayout(json)/clearLayout()`。
- `boot.js`：`loadLayout()` **优先**读原生（`Android4399.loadLayout()`），回退 localStorage；
  `saveLayout()` 双写；`clearLayout()` 双清。
- 验证：真机 ⚙ → 调整按键位置 → 拖动"攻" → 日志 `saveLayoutJson len=473` → 完成 →
  强停应用并重开 → 公告页"攻"仍在拖动后的位置。

### 账号 / 存档

- 本机账号：登录界面输入账号名 → `localStorage.gwd2_account` → FlashVar `user` →
  SharedObject `gwd2_save_<账号charCode>`，每账号 3 槽。
- 4399 云存档：见上；与电脑版共用 4399 云端（gameid=100011479）。
- 删档：槽位 ⊗ → 确认 → 写 `Empty/Empty`（云模式写云端）+ 刷新列表。
- ⚙ 菜单"切换账号 / 登录"：游戏内直接盖出登录界面（不重载，保留游戏现场）；
  再点"换个账号"即走真退出流程（清原生 prefs + 全部 cookie + localStorage/sessionStorage，
  重载回到登录界面），可换本机账号或重新登录另一个 4399 账号（见"退出登录 / 切换账号"节）。

### 虚拟按键

- 改用 **Pointer Events**，每键独立 `pointerId` + `setPointerCapture`，支持多指同时按。
- **可拖动布局**：⚙ → "调整按键位置"，拖动保存到原生 `SharedPreferences("gwd2_layout")`
  + `localStorage.gwd2_layout_v1`（百分比坐标），重启后恢复（见上节）。
- **按键无响应修复**：最短按住时间 **70ms**（`MIN_HOLD_MS`）；只派发一次 KeyboardEvent；
  失焦/切后台 `releaseAllKeys()`。
- 键位（`__Packages/as/player.as`）：
  `up:87 down:83 left:65 right:68 attack:74 jump:75 tool0-4:49-53 skill0-4:72/85/73/79/76 horse:81`。

### 性能 / 卡顿优化

- 去掉强制 `quality: "high"`；`logLevel: "error"`。
- `boot.js` 拦截外网请求（外网图片返回透明 GIF，其他拒绝）；`AssetWebViewClient` 非 4399 外网返回空。
- `openUrlMode: "deny"`；`preferredRenderer: "wgpu-webgl"`。

### Android 壳

- `MainActivity.java`：横屏全屏 WebView、常亮、远程调试、`Android4399` 桥、登录回调、cookie 缓存、历史清理。
- `AssetWebViewClient.java`：`appassets.local` → `assets/www`；4399 域名放行；MIME（wasm/swf/ttf 等）。

## 构建链（手工，无 gradle）

```
cd re/gwd2
# 1) 解出游戏本体 / 反编译（已有产物）
# 2) 打补丁（build/import_clean/scripts、unpacked/menu_patch）后重编译
java -jar build/ffdec/ffdec-cli.jar -importScript build/www/mod_game.swf build/www/game.swf build/import_clean/scripts
java -jar build/ffdec/ffdec-cli.jar -importScript build/assets_menu_orig.swf build/www/assets/menu.swf unpacked/menu_patch
# 3) 同步 web 层 / 资源 / 字库 到 apk/app/src/main/assets/www
cp build/www/{index.html,boot.js,game.swf} apk/app/src/main/assets/www/
# 4) 构建 APK（d8 用 build-tools 36.0.0：34.0.0 的 d8 对 javac --release 8 的匿名类会 NPE）
cd apk
javac -encoding UTF-8 --release 8 -cp /d/Android/AndroidSDK/platforms/android-34/android.jar -d build/classes app/src/main/java/com/gwd2/player/*.java
cmd //c "D:\\Android\\AndroidSDK\\build-tools\\36.0.0\\d8.bat --lib D:\\Android\\AndroidSDK\\platforms\\android-34\\android.jar --min-api 24 --output build\\dex build\\classes\\com\\gwd2\\player\\*.class"
python pack.py && /d/Android/AndroidSDK/build-tools/34.0.0/zipalign.exe -f -p 4 build/app-full.apk build/app-aligned.apk
cmd //c "D:\\Android\\AndroidSDK\\build-tools\\34.0.0\\apksigner.bat sign --ks keystore\\gwd2.keystore --ks-pass pass:gwd2pass --ks-key-alias gwd2 --key-pass pass:gwd2pass --out build\\gwd2-signed.apk build\\app-aligned.apk"
```

keystore: `apk/keystore/gwd2.keystore`（别名 gwd2，密码 gwd2pass，自签名）。

## 验证

**桌面 Playwright（Chromium + 本地 http 服务）**：
- 完整流程（本地账号）：公告 → 标题跳过 → 菜单 → 开始游戏 → 选存档 → [是] → 开场动漫 → 选职业（游侠）→
  新手村；首次进游戏自动 `gameSave`，LSO `gwd2_save_<账号码>` 生成 8.4KB；刷新后读档正常；删档正常。
- 云存档（桩 `Android4399`）：登录界面显示 "已登录 4399 账号：云端测试" → 进入 4399 云存档 →
  存档槽显示云端 `玩家 职业:游侠 等级:1` → 读档调用 `cloudGet(0,3,7)` → 进入游戏 →
  自动存档 `cloudSave(0,3,7)`；"设置(P) → 保存游戏" → 各保存 1 次（无循环）。
- 卡死复现与修复：修复前进入主城约 54s 后页面无响应（日志刷 `imga5.4399.com/imageyx/4399logo.gif` 错误）；
  修复后挂机 120s+ 正常。
- 字库：`Unknown device font` 警告消失。

**真机 vivo V2230A（APK 最新版 `c7da066b…`，100,296,773 字节，2026-12-22 18:20 安装）——虚拟按键焦点丢失修复实测**：

- 旧 APK（`4f0f59c3…`）复现：已聚焦游戏后点 ⚙（div 非聚焦，浏览器把 activeElement 变 BODY）→ 用
  CDP 触摸按住 ▶：window 收到 `keydown d / keyup d`（`window.__klog`），▶ 高亮，但截图比较角色完全没移动
  （`kp_00_before`/`kp_01_hold_right` 同位置）；点一下游戏画面后恢复。
- 新 APK（`c7da066b…`）：从全新进程登录→进游戏→点 ⚙ 开/关（activeElement=BODY）→ 按住 ▶ 0.85s：
  角色正常向右移动约 1/4 屏；并且按下的瞬间 `document.activeElement` 被 `ensureGameFocus()` 拉回
  `RUFFLE-PLAYER`，`window.__klog` 先出现 16 个未按下键的补发 keyup、再 `keydown d ... keyup d`。
- ⚙ → 调整按键位置 → 点"完成"（`<button>`，会让焦点离开 Ruffle）：`e-done` 回调 `refocusGameForce()`
  后 `activeElement=RUFFLE-PLAYER`；随后按 ▶ 同样正常移动（`captures/v3/focus_after_gear_s.png` 角色已向右走）。
- 压测 `scripts/dev_keytest.py`（CDP `Input.dispatchTouchEvent` 双指）：fast 30 轮（每键 15-45ms 短按、
  左+上/右+下 交替）、stress 10 轮（250-600ms 双键交替）、左+上长按 4.2s 期间每 0.7s 采样：
  `keydown/keyup` 全部配对（65/87/68/83 各 30；无 double-down、无 up-no-down）、focus 全程 RUFFLE-PLAYER；
  压测后按 ▶ 角色正常移动（`captures/v3/fast_stress_probe_s.png`）。
- 走地图边界真机 22s 录像（`walk_sheet.png`）：新手村→阳光沙滩有 ~1.7s 黑条地图转场（期间无输入响应），
  随后正常；在阳光沙滩被三角龙打死出现"你已身受重伤"对话框（选择"返回主城"回新手村）——均为原版
  游戏逻辑（PC 同样），不是按键事件丢失。

**真机 vivo V2230A（上一版 APK `4f0f59c3…`，100,296,773 字节，2026-12-22 16:40 安装）——物品属性查看实测**：

- **我的背包**：进游戏 → 点底部"背包" → 点 `小型治疗药剂` → 左侧出现属性面板
  `小型治疗药剂 / 类型：道具 / 持有数量：10 / 999 / 出售价格：100 / 使用等级：1 /
  介绍：这个药剂可以让你在10秒内恢复30%的血量！`，右侧同时弹出 `使用/快捷键/出售/丢弃/关闭`
  （`captures/v3/ii_05_zoom.png`、`ii_05_item_s.png`；面板在背包窗口左侧空白，避开虚拟按键）。
  点 `使用`（已确认可用）：菜单关闭、面板隐藏、魔法值 122→126 回满（`ii_17_used_s.png`）。
- **人物属性（已装备栏）**：点"属性" → 点头上的 `猎户发型` → 右侧出现属性面板
  `猎户发型 [未鉴定] / 等级：1 / 类型：装备 / 位置：头部 / 生命值上限：+6 / 防御力：+6 /
  介绍：猎户套装之一`，同时菜单 `卸下/关闭`（`captures/v3/ii_08_perty_item_s.png`）。
  点 `卸下`：HP 147→141、发型回背包（8/79）；回背包点 `装备` 重新装备：HP 回 147、背包 7/79
  （`ii_15_reequip_s.png`）。菜单动作/关闭菜单时 `hideinfo()` 均隐藏面板。
- **我的仓库（Depot_mc）**：与 Bag_mc 同一套补丁（`setinfo/showinfo/hideinfo`、菜单深度与关闭联动），
  本地测试存档不在含仓库管理员的城镇，未在真机走到该窗口；桌面代码走查确认与 Bag 一致。
- 桌面 Playwright 回归（`scripts/pw_baginfo.py`）：背包点物品 → 属性面板 + 菜单、点击外部关闭正常
  （`captures/v3/bag_01_item.png`）。

**真机 vivo V2230A（上一版 APK `2ea08761…`，100,292,677 字节，2026-12-22 15:37 安装）——本轮四项修复实测**：

1. **存档槽 3 行完整 + 对齐**：登录本机账号 玩家 → 存档槽显示 `玩家 / 职业：游侠 / 等级：1`
   （`captures/v3/p3_slots_s.png`）。修复前对照（同法截图，已随临时截图清理）：无字体时只有 2 行（没有等级），
   临时注入 FontFace 后恢复 3 行——证明是 Android 缺字体的度量问题。
   字体注册后 canvas 探测 `SimHei/SimSun/SimSun_12pt_st/Times New Roman/_sans/Arial/Arial Black`
   全部 `w=180, fAsc=10, fDesc=2`（与 Windows Chromium 相同）。
2. **触屏点存档槽高亮**：`adb shell input tap` 点槽 1 → 立绘 alpha 100 变亮 + 光圈出现 + 确认框
   （`captures/v3/q2_touch_slot_s.png`，与桌面 hover 效果一致）；点[不]恢复、点[是]正常读档进新手村。
3. **任务说明完整**：新手村 → 娜娜 → 点对话 → 任务列表 `1. 欢迎来到哒哒大陆！` → 点任务 →
   `任务：欢迎来到哒哒大陆！` / `等级：1 以上` / `NPC：娜娜` /
   `介绍：HI，看来你已经选择了你的职业和小伙伴，我要给你上第一堂课，从我这里一直朝右走是海边，
   那里有很多三角龙，你只要去战胜一头就行，战胜了一只三角龙后来找我！` /
   `需求：◆ 三角龙 x1` / `奖励：◆ 金钱 +10`（`captures/v3/q8_detail_s.png`）。修复前只剩 `1/NPC/HI/x1/+10`。
4. **传送说明完整**：飞艇管理员 → 对话 → 传送列表 `1. 亚丁城 / 2. 新手村` → 点亚丁城 →
   `传送地点：亚丁城` / `传送等级：1 以上` / `传送价格：1000` / `传送需求：` /
   `地点介绍：哒哒大陆最繁华的城市，城镇里面有杂货商人，飞艇，锻造商人，道具商店和任务发布中心，
   是哒哒大陆练级待的最久的地方。`（`captures/v3/q13_senddetail_s.png`）。
5. 桌面 Playwright 复现（同 game.swf、同 canvas 配置）：修复前 `pw_na_detail.png` 同样只有碎片
   （说明与 Android 字体无关，是 Ruffle 的 `_sans` 默认字体）；`Defaults.as` 改 SimHei 后
   `pw_na_detail.png` 显示全中文，`window.__fontLog` 显示任务文本用 `64px "SimHei"` 渲染。

**真机 vivo V2230A（上一版 APK `bb8220e6…`，98,203,644 字节，2026-12-22 11:44 安装）——上一轮三项修复实测**：

上一轮（三项修复）实测顺序：

1. **退出登录/切换账号**：登录界面 → "换个账号" → 日志 `logout4399AndReload` → 登录界面，
   账号框空、4399 区回到"使用 4399 账号登录"。
   - 游戏内路径也验证：⚙ → "切换账号 / 登录" → 盖出登录界面（`captures/v2/switch_overlay2_s.png`，
     显示"已登录 4399 账号：fgh***（已隐去）"，下方"进入 4399 云存档 / 换个账号"）→ 点"换个账号"
     → 回到干净的登录界面（`captures/v2/after_switch_s.png`：无账号、无 4399 登录态），
     不再需要去系统设置里删应用数据/账号记录。
2. **重新登录**：点"使用 4399 账号登录" → 4399 登录页自动点"账号密码登录" → 已有 cookie 直接登录
   （`handle4399Login len=108`）→ 自动进入云模式（`cloudList` 657 字节）→ 3 个云端存档正常列出。
3. **文字**：读档进入 **地狱之城 LV:61**，可见 `- 任务列表（共1个）` 与 NPC 名（杂货商/中级驯兽师/魔界锻造师）；
   回 **新手村** 后确认角色头顶名 `4399小勇士`、NPC 名 `娜娜`/`节日礼包`/`充值大反馈`、
   任务 `- 登上骷髅之岛 【完成】 放弃` / `└ 恶灵术士 （完成）`、地名 `新手村` 全部正常。
   逐面板核对（截图在 `captures/v2/`：`final_ingame.png`/`final_pname.png`、`panel_attr2_s.png`、
   `panel_skill_s.png`、`panel_bag_s.png`、`panel_shop_s.png`、`walk_d2_s.png`、`fight_zoom.png`）：
   - 人物属性：`4399小勇士` / `职业：游侠` / `等级：120` / `生命值 1659` / `魔法值 1838.52` /
     `生命回复 16.95` / `魔法回复 16.5` / `攻击力 916.5` / `防御力 819.29` / `躲闪率 21%` /
     `暴击率 21%` / `移动速度 341.71%`，装备格 `头部/项链/护肩/衣服/手套/鞋子/武器` 文字齐全。
   - 人物技能：`当前悟性点：1000`、`近战突刺/光能箭/爆弹箭/天女散花/大天使炮`（各带 `最高级` 与说明文字）、
     `我的坐骑/主动技能/被动技能/快捷键/上一页/下一页`。
   - 我的背包：26/79 格、道具名（`新手村/亚丁城/地狱城/魔界` 传送卷等）、`金钱 100551401`。
   - 哒哒币商城：`装备/武器/坐骑/道具/时装` 分类、售价（`售价:1000` 等）、`试衣镜` 说明文字。
   - 阳光沙滩战斗：怪物头顶 `Lv.1 三角龙`、`当前地图剩余怪物数量：11→5`、掉落物 `动物头骨`、`金钱 x8`。
   以上均走 `createTextField`+`BitmapData.draw()` 路径，说明 `deviceFontRenderer:"canvas"` 修复覆盖全部界面。
4. **按键持久化**：⚙ → 调整按键位置 → 拖动"攻" → `saveLayoutJson len=473` → 完成 →
   `am force-stop` 后重开 → 云存档进入 → 公告页"攻"仍在拖动后的位置。
5. **选档对话框**：`是否确定选择这个存档!? [是] [不]` 中文正常渲染。

上一轮已验证（仍然有效）：

- 安装 → 登录界面显示"已登录 4399 账号：fgh***（已隐去）"（本机 WebView 已登录的 4399 账号）→
  点"进入 4399 云存档" → 公告 → 进入游戏 → 标题跳过 → 开始游戏 → **存档槽显示 4399 云端 3 个存档**：
  `玩家/职业:游侠/等级:60`、`4399小勇士/职业:游侠/等级:120`、`4399小勇士/职业:战士/等级:22`
  → 点第一个 → [是] → 读档进入 **亚丁城 LV:60 SP:1000**（`cloudGet 0→4795字, 3→6236字, 7→2503字`）。
- 在亚丁城停留 72s+ 以上正常（修复前约 55s 卡死）。
- 游戏内按 P 打开"游戏设置"→ 点"保存游戏"：
  `cloudSave idx=0 title=玩家_1_60 len=4310 → "1"`（~290ms）、
  `idx=3 itembag len=6236 → "1"`（~110ms）、`idx=7 updata len=2503 → "1"`（~60ms），
  各 1 次、无循环，保存后游戏继续运行。
- 4399 服务器侧核对：`get_list` 的 index 0/3/7 datetime 更新为 2026-12-22 02:54:43；
  云端 itembag(3)、updata(7) 与测试前备份**逐字节一致**；主存档(0) 读回解码后，
  `player.name/select/equip/quick/display/equipitem` 与备份完全一致，
  `player.value` 各属性三项和（角色真实数值：lv=59、exp=2986、expmax=24326、hp=9370、mp=8190、
  hpmax=870、mpmax=690、atk=395、def=118、thump=1、miss=1、spx=10、spy=6、speed=218）全部一致，
  仅三项随机拆分因 `perty.upset()` 重新随机而不同；`valuex.thump/miss` 被当前版本逻辑封顶为 78/50（旧档为 99）。
  备份中 57 个 `imap.ALLLIST[map].send.open` 条目丢失是因为当前 2.62 版 `imap.as` 中这些地图本就
  `send:null`（23 个可飞行地图的 send.open 全部保留为 true），属游戏版本差异，不影响存档。
- 本机账号回归：`pw_save.py`（最终 game.swf/boot.js/index.html）跑通，LSO 生成正常
  （`gwd2_save_27979_35797_21495`，8448 字节，账号 `gwd2_account`）。
- 设备上安装的 `base.apk` sha256：`bb8220e6…`、`2ea08761…`、`4f0f59c3…`、最新 `c7da066b…`，均与对应发布文件逐字节一致。
- 真机还能用 `adb forward tcp:9300 localabstract:webview_devtools_remote_<pid>` + CDP 调试；
  云调试日志 `adb exec-out cat /sdcard/Android/data/com.gwd2.player/files/cloud_log.txt`。
- **真机点击/按键工具**：`scripts/cdp_click.py <stage_x> <stage_y>` 用 SWF 舞台坐标（940×600）换算成
  CSS 坐标后走 CDP `Input.dispatchMouseEvent`；`scripts/cdp_hold.py <key> <ms>` 发 `rawKeyDown`/`keyUp`
  组合（游戏 `Key.isDown` 逐帧轮询，必须真按住）。**注意**：设备上 `Input.dispatchMouseEvent` 在
  任务对话框等场景会不触发 Ruffle 按钮（页面能收到 pointerdown 但游戏无反应），**真机触摸操作用
  `adb shell input tap <截图物理坐标>`**（触屏事件 Ruffle 正常响应），DOM 按钮用 JS `.click()`。

## 已知限制

1. **法师**：游戏内职业选择界面本身显示"魔法师 暂未开放"（原版即如此/资源缺失），只能选战士/游侠。
2. **4399 云存档需要真实 4399 登录**：云端数据是账号私有的，登录态靠应用内 WebView 的 4399 cookie
   （`Pauth`）。登录页偶尔有验证码/风控时需按页面提示手动完成；登录成功后会自动读 `Pauth` 跳回。
   若 4399 关闭该旧接口，则需退回本机账号模式（仍可用）。
3. **4399 账号登录按钮依赖网络**：无网络时登录页打不开；本机账号模式不受影响。
4. **旧版（Net=false）存档不迁移**：格式不同（`_gwdys_2.52nd_` vs `gwd2_save_<账号>`）。
5. **后台被系统清理**：vivo 的"一键清理/单应用清理"在内存紧张或空闲时会强停本应用（`single-cleaner`），
   属系统行为；重新打开应用再点"进入 4399 云存档"即可（存档在云端）。
6. **测试写入的云存档**：本轮真机验证在真实账号 `****（已隐去）`（fgh***（已隐去））上执行了"保存游戏"，
   账号云端 index 0/3/7 的 datetime 变为 2026-12-22 02:54:43（数据与测试前语义一致，见上）；
   index 6 为 `Empty/Empty`（测试用）。测试前原始响应备份在 `captures/cloud_backup_account.json`，
   如需完全还原可重新 POST `ac=save`（脚本方法见 `scripts/probe_cloud.py`）。
7. **外网资源**：4399 统计/广告仍被拒（日志有报错但不影响游戏）；4399logo.gif 返回 1x1 透明图。
8. **修改版内容**：`百分百橙装2.0.swf` = 4399 AS3 外壳 + 内嵌修改版游戏本体（见“本轮补充 3”：便便/动物头骨 1 亿、商店 月饼999/双倍掉宝999/魔石999、强化 100% 等；对照 `orig.swf` 均无）。
9. **反外挂锁号画面（DefineSprite_230_lock_zuobi）**：其静态 HTML 文本里写死 `face="_sans"`
   （不在 mx Defaults 的修复范围内），该提示的中文在 canvas 模式下仍会缺失（只剩数字/英文）。
   正常游戏流程不会触发；如出现需另行把该 HTML 的 `_sans` 改为 `SimHei`。
10. **虚拟按键叠加层**：按键 DOM 位于最上层，若拖到游戏 UI 按钮/存档槽上会拦截点击（和桌面版鼠标不同）；
    在 ⚙ → "重置按键位置" 可恢复默认布局。
11. **FontFace 预加载尺寸**：新增 `fonts/simsun.ttf`（SimSun GB2312 子集 2.0MB），APK 从 98.2MB 增至 100.3MB。
12. **商店类窗口属性仍是悬停显示**：`Store_mc`（杂货商店）、`Horseshop`（坐骑商店）、`Market_mc`
    （哒哒币商城）与背包用同一套"onRollOver 生成 T 浮窗 / onPress 隐藏并开菜单"逻辑，本轮只改了
    背包/仓库/人物属性（用户反馈范围）。在这几个商店点物品仍看不到属性；如需同样处理，按
    `scripts/patch_iteminfo.py` 的模式再套一层 `setinfo/showinfo/hideinfo` 即可。

## 复现命令（本轮）

```bash
cd re/gwd2
# SWF 重编译
java -jar build/ffdec/ffdec-cli.jar -importScript build/www/mod_game.swf build/www/game.swf build/import_clean/scripts
java -jar build/ffdec/ffdec-cli.jar -importScript build/assets_menu_orig.swf build/www/assets/menu.swf unpacked/menu_patch
# 同步到 APK 资源（fonts/simsun.ttf 与 menu.swf 也需同步）
cp build/www/{index.html,boot.js,game.swf} apk/app/src/main/assets/www/
cp build/www/assets/menu.swf apk/app/src/main/assets/www/assets/
cp build/www/fonts/{simhei.ttf,simsun.ttf} apk/app/src/main/assets/www/fonts/
# SimSun 子集生成（源码见下方"字体"说明）：
#   python -m fontTools.subset build/www/fonts/simsun.ttf --text-file=build/simsun_chars.txt \
#     --output-file=build/www/fonts/simsun.ttf --layout-features='*' --no-hinting
# 构建 APK
cd apk
javac -encoding UTF-8 --release 8 -cp /d/Android/AndroidSDK/platforms/android-34/android.jar -d build/classes app/src/main/java/com/gwd2/player/*.java
cmd //c "D:\\Android\\AndroidSDK\\build-tools\\36.0.0\\d8.bat --lib D:\\Android\\AndroidSDK\\platforms\\android-34\\android.jar --min-api 24 --output build\\dex build\\classes\\com\\gwd2\\player\\*.class"
python pack.py && /d/Android/AndroidSDK/build-tools/34.0.0/zipalign.exe -f -p 4 build/app-full.apk build/app-aligned.apk
cmd //c "D:\\Android\\AndroidSDK\\build-tools\\34.0.0\\apksigner.bat sign --ks keystore\\gwd2.keystore --ks-pass pass:gwd2pass --ks-key-alias gwd2 --key-pass pass:gwd2pass --out build\\gwd2-signed.apk build\\app-aligned.apk"
cp build/gwd2-signed.apk "../../国王的勇士2-手机版.apk"
```
