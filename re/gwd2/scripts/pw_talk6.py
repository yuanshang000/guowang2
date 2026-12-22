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
        async def hold(k, code, kc, sec):
            await page.evaluate("""([k,code,kc]) => { var p=window.__player; var ev=new KeyboardEvent('keydown',{key:k,code:code,keyCode:kc,which:kc,bubbles:true,cancelable:true}); try{Object.defineProperty(ev,'keyCode',{get:function(){return kc;}});}catch(e){} try{Object.defineProperty(ev,'which',{get:function(){return kc;}});}catch(e){} p.dispatchEvent(ev); }""",[k,code,kc])
            await asyncio.sleep(sec)
            await page.evaluate("""([k,code,kc]) => { var p=window.__player; var ev=new KeyboardEvent('keyup',{key:k,code:code,keyCode:kc,which:kc,bubbles:true,cancelable:true}); try{Object.defineProperty(ev,'keyCode',{get:function(){return kc;}});}catch(e){} try{Object.defineProperty(ev,'which',{get:function(){return kc;}});}catch(e){} p.dispatchEvent(ev); }""",[k,code,kc])
        await hold("b","KeyB",66,0.15); await asyncio.sleep(0.6)
        await hold("b","KeyB",66,0.15); await asyncio.sleep(0.9)
        # close shop if opened? not yet
        # move right then up
        await hold("d","KeyD",68, 2.2); await asyncio.sleep(0.4)
        await hold("w","KeyW",87, 0.7); await asyncio.sleep(0.6)
        await page.screenshot(path="../captures/t4_00.png")
        # move left to 娜娜 (approx x 690)
        await hold("a","KeyA",65, 0.55); await asyncio.sleep(0.4)
        await hold("w","KeyW",87, 0.35); await asyncio.sleep(0.5)
        await page.screenshot(path="../captures/t5_00.png")
        for pt in [(700,510),(690,500),(710,520),(695,530)]:
            await page.mouse.move(pt[0],pt[1]); await asyncio.sleep(0.25)
            await page.mouse.down(); await asyncio.sleep(0.12); await page.mouse.up(); await asyncio.sleep(1.5)
        await page.screenshot(path="../captures/t5_01_talk.png")
        # advance talk then mission list
        for i in range(4):
            await page.mouse.click(640,650); await asyncio.sleep(1.0)
        await page.screenshot(path="../captures/t5_02_mission.png")
        await b.close()
asyncio.run(main())
