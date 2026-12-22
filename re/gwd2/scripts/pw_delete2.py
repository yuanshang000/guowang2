import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
UDD="captures/pw_userdir"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch_persistent_context(UDD, headless=True, viewport={"width":1280,"height":800},
            args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        page=b.pages[0]
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        await page.mouse.click(660,755); await asyncio.sleep(2)
        await page.mouse.click(640,400); await asyncio.sleep(2)
        await page.mouse.click(630,470); await asyncio.sleep(2)
        await page.mouse.click(322,700); await asyncio.sleep(1.5)
        await page.mouse.click(572,434); await asyncio.sleep(1.5)
        await page.screenshot(path="captures/dl_02_after.png")
        keys = await page.evaluate("() => Object.keys(localStorage).filter(k=>k.indexOf('save')>-1)")
        print("save keys:", keys)
        await b.close()
asyncio.run(main())
