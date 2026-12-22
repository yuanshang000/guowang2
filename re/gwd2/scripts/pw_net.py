import asyncio, json, sys, time
from playwright.async_api import async_playwright
URL = "http://127.0.0.1:8777/index.html"
SHOT = sys.argv[1] if len(sys.argv) > 1 else "captures/net.png"
WAIT = float(sys.argv[2]) if len(sys.argv) > 2 else 15.0
async def main():
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        page = await b.new_page(viewport={"width":1280,"height":800})
        logs=[]
        page.on("console", lambda m: logs.append("CONSOLE %s: %s"%(m.type,m.text[:300])))
        page.on("pageerror", lambda e: logs.append("PAGEERROR: %s"%e))
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(2)
        await page.mouse.click(640,400)
        await asyncio.sleep(WAIT)
        await page.screenshot(path=SHOT)
        for l in logs[-80:]: print(l)
        await b.close()
asyncio.run(main())
