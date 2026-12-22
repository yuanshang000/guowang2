import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        info = await page.evaluate("""() => {
           const pl=document.querySelector('ruffle-player');
           const sr=pl.shadowRoot;
           const modals=[...sr.querySelectorAll('.modal')].map(m=>({id:m.id, cls:m.className, hidden:m.classList.contains('hidden'), display:getComputedStyle(m).display}));
           return modals;
        }""")
        print(info)
        await b.close()
asyncio.run(main())
