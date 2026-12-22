import asyncio, io
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:300]))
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
        async def key(k, code, kc):
            await page.evaluate("""([k,code,kc]) => { var p=window.__player; function mk(t){ var ev=new KeyboardEvent(t,{key:k,code:code,keyCode:kc,which:kc,bubbles:true,cancelable:true}); try{Object.defineProperty(ev,'keyCode',{get:function(){return kc;}});}catch(e){} try{Object.defineProperty(ev,'which',{get:function(){return kc;}});}catch(e){} return ev; } p.dispatchEvent(mk('keydown')); setTimeout(function(){p.dispatchEvent(mk('keyup'));},90); }""", [k,code,kc])
        await key("b","KeyB",66); await asyncio.sleep(1)
        await key("b","KeyB",66); await asyncio.sleep(1)   # close bag
        await key("c","KeyC",67); await asyncio.sleep(1.5)
        await page.screenshot(path="../captures/pan_00_perty.png")
        await key("c","KeyC",67); await asyncio.sleep(1)
        await key("x","KeyX",88); await asyncio.sleep(1.5)
        await page.screenshot(path="../captures/pan_01_skill.png")
        await key("x","KeyX",88); await asyncio.sleep(1)
        await key("z","KeyZ",90); await asyncio.sleep(1.5)
        await page.screenshot(path="../captures/pan_02_market.png")
        # scroll down in market to find mission list? mission likely via NPC only
        await key("z","KeyZ",90); await asyncio.sleep(1)
        # player name overlay: press Tab? try clicking on player name area
        await page.screenshot(path="../captures/pan_03_village.png")
        print("done")
        await b.close()
asyncio.run(main())
