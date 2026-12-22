import asyncio, json
from playwright.async_api import async_playwright

BASE = "http://127.0.0.1:8777/index.html"
URL = BASE + "?g=game.swf&uid=99999&uname=%E4%BA%91%E7%AB%AF%E6%B5%8B%E8%AF%95"

STUB = """
window.__cloudCalls = [];
window.Android4399 = {
  cloudList: function(uid){ window.__cloudCalls.push(["list", String(uid)]); console.log("CLOUD list uid=" + uid + " -> " + (localStorage.getItem("__cloud_list") || "0")); return localStorage.getItem("__cloud_list") || "0"; },
  cloudGet: function(uid, index){ var v = localStorage.getItem("__cloud_data_" + index) || ""; window.__cloudCalls.push(["get", String(uid), String(index), v.length]); console.log("CLOUD get uid=" + uid + " idx=" + index + " len=" + v.length); return v; },
  cloudSave: function(uid, index, title, data){ window.__cloudCalls.push(["save", String(uid), String(index), String(title), String(data).length]); console.log("CLOUD save uid=" + uid + " idx=" + index + " title=" + title + " len=" + String(data).length); localStorage.setItem("__cloud_data_" + index, String(data)); var list = []; try { list = JSON.parse(localStorage.getItem("__cloud_list") || "[]") || []; } catch(e) {} if (typeof list.push !== "function") list = []; var entry = {index: Number(index), title: String(title), datetime: "2026-12-22 00:30:00", status: "0"}; var replaced = false; for (var i = 0; i < list.length; i++) { if (Number(list[i].index) === Number(index)) { list[i] = entry; replaced = true; } } if (!replaced) list.push(entry); localStorage.setItem("__cloud_list", JSON.stringify(list)); console.log("CLOUD saved list=" + JSON.stringify(list)); return "1"; },
  openLogin: function(){ console.log("CLOUD openLogin"); },
  logout: function(){ console.log("CLOUD logout"); },
  getUid: function(){ return "99999"; },
  getUname: function(){ return "云端测试"; },
  onLoginCookie: function(p){}
};
"""

async def main():
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx = await b.new_context(viewport={"width":1280,"height":800})
        page = await ctx.new_page()
        logs = []
        page.on("console", lambda m: logs.append(m.text[:300]))
        await page.add_init_script(STUB + "try{localStorage.setItem('gwd2_4399_uid','99999');localStorage.setItem('gwd2_4399_uname','云端测试');}catch(e){}")
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE.replace("?g=game.swf","") + "?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.screenshot(path="../captures/cl_00_login.png")
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(12)
        await page.screenshot(path="../captures/cl_00_ann.png")
        await page.mouse.click(660,755)   # 公告 进入游戏
        await asyncio.sleep(2)
        await page.mouse.click(640,400)   # 跳过标题动画
        await asyncio.sleep(2)
        await page.mouse.click(630,470)   # 开始游戏
        await asyncio.sleep(2)
        await page.screenshot(path="../captures/cl_01_slots.png")
        await page.mouse.click(240,665)   # 槽1 空 → 新游戏
        await asyncio.sleep(2)
        await page.mouse.click(572,424)   # 确认
        await asyncio.sleep(4)
        for i in range(30):
            await page.mouse.click(640,300)
            await asyncio.sleep(1.2)
        await page.screenshot(path="../captures/cl_02_class.png")
        await page.mouse.click(640,380)   # 游侠
        await asyncio.sleep(1.5)
        await page.mouse.click(635,725)   # 确认
        await asyncio.sleep(3)
        for i in range(6):
            await page.mouse.click(640,300)
            await asyncio.sleep(1.2)
        await page.screenshot(path="../captures/cl_03_game.png")
        calls = await page.evaluate("() => window.__cloudCalls")
        print("CALLS:", json.dumps(calls, ensure_ascii=False))
        ls = await page.evaluate("() => ({list: localStorage.getItem('__cloud_list'), d0: (localStorage.getItem('__cloud_data_0')||'').length})")
        print("STUB LS:", ls)
        print("CLOUD LOGS:")
        for l in logs:
            if l.startswith("CLOUD") or "boot" in l:
                print("  ", l)
        await ctx.storage_state(path="../captures/cl_state.json")
        await b.close()

asyncio.run(main())
