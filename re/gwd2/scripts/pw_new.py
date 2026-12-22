import asyncio, sys
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
STEP = sys.argv[1] if len(sys.argv)>1 else "1"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append("C %s: %s"%(m.type,m.text[:200])))
        page.on("pageerror", lambda e: logs.append("PE: %s"%e))
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url or "4399.com" in r.request.url) else r.continue_())
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(3)
        # unlock + click to skip announcement -> etc
        for i in range(1,10):
            await page.mouse.click(640,400)
            await asyncio.sleep(4)
            await page.screenshot(path="captures/nw_%s_%02d.png"%(STEP,i))
        errs=[l for l in logs if "PAGEERROR" in l or "error" in l.lower()]
        print("\n".join(errs[-30:]))
        await b.close()
asyncio.run(main())
