import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        page=await b.new_page(viewport={"width":1280,"height":800})
        logs=[]
        page.on("console", lambda m: logs.append(m.text))
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(2)
        await page.mouse.click(640,400)
        await asyncio.sleep(18)
        await page.screenshot(path="captures/font_test.png")
        unknown=[l for l in logs if "Unknown device font" in l]
        print("unknown count:",len(unknown))
        for u in unknown[:10]: print(u[:200])
        await b.close()
asyncio.run(main())
