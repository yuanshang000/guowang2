import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        await page.mouse.click(660,755)
        await asyncio.sleep(2)
        await page.mouse.click(640,400)
        await asyncio.sleep(2)
        await page.mouse.click(630,470)
        await asyncio.sleep(2)
        await page.mouse.click(240,665)
        await asyncio.sleep(2)
        await page.mouse.click(572,424)
        await asyncio.sleep(4)
        await page.mouse.click(640,300)
        await asyncio.sleep(2)
        for i in range(1,26):
            await page.mouse.click(640,300)
            await asyncio.sleep(1.6)
            await page.screenshot(path="captures/f7_%02d.png"%i)
        await b.close()
asyncio.run(main())
