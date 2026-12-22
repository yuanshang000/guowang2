import asyncio, shutil, os
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
UDD="captures/pw_userdir"
async def first(p):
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
    await page.mouse.click(240,665); await asyncio.sleep(2)
    await page.mouse.click(572,424); await asyncio.sleep(4)
    for i in range(30):
        await page.mouse.click(640,300); await asyncio.sleep(1.1)
    await page.mouse.click(640,380); await asyncio.sleep(1.1)
    await page.mouse.click(635,725); await asyncio.sleep(3)
    for i in range(12):
        await page.mouse.click(640,300); await asyncio.sleep(1.1)
    await asyncio.sleep(2)
    await page.screenshot(path="captures/rd_first.png")
    await b.close()

async def second(p):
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
    await page.screenshot(path="captures/rd_slots.png")
    # select slot 1 (now has save) -> confirm yes
    await page.mouse.click(240,665); await asyncio.sleep(2)
    await page.screenshot(path="captures/rd_confirm.png")
    await page.mouse.click(572,424); await asyncio.sleep(4)
    await page.screenshot(path="captures/rd_load1.png")
    await asyncio.sleep(4)
    await page.screenshot(path="captures/rd_load2.png")
    await b.close()

async def main():
    async with async_playwright() as p:
        await first(p)
        await second(p)
asyncio.run(main())
