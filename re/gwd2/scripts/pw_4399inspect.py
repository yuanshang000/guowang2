import asyncio, json
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True)
        ctx=await b.new_context(viewport={"width":800,"height":1200})
        page=await ctx.new_page()
        reqs=[]
        page.on("response", lambda r: reqs.append((r.status, r.url[:140])))
        await page.goto("https://my.4399.com/account/login", wait_until="domcontentloaded", timeout=45000)
        await asyncio.sleep(5)
        print("URL:", page.url)
        print("TITLE:", await page.title())
        print("COOKIES:", json.dumps(await ctx.cookies(), ensure_ascii=False)[:1200])
        print("DOC COOKIE:", (await page.evaluate("() => document.cookie"))[:800])
        html = await page.content()
        print("HTML len", len(html), "has 账号密码登录:", "账号密码登录" in html, "has Pauth:", "Pauth" in html)
        # look for scripts mentioning cookie/pauth
        await page.screenshot(path="../captures/login_inspect.png")
        frames = page.frames
        print("FRAMES:", [f.url[:140] for f in frames])
        for r in reqs[:25]: print(r)
        await b.close()
asyncio.run(main())
