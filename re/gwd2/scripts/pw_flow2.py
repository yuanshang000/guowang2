import asyncio, sys
from playwright.async_api import async_playwright
URL = "http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        page = await b.new_page(viewport={"width":1280,"height":800})
        logs=[]
        page.on("console", lambda m: logs.append("C %s: %s"%(m.type,m.text[:200])))
        page.on("pageerror", lambda e: logs.append("PE: %s"%e))
        # block external ad/stat requests
        await page.route("**/*", lambda route: route.abort() if ("5054399.com" in route.request.url or "googlesyndication" in route.request.url or "4399" in route.request.url) else route.continue_())
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(2)
        await page.mouse.click(640,400)     # unlock
        await asyncio.sleep(18)
        await page.screenshot(path="captures/f2_00.png")
        # click 进入游戏
        await page.mouse.click(660,750)
        await asyncio.sleep(6)
        await page.screenshot(path="captures/f2_01.png")
        # click center to skip title animation
        await page.mouse.click(640,400)
        await asyncio.sleep(3)
        await page.screenshot(path="captures/f2_02.png")
        await asyncio.sleep(6)
        await page.screenshot(path="captures/f2_03.png")
        # click center again
        await page.mouse.click(640,400)
        await asyncio.sleep(4)
        await page.screenshot(path="captures/f2_04.png")
        print("\n".join([l for l in logs[-60:] if "stack" not in l and "Stack" not in l]))
        await b.close()
asyncio.run(main())
