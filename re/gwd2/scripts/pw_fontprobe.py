import asyncio, io
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:400]))
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "字体测试")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        await page.mouse.click(660,755); await asyncio.sleep(2)
        await page.mouse.click(640,400); await asyncio.sleep(2)
        await page.mouse.click(630,470); await asyncio.sleep(2)
        await page.mouse.click(240,665); await asyncio.sleep(2)
        await page.mouse.click(572,424); await asyncio.sleep(4)
        for i in range(30):
            await page.mouse.click(640,300); await asyncio.sleep(1.2)
        await page.mouse.click(640,380); await asyncio.sleep(1.5)
        await page.mouse.click(635,725); await asyncio.sleep(3)
        for i in range(12):
            await page.mouse.click(640,300); await asyncio.sleep(1.2)
        await page.screenshot(path="../captures/fp_00_village.png")
        # open mission (press "?"/mission button?) Try keys: mission button is bottom bar 任务? print logs
        print("\n".join([l for l in logs if "font" in l.lower() or "Unknown" in l][-30:]))
        print("--- all warn/error lines:")
        print("\n".join([l for l in logs if "WARN" in l or "ERROR" in l][-20:]))
        await b.close()
asyncio.run(main())
