import asyncio
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":777,"height":360}, device_scale_factor=2)
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:200]))
        async def handle(route):
            if route.request.url.split('?')[0].endswith('/game.swf'):
                await route.fulfill(status=200, content_type="application/x-shockwave-flash", body=b"NOT_A_SWF")
            else:
                await route.continue_()
        await page.route("**/*", handle)
        await page.goto("http://127.0.0.1:8777/index.html?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc","测试"); await page.click("#loginBtn")
        await asyncio.sleep(10)
        info = await page.evaluate("""() => { var f=document.getElementById('fatal-panel'); return JSON.stringify({fatal: !!f, text: f ? f.textContent.slice(0,600) : null, players: document.querySelectorAll('ruffle-player').length}); }""")
        import sys; sys.stdout.buffer.write(info.encode('utf-8')+b"\n")
        await page.screenshot(path="captures/v3/panic_retry.png")
        print("LOGS:", [l for l in logs if "渲染器" in l or "panic" in l.lower() or "swf loaded" in l][:12])
        await b.close()
asyncio.run(main())
