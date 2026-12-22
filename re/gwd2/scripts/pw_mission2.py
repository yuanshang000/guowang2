import asyncio
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/test_canvas.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "玩家")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        await page.mouse.click(660,755); await asyncio.sleep(2)
        await page.mouse.click(640,400); await asyncio.sleep(2)
        await page.mouse.click(630,470); await asyncio.sleep(2)
        await page.mouse.click(240,665); await asyncio.sleep(2)
        await page.mouse.click(572,424); await asyncio.sleep(4)
        for i in range(30):
            await page.mouse.click(640,300); await asyncio.sleep(1.2)
        await page.mouse.click(640,380); await asyncio.sleep(1.5)
        await page.mouse.click(635,725); await asyncio.sleep(3)
        for i in range(14):
            await page.mouse.click(640,300); await asyncio.sleep(1.2)
        await page.mouse.click(640,300); await asyncio.sleep(1)
        async def key(k, code, kc):
            await page.evaluate("""([k,code,kc]) => { var p=window.__player; function mk(t){ var ev=new KeyboardEvent(t,{key:k,code:code,keyCode:kc,which:kc,bubbles:true,cancelable:true}); try{Object.defineProperty(ev,'keyCode',{get:function(){return kc;}});}catch(e){} try{Object.defineProperty(ev,'which',{get:function(){return kc;}});}catch(e){} return ev; } p.dispatchEvent(mk('keydown')); setTimeout(function(){p.dispatchEvent(mk('keyup'));},90); }""", [k,code,kc])
        await key("b","KeyB",66); await asyncio.sleep(1)
        await key("b","KeyB",66); await asyncio.sleep(1.2)
        await page.screenshot(path="../captures/mis_pre.png")
        # click NPC 小厨师 around (660,430)
        await page.mouse.move(660,430); await asyncio.sleep(0.4)
        await page.mouse.down(); await asyncio.sleep(0.12); await page.mouse.up()
        await asyncio.sleep(2.5)
        await page.screenshot(path="../captures/mis_00_talk.png")
        # click through dialogue
        for i in range(6):
            await page.mouse.click(640,600); await asyncio.sleep(1.2)
        await page.screenshot(path="../captures/mis_01_after.png")
        # try to open mission list: click task list header top-left
        await page.mouse.click(120,148); await asyncio.sleep(1.5)
        await page.screenshot(path="../captures/mis_02_list.png")
        await b.close()
asyncio.run(main())
