import asyncio
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True)
        ctx=await b.new_context(viewport={"width":777,"height":360},
            user_agent="Mozilla/5.0 (Linux; Android 13; V2230A Build/TP1A.220624.014; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/148.0.0.0 Mobile Safari/537.36")
        page=await ctx.new_page()
        try:
            await page.goto("https://my.4399.com/account/login", wait_until="domcontentloaded", timeout=30000)
            await asyncio.sleep(3)
            await page.screenshot(path="captures/login4399_mobile.png")
            print("title:", await page.title())
            # try click 账号密码登录 tab
            for sel in ["text=账号密码登录","text=賬號密碼登錄"]:
                try:
                    await page.click(sel, timeout=2000)
                    print("clicked", sel); break
                except Exception as e: pass
            await asyncio.sleep(1)
            await page.screenshot(path="captures/login4399_mobile2.png")
        except Exception as e:
            print("ERR", e)
        await b.close()
asyncio.run(main())
