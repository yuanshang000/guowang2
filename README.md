# 国王的勇士2 · 手机版（Android APK）

把 4399 经典 Flash 页游《国王的勇士2》（用户提供的修改版 **百分百橙装 2.0**）用 **Ruffle（Flash 模拟器）+ Android WebView** 封装成可离线游玩的手机版 APK。

手机版完整还原了电脑版的进入流程，并补齐了触屏按键、4399 账号云存档互通、本机账号、字体/中文显示、物品属性查看、界面适配等一系列问题。

> 详细的技术分析、逆向过程、协议格式、补丁清单与验证记录见 [`re/gwd2/report.md`](re/gwd2/report.md)。

---

## 成品

| 项目 | 值 |
|---|---|
| 文件 | `国王的勇士2-手机版.apk`（= `re/gwd2/apk/build/gwd2-signed.apk`） |
| 大小 | 107,821,204 字节（约 102.8 MB） |
| SHA-256 | `3b395a80e538808c43292ee805ec71ad9ce352a35c6c3dcf2b87deacca243882` |
| 版本 | 内置版本：**百分百橙装2.0 修改版**（游戏本体来自 `百分百橙装2.0.swf` 内嵌 SWF） |
| 平台 | Android 7.0+（建议 Android 10+，需系统 WebView 支持 WebGL / WebAssembly） |
| 签名 | 自签名（keystore 未入库，自行构建时用任意 key 重签即可） |

> ⚠️ **GitHub 上传提示**：APK 超过 100 MB，GitHub 普通 git 仓库的单文件上限是 100 MB，所以 APK **没有** 放进本仓库的提交里。
> 上传时请用 **GitHub Releases** 作为附件（或用 Git LFS）。`.gitignore` 已把 APK、构建产物、字库/素材二进制、抓包与云存档备份排除在外。

---

## 截图

| 存档槽（姓名/职业/等级） | 触摸选档高亮 + 确认框 |
|---|---|
| ![存档槽](re/gwd2/captures/v3/p3_slots_s.png) | ![选档高亮](re/gwd2/captures/v3/q2_touch_slot_s.png) |

| 任务详情（完整中文） | 传送说明（完整中文） |
|---|---|
| ![任务详情](re/gwd2/captures/v3/q8_detail_s.png) | ![传送说明](re/gwd2/captures/v3/q13_senddetail_s.png) |

| 背包物品属性 | 已装备物品属性 |
|---|---|
| ![背包属性](re/gwd2/captures/v3/ii_05_zoom.png) | ![装备属性](re/gwd2/captures/v3/ii_08_perty_item_s.png) |

---

## 功能特性

### 游戏流程（与电脑版一致）
- 公告页 → 标题动画（可点击跳过）→ 开始游戏 → 3 个存档槽（新建/读取/删除）→ 开场动漫（可点击跳过）→ 职业选择（战士/游侠）→ 新手村
- 内置修改版「百分百橙装2.0」：商店出售大量道具/最终装备、便便等材料卖 1 亿、鉴定/强化 100% 成功等（详见报告「本轮补充 3」）
- APK 内同时原样内置了 `assets/www/百分百橙装2.0.swf` 外壳原文件（游戏运行时使用从其内嵌提取并打好补丁的 `game.swf`）

### 4399 账号 + 云存档（与电脑版通用）
- 登录界面点「使用 4399 账号登录（云存档）」，在应用内 WebView 打开 `my.4399.com` 登录，自动读取 `Pauth` cookie 完成登录
- 进入云存档后直接读取该账号在 4399 云端的存档（`save.api.4399.com`，gameid `100011479`），与电脑版共用同一份数据（主存档 0–2 / itembag 3–5 / Updatas 7）
- 游戏内「设置 → 保存游戏」把主存档/itembag/Updatas 写回云端
- 本机账号模式（存档按账号存本机 SharedObject，离线可用）与云存档并存
- **退出登录 / 切换账号**：清原生账号记录 + 全部 WebView cookie + localStorage/sessionStorage 后回到登录界面，无需删应用数据

### 触屏虚拟按键与布局
- 左侧方向键（可拖动）、右侧攻击/跳跃/骑马、技能键 H U I O L、道具键 1–5
- **Pointer Events + setPointerCapture**，支持多指同时按
- **按键布局持久化**：拖动后的布局保存在原生 `SharedPreferences("gwd2_layout")`（并同步 localStorage），重启/强停后保留；⚙ 菜单可「重置按键位置」
- 按键输入适配：最短按住 70 ms（防同帧按下+抬起丢失）；修复 Ruffle 失焦后键盘事件被丢弃问题（点过 ⚙ 菜单/编辑布局/窗口失焦后按键高亮但游戏无反应 → 自动恢复焦点并补发 keyup 清卡键）

### 显示修复
- 字体：打包 SimHei + SimSun（GB2312 子集），启动前用 `FontFace` 注册 `SimHei / SimSun / SimSun_12pt_st / _sans / Times New Roman / Arial / Arial Black` 到与 Windows 一致的度量，修复存档槽缺「等级」行、文字偏移/裁切
- Ruffle `deviceFontRenderer: "canvas"`：修复 `createTextField + BitmapData.draw()` 路径（NPC 名、玩家头顶名、任务列表）空白
- `mx.skins.halo.Defaults.fontFamily = "SimHei"`：修复任务/传送/打宝等 `TextArea` 说明只剩英文数字
- **物品属性查看**：点背包/仓库/人物属性里的装备或材料，在原操作菜单旁同时显示属性面板（名称、类型、持有数量、售价、使用/装备等级、职业、位置、属性加成、效果、介绍）
- 存档槽触屏点击高亮（原 PC 为鼠标悬停）
- 虚拟按键不发烫/不卡死：处理游戏每 1800 帧对外网 logo 图片的重试、修复「设置→保存游戏」的无限保存循环
- **启动兼容性**：自动检测 WebView/WebAssembly/WebGL 支持；Ruffle 初次渲染崩溃（不同手机 GPU/驱动下 `wgpu-webgl` 可能 panic）时自动按 `auto → webgl → canvas` 更换渲染器重试；全部失败显示中文诊断面板（含 WebView 版本、渲染器尝试记录、错误日志，可一键复制），并支持「兼容重试：WebGL / Canvas」

---

## 使用说明

1. 安装 APK，首次打开为账号登录界面。
   - **本机账号**：输入任意账号名点「进入游戏」（存档只存本机，离线可用）
   - **4399 云存档**：点「使用 4399 账号登录（云存档）」→ 在应用内登录 4399 账号 → 点「进入 4399 云存档」
2. 游戏内操作：
   - 左下方向键：移动（支持左手同时按方向 + 右手操作）
   - 右下：`攻`（J）、`跳`（K）、`骑`（Q）
   - 右侧竖排 `H U I O L`：技能快捷键；左侧竖排 `1 2 3 4 5`：道具快捷键
   - 右下角游戏底栏：属性 / 背包 / 技能 / 地图 / 设置 / 商店（与电脑版一致）
3. 左上角 ⚙：
   - 调整按键位置（拖动各按键后点「完成」；保存到原生存储）
   - 重置按键位置
   - 切换账号 / 登录（真正的退出登录：清 4399 cookie 与本地记录）
4. 游戏内「设置 → 保存游戏」可手动保存（云存档会写回 4399 云端）。

---

## 仓库结构

```
.
├── README.md                       ← 本文件
├── .gitignore                      ← 排除大文件/构建产物/个人数据
├── 国王的勇士2.htm / 百分百橙装2.0.swf   ← 原始来源文件（本地）
└── re/gwd2/                        ← 逆向与构建工作区
    ├── report.md                   ← 完整逆向与修复报告（推荐阅读）
    ├── notes/                      ← PC 原版流程分析
    ├── original/                   ← 用户提供的原始 SWF / HTM（只读副本）
    ├── scripts/                    ← 逆向/测试/补丁脚本（Playwright、CDP、FFDec 辅助等）
    ├── captures/v3/                ← 关键验证截图
    ├── build/
    │   ├── import_clean/scripts/   ← 打过补丁的 game.swf 反编译 AS2 源码（Net=true、Bridge 云存档、mx Defaults、物品属性等）
    │   └── www/                    ← Web 层源码：index.html（Ruffle 配置 + 登录界面）、boot.js（虚拟按键/云桥/字体预加载/焦点修复）
    ├── unpacked/menu_patch/        ← 打过补丁的 menu.swf 反编译 AS2 源码（去 4399 域名检查、删档、跳过、选档高亮）
    └── apk/
        ├── pack.py                 ← 打包脚本（资源 APK + classes.dex + assets/www）
        └── app/src/main/           ← Android 工程源码（MainActivity、CloudBridge、Cloud4399、AssetWebViewClient、DebugLog）
```

> 未入库的内容（见 `.gitignore`）：
> - `国王的勇士2-手机版.apk`、`re/gwd2/apk/build/`、`re/gwd2/apk/app/src/main/assets/`、`re/gwd2/build/www/` 下除 `index.html`/`boot.js` 以外的二进制（`game.swf`、`menu.swf`、Ruffle WASM、字体等）
> - `re/gwd2/scripts/probe_cloud.py`（含个人 4399 登录 Cookie，**不要上传**）
> - `re/gwd2/captures/` 中的云存档备份、调试日志等个人数据
> - `re/gwd2/apk/keystore/`（签名密钥）
> 完整构建所需的二进制素材（改造后的 `game.swf`/`menu.swf`、Ruffle WASM、字体等）保留在本地工作区对应路径。

---

## 从源码构建（概要）

依赖：JDK 8+、Android SDK（`android.jar` API 34、build-tools **36.0.0 的 d8**、34.0.0 的 zipalign/apksigner）、Python 3、FFDec（`re/gwd2/build/ffdec/ffdec-cli.jar`）、Ruffle Web 发行包文件（`ruffle.js` + 两个 wasm）、字体（`simhei.ttf`、从 Windows `simsun.ttc` 子集化的 `simsun.ttf`）。

```bash
cd re/gwd2

# 1) 重编译打过补丁的 SWF（基底：从 百分百橙装2.0.swf 提取的 mod_game.swf / assets_menu_orig.swf）
java -jar build/ffdec/ffdec-cli.jar -importScript build/www/mod_game.swf build/www/game.swf build/import_clean/scripts
java -jar build/ffdec/ffdec-cli.jar -importScript build/assets_menu_orig.swf build/www/assets/menu.swf unpacked/menu_patch

# 2) 同步到 APK 资源
cp build/www/{index.html,boot.js,game.swf} apk/app/src/main/assets/www/
cp build/www/assets/menu.swf apk/app/src/main/assets/www/assets/
cp build/www/fonts/{simhei.ttf,simsun.ttf} apk/app/src/main/assets/www/fonts/
cp build/www/百分百橙装2.0.swf apk/app/src/main/assets/www/

# 3) 构建 APK
cd apk
javac -encoding UTF-8 --release 8 -cp /path/to/android.jar -d build/classes app/src/main/java/com/gwd2/player/*.java
d8 --lib /path/to/android.jar --min-api 24 --output build/dex build/classes/com/gwd2/player/*.class   # 用 build-tools 36.0.0 的 d8
python pack.py
zipalign -f -p 4 build/app-full.apk build/app-aligned.apk
apksigner sign --ks keystore/gwd2.keystore --ks-pass pass:gwd2pass --ks-key-alias gwd2 --key-pass pass:gwd2pass --out build/gwd2-signed.apk build/app-aligned.apk
cp build/gwd2-signed.apk "../../国王的勇士2-手机版.apk"
```

完整命令与每一步的原理、校验数据见 [`re/gwd2/report.md`](re/gwd2/report.md)。

---

## GitHub Actions 自动编译 + Release + Pages

仓库已配好「推代码即出 APK」的流水线，不需要本地 Android SDK。

| 文件 | 作用 |
|---|---|
| [`.github/workflows/build-apk.yml`](.github/workflows/build-apk.yml) | 编译 APK、发布 Release、部署 Pages |
| [`scripts/ci-build-apk.sh`](scripts/ci-build-apk.sh) | 完整构建脚本（CI 与本地共用，已验证可复现 `game.swf` / `menu.swf` 哈希） |
| [`re/gwd2/scripts/extract_embedded.py`](re/gwd2/scripts/extract_embedded.py) | 从 `百分百橙装2.0.swf` 的 `DefineBinaryData(3)` 导出 `mod_game.swf` |
| `vendor/` | 构建用二进制素材：Ruffle（js + 2 个 wasm）、`simhei.ttf`/`simsun.ttf`、9 个 `assets/*.swf`、`assets_menu_orig.swf`、`ffdec.zip` |
| `docs/` | GitHub Pages 宣传 / 下载页（单页，无构建依赖） |

### 触发方式

| 触发 | 结果 |
|---|---|
| push 到 `master` / `main` | 编译 APK → 更新滚动 Release **`latest`**（资产固定 `gwd2-latest.apk`）→ 部署 Pages |
| push `v*` 标签（如 `v1.0.1`） | 编译 APK → 创建同名正式 Release（资产 `gwd2-1.0.1.apk`） |
| Actions 页「Run workflow」 | 可填 `version_name` / `version_code`，选择是否发 Release、是否部署 Pages |

版本号规则：tag 触发用 tag 名去掉 `v`；手动触发用输入的版本名；其余为 `1.0.<run_number>`；`versionCode` 默认 `10000 + run_number`。

### 一次性配置

1. **Pages**：仓库 `Settings → Pages → Build and deployment → Source` 选 **GitHub Actions**（首次推送后自动生效）。
   页面地址：`https://<用户名>.github.io/guowang2/`
2. **正式签名（强烈建议）**：不配置也能出包，但每次 CI 会生成一次性密钥，安装会因签名不同而需要先卸载。
   配好后新版本可直接覆盖升级。生成并上传 4 个 Secrets：

```bash
# 用现成的 keystore（如 re/gwd2/apk/keystore/gwd2.keystore）
base64 -w0 gwd2.keystore > keystore.b64
# → Secret ANDROID_KEYSTORE_BASE64     内容 = keystore.b64
# → Secret ANDROID_KEYSTORE_PASSWORD   = 你的 storepass
# → Secret ANDROID_KEY_ALIAS           = gwd2
# → Secret ANDROID_KEY_PASSWORD        = 你的 keypass
```

> 若没有现成 keystore，先生成一个长期使用的：
> ```bash
> keytool -genkeypair -keystore gwd2-release.jks -storetype JKS -alias gwd2 \
>   -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=GWD2"
> ```

### 本地用同一条命令构建

```bash
ANDROID_SDK_ROOT=/path/to/AndroidSDK VERSION_CODE=10001 VERSION_NAME=1.0.1 \
  bash scripts/ci-build-apk.sh
# 输出 dist/国王的勇士2-手机版-1.0.1.apk 与 dist/build-info.env
```

可用环境变量覆盖工具链：`D8_DIR`、`SIGN_DIR`、`ANDROID_JAR`、`FFDEC_DIR`；正式签名传 `KEYSTORE` / `KEYSTORE_PASSWORD` / `KEY_ALIAS` / `KEY_PASSWORD`。

---

## 关键实现点（速览）

| 问题 | 根因 | 解决 |
|---|---|---|
| 人物名字 / 任务列表空白 | Ruffle 默认 `deviceFontRenderer:"embedded"` 无法绘制 `createTextField + BitmapData.draw()` 文本 | `index.html` 设 `deviceFontRenderer:"canvas"` |
| 存档槽少「等级」行、文字偏移/裁切 | Android 没有 Windows SimHei/SimSun，canvas 回退 Noto CJK 度量不同（行高 17 vs 12） | `boot.js` 启动前 `FontFace` 注册打包的 SimHei/SimSun 等 7 个字体名 |
| 任务/传送说明只剩 `NPC/HI/x1/+10` | Ruffle canvas 模式忽略 `defaultFonts`，`_sans` 落到自带 Noto Sans（无中文） | 补丁 `mx.skins.halo.Defaults.as`：`fontFamily "_sans"` → `"SimHei"` |
| 云存档 | 4399 `save.api.4399.com` 需 WebView 的 `Pauth` cookie；数据 `base64(zlib(AMF3 字符串))` | `Cloud4399.java` 完整实现（MD5 签名、AMF3 大端 U29、zlib、Cookie） |
| 进入主城约 55 秒卡死 | 游戏定时加载外网 4399 logo，失败后无限同步重试 | `boot.js` 对外网图片返回 1x1 透明 GIF |
| 保存游戏无限循环 | 同步存储回调重入（`Setting_mc.callback` 重复 `saveBack`、`gameSaveBack` 清空过晚） | 两处 SWF 补丁 + Bridge 判空 |
| 点存档槽不亮 | PC 靠 `onRollOver` 悬停，触屏只有 `onPress` 且抬手 `onRollOut` 复位 | `menu.swf`：`onPress` 点亮 + `onRollOut` 在确认框打开时保活 |
| 物品属性看不到 | 属性浮窗只在 `onRollOver` 生成，触屏 `onPress` 会直接隐藏并开菜单 | `Bag_mc`/`Depot_mc`/`Perty_mc` 新增 `showinfo/hideinfo`，点物品同时显示属性面板与菜单 |
| 按多/按频繁后按键亮但游戏不动 | Ruffle 键盘处理要求 `has_focus`，点 DOM 按钮（⚙ 菜单/完成/重置等）或失焦后事件被丢弃 | `boot.js`：发键前 `ensureGameFocus()` 回焦 + `refocusGameForce()` + `replayKeyUps()` 清卡键 |
| 别的手机显示 Ruffle “出了些问题 :(” | 别的手机系统 WebView/GPU 驱动对 wgpu-webgl(WebGL2) 兼容差，首次渲染时 wasm panic；Ruffle 自身不降级 | `boot.js`：轮询 shadowRoot 的 `#panic`，自动按 auto→webgl→canvas 换渲染器重试；全部失败显示可复制诊断面板 |
| 退出登录/切账号无效 | 只清 localStorage，原生 prefs 与 4399 cookie 还在 | `MainActivity.logout4399AndReload()` 清原生 + `removeAllCookies` + 重载 |
| 按键布局不持久 | 仅 localStorage | 原生 `SharedPreferences("gwd2_layout")`，读写双写 |

---

## 已知限制

- **法师**：游戏内本身显示「魔法师 暂未开放」，只能选战士/游侠。
- **4399 云存档**需要真实 4399 登录（应用内 WebView，可能有验证码/风控）；接口若失效可退回本机账号模式。
- 4399 账号登录页需要网络；离线请用本机账号模式。
- 商店类窗口（杂货商店/坐骑商店/哒哒币商城）的物品属性仍是 PC 式悬停显示，本轮未加触屏属性面板。
- 反外挂「锁号」提示画面（`lock_zuobi`）的静态 HTML 写死 `_sans`，中文可能缺失（正常流程不会触发）。
- 虚拟按键 DOM 位于最上层，拖到游戏按钮/存档槽上会挡住点击（⚙ → 重置按键位置可恢复）。
- 地图边界切换转场（约 1.7 s）、被击飞、死亡重伤提示框期间不响应方向键，属原版游戏逻辑（电脑版同样）。
- vivo 系统的「一键清理」在后台可能强停应用，重新打开即可（云存档在云端）。

---

## 声明

- 本项目仅用于个人学习、研究与怀旧备份。游戏本体、美术、字体等版权归原作者及 4399 所有，请勿用于商业用途。
- 仓库不包含任何账号密码、Cookie 或个人云存档数据（相关文件已在 `.gitignore` 中排除）。
- 4399 登录仅在你自己的账号与设备上完成，登录态来自 WebView 中你自己登录后的 cookie。

## 致谢

- [Ruffle](https://ruffle.rs/)（Flash 模拟器） · [JPEXS Free Flash Decompiler](https://github.com/jindrapetrik/jpexs-decompiler) · Android SDK
