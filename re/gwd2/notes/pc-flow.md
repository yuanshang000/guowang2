# 原版 PC 流程（Net=true）— 反编译还原

## 根时间轴（game.swf，8 帧，标签 `game` = 第 7 帧）

| 帧 | 脚本 | 作用 |
|---|---|---|
| 1 | frame_1 | 定义 islogFunc/payMoneyFunc（4399 支付/存档接口封装）、`var Net = true` |
| 2 | frame_2 | 加载 image.swf / voice.swf / menu.swf，进度条，等 90 帧后 nextFrame |
| 3 | frame_3 | 初始化 player/npc/imap/item/skill…，定义 gameSave/gameLoad/saveData/loadData |
| 4 | frame_4 | `noticeUserLogOut` + `MenuLibraryMc.attach()` → 播放 **标题动画**（FLV 符号） |
| 5 | frame_5 | `if(Net) stop(); else nextFrame();` ← **Net=true 时停在这里等标题动画** |
| 6 | frame_6 | `if(Net) prevFrame(); else nextFrame();`（Net=true 不会到） |
| 7 | frame_7 | 加载 FigureLibrary/EnemyLibrary/HorseLibrary，然后 `getData(...,7)` 读 Updatas |
| 8 | frame_8 | `stop()`；新档发放新手装备/药水（Formatting 分支）→ 游戏开始 |

## menu.swf（标题 / 登录 / 存档槽）

```
frame_1/DoAction.as   MenuLibraryMc.attach() → attachMovie("FLV","flvmc",1)
frame_1/DoAction.as   op()  → attachMovie("OP_mc","opmc",1)   ← 开场动漫
                      menu()→ attachMovie("Menu_mc","menumc",1)
```

- **FLV 符号 = DefineSprite 540**（1230 帧，第 1 帧 play + stopSound，第 1230 帧 `_parent.menu()`）
  - 内部是 **DefineSprite 538**（1230 帧，1669 个 PlaceObject2 + 1230 个 SoundStreamBlock）
    → 矢量标题动画 + 流式音乐，**不是视频编码**，Ruffle 能直接播。
- **Menu_mc = DefineSprite 411**
  - frame 1：显示登录按钮（B0/B1/B2/logoutBtn），`noteMc.onPress()` 立即展开；播 MenuMp3
    - frame_1/DoAction_2：`ExternalInterface.call("window.location.href.toString")`，
      非 4399 域名 → `_root.loadMovie("")` **会清空游戏** ← 必须 patch 掉
    - 登录按钮：`islogFunc({type:"islog",callbackfunc:islog})` → islog 返回真 → `nextFrame()`
  - frame 2：**3 个存档槽** M0/M1/M2，`bridge.getListData(This,callbackfunc)`
    - `callbackfunc($ret)`：`$ret[i].index` / `.title`（格式 `名字_职业_等级`）
    - 点槽位 → `newsMc`（是否进入 / 删除确认）
    - `yesfunc()`：`_global.saveid = newsMc.id`；槽有档 → `gameLoad()`；空槽 → `_parent.op()`
    - `delfunc()`：写 "Empty"，回调 `setLogoutCallBackFunc` → `javascript:window.location.reload()` ← 要 patch
  - frame 3：作者页；frame 4：stop
- **OP_mc = DefineSprite 280**（1650 帧）= 开场动漫 + 职业选择 + 取名
  - frame 1609：stop，`onMouseDown` → nextFrame（点击继续）
  - frame 1627：职业选择 `M`(战士→select=0) / `G`(游侠→select=1)，enterbtn → nextFrame
    - **注意：这里只有战士/游侠，没有法师**
  - frame 1628：stop，点击继续
  - frame 1630：play，播 EnterMp3
  - frame 1650：`_parent._parent.gotoAndStop("game")` + `_parent.remove()` → 回到根第 7 帧
  - 另有取名输入：`_global.player.name = inputT.text`（按钮 on(press)）

## 存档索引（Bridge.saveData/getData 的 index）

| index | 内容 |
|---|---|
| 0,1,2 | 3 个存档槽主数据（`gameSave` 用 `_global.saveid`） |
| 3,4,5 | 对应槽的 itembag（`_global.saveid + 3`） |
| 7 | Updatas（`getData(...,7)` / `saveData(...,index:7)`） |

## 结论

**只要 `Net = true` 且把 Bridge 换成完整本地实现，就能 1:1 还原电脑流程：**
标题动画 → 登录 → 3 个存档槽 → 开场动漫 → 职业选择 → 取名 → 进入游戏。
法师本来就只在“新建档”里可选（OP_mc 只有两个按钮），与资源缺失无关。
