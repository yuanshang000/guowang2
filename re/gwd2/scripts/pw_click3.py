import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:400]))
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        # enable info logs by modifying player config? just reload with logLevel opt via query not possible; use evaluate to check
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        n0=len(logs)
        await page.mouse.click(658,754)
        await asyncio.sleep(2)
        await page.screenshot(path="captures/ck3_01.png")
        print("NEW LOGS:")
        for l in logs[n0:]:
            print(" ", l[:200])
        await b.close()
asyncio.run(main())
