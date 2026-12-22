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
        for i in range(30):
            await page.mouse.click(640,300)
            await asyncio.sleep(1.2)
        # ranger
        await page.mouse.click(640,380)
        await asyncio.sleep(1.2)
        await page.mouse.click(635,725)
        await asyncio.sleep(3)
        for i in range(12):
            await page.mouse.click(640,300)
            await asyncio.sleep(1.2)
        await page.screenshot(path="captures/sv_00_game.png")
        # check localStorage keys
        keys = await page.evaluate("() => Object.keys(localStorage).filter(k=>k.indexOf('gwd2')>-1 || k.indexOf('Shared')>-1)")
        print("LS KEYS:", keys[:30])
        vals = await page.evaluate("""() => { const o={}; for (const k of Object.keys(localStorage)) { if (k.indexOf('gwd2')>-1 || k.indexOf('Shared')>-1) o[k]=(localStorage.getItem(k)||'').length; } return o; }""")
        print("LS SIZES:", vals)
        await b.close()
asyncio.run(main())
