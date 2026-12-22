import asyncio, json, os, sys
from playwright.async_api import async_playwright

BASE = "http://127.0.0.1:8777/"
OUT = "captures/v3"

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

# stage coords (940x600) for clicks
PTS = {
    "ann": (485, 566),     # 进入游戏
    "skip": (470, 300),    # 跳过标题动画
    "start": (462, 352),   # 开始游戏
    "slot1": (175, 499),
    "slot2": (470, 500),
    "slot3": (765, 500),
    "yes": (430, 330),     # 确认框 [是]
}

async def main(page_name, tag, dpr=2, vw=777, vh=360):
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"])
        ctx = await b.new_context(viewport={"width": vw, "height": vh}, device_scale_factor=dpr)
        page = await ctx.new_page()
        logs = []
        page.on("console", lambda m: logs.append(m.text[:300]))
        await page.add_init_script(STUB)
        async def shot(name):
            await page.screenshot(path=OUT + "/" + tag + "_" + name + ".png")
        async def stage_click(pt):
            r = await page.evaluate("""() => { var b=document.querySelector('ruffle-player').getBoundingClientRect(); return {x:b.x,y:b.y,w:b.width,h:b.height}; }""")
            s = min(r["w"] / 940.0, r["h"] / 600.0)
            ox = r["x"] + (r["w"] - 940 * s) / 2
            oy = r["y"] + (r["h"] - 600 * s) / 2
            await page.mouse.move(ox + pt[0] * s, oy + pt[1] * s)
            await asyncio.sleep(0.15)
            await page.mouse.down()
            await asyncio.sleep(0.1)
            await page.mouse.up()
        await page.goto(BASE + page_name + "?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(13)
        await stage_click(PTS["ann"]); await asyncio.sleep(2)
        await stage_click(PTS["skip"]); await asyncio.sleep(2)
        await stage_click(PTS["start"]); await asyncio.sleep(3)
        await shot("slots")
        await page.mouse.move(10, 10)
        await asyncio.sleep(0.4)
        await shot("slots_rest")
        # hover slot1
        r = await page.evaluate("""() => { var b=document.querySelector('ruffle-player').getBoundingClientRect(); return {x:b.x,y:b.y,w:b.width,h:b.height}; }""")
        s = min(r["w"] / 940.0, r["h"] / 600.0)
        ox = r["x"] + (r["w"] - 940 * s) / 2
        oy = r["y"] + (r["h"] - 600 * s) / 2
        await page.mouse.move(ox + PTS["slot1"][0] * s, oy + PTS["slot1"][1] * s)
        await asyncio.sleep(0.8)
        await shot("slots_hover1")
        await page.mouse.move(ox + PTS["slot2"][0] * s, oy + PTS["slot2"][1] * s)
        await asyncio.sleep(0.8)
        await shot("slots_hover2")
        await stage_click(PTS["slot2"]); await asyncio.sleep(1.2)
        await shot("slot_confirm")
        print("calls:", json.dumps(await page.evaluate("() => window.__cloudCalls"))[:600])
        await b.close()

if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    name = sys.argv[1] if len(sys.argv) > 1 else "index.html"
    tag = sys.argv[2] if len(sys.argv) > 2 else "phone_canvas"
    asyncio.run(main(name, tag))
