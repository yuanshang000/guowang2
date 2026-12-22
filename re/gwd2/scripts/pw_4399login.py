import asyncio
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True)
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        page.on("console", lambda m: None)
        try:
            await page.goto("https://my.4399.com/account/login", wait_until="domcontentloaded", timeout=30000)
            await asyncio.sleep(3)
            await page.screenshot(path="captures/login4399_1.png")
            await page.goto("https://ptlogin.4399.com/ptlogin/loginFrame.do?v=1", wait_until="domcontentloaded", timeout=30000)
            await asyncio.sleep(2)
            await page.screenshot(path="captures/login4399_2.png")
            print("title2:", await page.title())
            print("frames:", len(page.frames))
            print("cookie:", (await ctx.cookies())[:3])
        except Exception as e:
            print("ERR", e)
        await b.close()
asyncio.run(main())
