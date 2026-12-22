import asyncio, sys
from playwright.async_api import async_playwright
ARGS = sys.argv[1:] or ["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"]
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=ARGS)
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:200]))
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto("http://127.0.0.1:8777/index.html", wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "tester")
        await page.click("#loginBtn")
        await asyncio.sleep(14)
        panic = any("panicked" in l for l in logs)
        loaded = any("[boot] swf loaded" in l for l in logs)
        print("ARGS:", ARGS, "loaded:", loaded, "panic:", panic)
        await page.screenshot(path="../captures/cl_probe3.png")
        if not panic:
            for l in logs[-10:]:
                print(" ", l)
        await b.close()
asyncio.run(main())
