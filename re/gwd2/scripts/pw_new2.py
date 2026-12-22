import asyncio, sys
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append("C %s: %s"%(m.type,m.text[:180])))
        page.on("pageerror", lambda e: logs.append("PE: %s"%e))
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(14)
        await page.screenshot(path="captures/n2_00.png")
        # click 进入游戏 button
        await page.mouse.click(660,755)
        await asyncio.sleep(3)
        await page.screenshot(path="captures/n2_01.png")
        await asyncio.sleep(4)
        await page.screenshot(path="captures/n2_02.png")
        # click to skip title animation
        await page.mouse.click(640,400)
        await asyncio.sleep(3)
        await page.screenshot(path="captures/n2_03.png")
        await asyncio.sleep(4)
        await page.screenshot(path="captures/n2_04.png")
        # click login/menu area? just click center again
        await page.mouse.click(640,400)
        await asyncio.sleep(3)
        await page.screenshot(path="captures/n2_05.png")
        await asyncio.sleep(4)
        await page.screenshot(path="captures/n2_06.png")
        print("\n".join([l for l in logs[-40:] if "googlesyndication" not in l and "5054399" not in l]))
        await b.close()
asyncio.run(main())
