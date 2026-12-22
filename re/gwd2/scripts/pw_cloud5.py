import asyncio, json, io
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/index.html"
STUB = io.open("pw_cloud.py", encoding="utf-8").read().split('STUB = """')[1].split('"""')[0]
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800}, storage_state="../captures/cl_state.json")
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:300]))
        await page.add_init_script(STUB)
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE + "?g=game.swf&uid=99999&uname=%E4%BA%91%E7%AB%AF%E6%B5%8B%E8%AF%95", wait_until="load")
        await asyncio.sleep(15)
        await page.screenshot(path="../captures/cl5_00_title.png")
        print("login hidden:", await page.evaluate("() => document.getElementById('login').classList.contains('hide')"))
        await page.mouse.move(640,400)
        await page.mouse.click(100,100); await asyncio.sleep(1)
        await page.mouse.click(660,755); await asyncio.sleep(2)
        await page.screenshot(path="../captures/cl5_00b_after_click.png")
        await page.mouse.click(640,400); await asyncio.sleep(2)
        await page.mouse.click(630,470); await asyncio.sleep(3)
        await page.mouse.move(240,665); await asyncio.sleep(0.5)
        await page.mouse.click(240,665); await asyncio.sleep(2)
        await page.mouse.move(575,423); await asyncio.sleep(0.6)
        await page.mouse.down(); await asyncio.sleep(0.15); await page.mouse.up(); await asyncio.sleep(3)
        await page.screenshot(path="../captures/cl5_01_after_load.png")
        print("calls:", json.dumps(await page.evaluate("() => window.__cloudCalls")))
        print("panic:", any("panicked" in l for l in logs))
        await b.close()
asyncio.run(main())
