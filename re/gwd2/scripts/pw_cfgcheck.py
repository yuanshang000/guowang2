import asyncio, json
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto("http://127.0.0.1:8777/test_trace.html?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc","测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        r = await page.evaluate("""() => { var p = window.__player; if (!p) return 'no player'; return JSON.stringify({ loaded: p.loadedConfig ? p.loadedConfig.defaultFonts : null, cfg: p.config ? p.config.defaultFonts : null, log: p.loadedConfig ? p.loadedConfig.logLevel : null }); }""")
        print(r)
        await b.close()
asyncio.run(main())
