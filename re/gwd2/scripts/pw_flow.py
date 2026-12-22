import asyncio, sys
from playwright.async_api import async_playwright
URL = "http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        page = await b.new_page(viewport={"width":1280,"height":800})
        logs=[]
        page.on("console", lambda m: logs.append("CONSOLE %s: %s"%(m.type,m.text[:400])))
        page.on("pageerror", lambda e: logs.append("PAGEERROR: %s"%e))
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(2)
        # 点击战士卡片（旧 boot.js 还在）
        try:
            await page.click(".jobcard[data-job='0']")
        except Exception as e:
            print("click err", e)
        await asyncio.sleep(3)
        await page.mouse.click(640,400)
        for i in range(1,13):
            await asyncio.sleep(5)
            await page.screenshot(path="captures/flow_%02d.png"%i)
        for l in logs[-120:]: print(l)
        await b.close()
asyncio.run(main())
