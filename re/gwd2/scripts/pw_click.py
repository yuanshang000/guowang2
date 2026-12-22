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
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        # move then click at button
        await page.mouse.move(600,755)
        await page.mouse.move(660,755)
        await page.mouse.down(); await asyncio.sleep(0.15); await page.mouse.up()
        await asyncio.sleep(2)
        await page.screenshot(path="captures/ck_01.png")
        # try clicking canvas center
        await page.mouse.click(660,400)
        await asyncio.sleep(2)
        await page.screenshot(path="captures/ck_02.png")
        # check element under point
        el = await page.evaluate("""() => { const e=document.elementFromPoint(660,755); return e ? (e.tagName+"."+e.className) : null; }""")
        print("element at 660,755:", el)
        el2 = await page.evaluate("""() => { const e=document.elementFromPoint(660,400); return e ? (e.tagName+"."+e.className) : null; }""")
        print("element at 660,400:", el2)
        await b.close()
asyncio.run(main())
