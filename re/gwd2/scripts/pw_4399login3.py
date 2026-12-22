import asyncio
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True)
        ctx=await b.new_context(viewport={"width":777,"height":360},
            user_agent="Mozilla/5.0 (Linux; Android 13; V2230A Build/TP1A.220624.014; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/148.0.0.0 Mobile Safari/537.36")
        page=await ctx.new_page()
        await page.goto("https://my.4399.com/account/login", wait_until="domcontentloaded", timeout=30000)
        await asyncio.sleep(3)
        r=await page.evaluate("""(function(){ var els=document.querySelectorAll('a,li,span,div'); for (var i=0;i<els.length;i++){ var t=(els[i].textContent||'').trim(); if(t==='账号密码登录'){ els[i].click(); return 'clicked:'+els[i].tagName+'.'+els[i].className; } } return 'notfound'; })()""")
        print(r)
        await asyncio.sleep(1)
        await page.screenshot(path="captures/login4399_auto.png")
        # dump cookie names
        cookies=await ctx.cookies()
        print("cookies:", [c["name"] for c in cookies])
        await b.close()
asyncio.run(main())
