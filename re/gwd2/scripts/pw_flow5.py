import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:200]))
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        await page.mouse.click(660,755)   # 公告: 进入游戏
        await asyncio.sleep(2)
        await page.mouse.click(640,400)   # 跳过标题动画
        await asyncio.sleep(2)
        await page.mouse.click(630,470)   # 开始游戏
        await asyncio.sleep(2)
        await page.mouse.click(240,665)   # 存档槽1
        await asyncio.sleep(2)
        await page.mouse.click(572,424)   # [是]
        await asyncio.sleep(3)
        await page.screenshot(path="captures/f5_00.png")
        await asyncio.sleep(4)
        await page.screenshot(path="captures/f5_01.png")
        # click to skip opening anime -> class select
        await page.mouse.click(640,300)
        await asyncio.sleep(2)
        await page.screenshot(path="captures/f5_02.png")
        await asyncio.sleep(3)
        await page.screenshot(path="captures/f5_03.png")
        print("\n".join([l for l in logs[-15:] if "5054399" not in l and "google" not in l and "GL Driver" not in l]))
        await b.close()
asyncio.run(main())
