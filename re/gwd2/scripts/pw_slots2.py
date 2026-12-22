import asyncio, json
from playwright.async_api import async_playwright

BASE = "http://127.0.0.1:8777/"

cloud = json.load(open("captures/cloud_decoded.json", encoding="utf-8"))
LIST = json.loads(cloud["list"]) if isinstance(cloud["list"], str) else cloud["list"]
DATA = {k: cloud[k] for k in ["0", "1", "2", "3", "4", "5", "7"] if k in cloud}

STUB = (
    "window.__cloudCalls = [];\n"
    "var __list = " + json.dumps(LIST) + ";\n"
    "var __data = " + json.dumps(DATA) + ";\n"
    """
window.Android4399 = {
  cloudList: function(uid){ window.__cloudCalls.push(["list"]); return JSON.stringify(__list); },
  cloudGet: function(uid, index){ window.__cloudCalls.push(["get", String(index)]); return __data[String(index)] || ""; },
  cloudSave: function(uid, index, title, data){ window.__cloudCalls.push(["save", String(index), String(title), String(data).length]); __data[String(index)] = String(data); return "1"; },
  openLogin: function(){}, logout: function(){}, getUid: function(){ return "99999"; }, getUname: function(){ return "云端测试"; }, onLoginCookie: function(){}
};
try{ localStorage.setItem('gwd2_4399_uid','99999'); localStorage.setItem('gwd2_4399_uname','云端测试'); }catch(e){}
"""
)

async def main(page_name="index.html", tag="canvas", outdir="captures/v3"):
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"])
        ctx = await b.new_context(viewport={"width": 1280, "height": 800})
        page = await ctx.new_page()
        logs = []
        page.on("console", lambda m: logs.append(m.text[:300]))
        await page.add_init_script(STUB)
        await page.goto(BASE + page_name + "?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(12)
        await page.mouse.click(660, 755); await asyncio.sleep(2)   # 进入游戏
        await page.mouse.click(640, 400); await asyncio.sleep(2)   # 跳过标题
        await page.mouse.click(630, 470); await asyncio.sleep(2.5) # 开始游戏
        await page.screenshot(path=outdir + "/" + tag + "_slots.png")
        # hover slot 1
        await page.mouse.move(255, 665); await asyncio.sleep(0.6)
        await page.screenshot(path=outdir + "/" + tag + "_slots_hover1.png")
        await page.mouse.move(640, 665); await asyncio.sleep(0.6)
        await page.screenshot(path=outdir + "/" + tag + "_slots_hover2.png")
        await page.mouse.move(1030, 665); await asyncio.sleep(0.6)
        await page.screenshot(path=outdir + "/" + tag + "_slots_hover3.png")
        # click slot 1
        await page.mouse.click(255, 665); await asyncio.sleep(1.2)
        await page.screenshot(path=outdir + "/" + tag + "_slot_confirm.png")
        print("calls:", json.dumps(await page.evaluate("() => window.__cloudCalls"))[:500])
        errs = [l for l in logs if "error" in l.lower() or "panic" in l.lower()]
        print("logs err:", errs[:5])
        await b.close()

if __name__ == "__main__":
    import os, sys
    os.makedirs("captures/v3", exist_ok=True)
    name = sys.argv[1] if len(sys.argv) > 1 else "index.html"
    tag = sys.argv[2] if len(sys.argv) > 2 else "canvas"
    asyncio.run(main(name, tag))
