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
        await page.goto(BASE + "?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(12)
        await page.mouse.click(660,755); await asyncio.sleep(1.0); await page.screenshot(path="../captures/dbg_a1.png")
        await asyncio.sleep(1.5)
        await page.mouse.click(640,400); await asyncio.sleep(1.0); await page.screenshot(path="../captures/dbg_a2.png")
        await asyncio.sleep(1.5)
        await page.mouse.click(630,470); await asyncio.sleep(1.0); await page.screenshot(path="../captures/dbg_a3.png")
        await asyncio.sleep(2.0); await page.screenshot(path="../captures/dbg_a4.png")
        print("calls:", json.dumps(await page.evaluate("() => window.__cloudCalls")))
        await b.close()
asyncio.run(main())
