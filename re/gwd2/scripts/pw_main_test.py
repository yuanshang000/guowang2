import asyncio
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        page=await b.new_page(viewport={"width":960,"height":620})
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:260]))
        page.on("pageerror", lambda e: logs.append("PAGEERR "+str(e)[:260]))
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto("http://127.0.0.1:8777/test_main.html", wait_until="load")
        await asyncio.sleep(8)
        await page.screenshot(path="captures/v3/main_test.png")
        print("LOGS:", [l for l in logs if "panic" in l.lower() or "error" in l.lower() or "err" in l.lower()][:12])
        print("LOGS2:", logs[-12:])
        await b.close()
asyncio.run(main())
