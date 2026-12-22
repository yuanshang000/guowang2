import asyncio, json, io, time
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/index.html"
STUB = io.open("pw_cloud.py", encoding="utf-8").read().split('STUB = """')[1].split('"""')[0]
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800}, storage_state="../captures/cl_state.json")
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:200]))
        page.on("pageerror", lambda e: logs.append("PAGEERR "+str(e)[:200]))
        await page.add_init_script(STUB + "try{localStorage.setItem('gwd2_4399_uid','99999');localStorage.setItem('gwd2_4399_uname','云端测试');}catch(e){}")
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE + "?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(12)
        await page.mouse.move(640,400)
        await page.mouse.click(660,755); await asyncio.sleep(2)
        await page.mouse.click(640,400); await asyncio.sleep(2)
        await page.mouse.click(630,470); await asyncio.sleep(3)
        await page.mouse.move(240,665); await asyncio.sleep(0.5)
        await page.mouse.click(240,665); await asyncio.sleep(2)
        await page.mouse.move(575,423); await asyncio.sleep(0.6)
        await page.mouse.down(); await asyncio.sleep(0.15); await page.mouse.up(); await asyncio.sleep(4)
        await page.screenshot(path="../captures/frz_00_ingame.png")
        print("calls:", await page.evaluate("() => window.__cloudCalls"))
        for i in range(60):
            await asyncio.sleep(2)
            try:
                v = await asyncio.wait_for(page.evaluate("1+1"), timeout=3)
                ok = (v == 2)
            except Exception as e:
                ok = False
                print("eval fail at", i*2, type(e).__name__, str(e)[:80]); break
            if i % 5 == 0: print("t=", i*2, "ok", ok, flush=True)
        try:
            await asyncio.wait_for(page.screenshot(path="../captures/frz_01_end.png", timeout=5000), timeout=8)
        except Exception as e:
            print("screenshot fail", type(e).__name__)
        print("tail logs:")
        for l in logs[-10:]:
            if "GL" not in l: print("  ", l[:180])
        await b.close()
asyncio.run(main())
