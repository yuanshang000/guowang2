import asyncio, json, io, time
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/index.html"
STUB = io.open("pw_cloud.py", encoding="utf-8").read().split('STUB = """')[1].split('"""')[0]
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800}, storage_state="../captures/cl_state.json")
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:200]))
        await page.add_init_script(STUB + "try{localStorage.setItem('gwd2_4399_uid','99999');localStorage.setItem('gwd2_4399_uname','云端测试');}catch(e){}")
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE + "?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(12)
        await page.mouse.move(640,400)
        await page.mouse.click(660,755); await asyncio.sleep(2)
        await page.mouse.click(640,400); await asyncio.sleep(2)
        await page.mouse.click(630,470); await asyncio.sleep(3)
        await page.mouse.move(240,665); await asyncio.sleep(0.5)
        await page.mouse.click(240,665); await asyncio.sleep(2)
        await page.mouse.move(575,423); await asyncio.sleep(0.6)
        await page.mouse.down(); await asyncio.sleep(0.15); await page.mouse.up(); await asyncio.sleep(4)
        # open settings with P key
        await page.evaluate("""() => { var p=window.__player; function mk(t){ var ev=new KeyboardEvent(t,{key:'p',code:'KeyP',keyCode:80,which:80,bubbles:true,cancelable:true}); try{Object.defineProperty(ev,'keyCode',{get:function(){return 80;}});}catch(e){} try{Object.defineProperty(ev,'which',{get:function(){return 80;}});}catch(e){} return ev; } p.dispatchEvent(mk('keydown')); setTimeout(function(){p.dispatchEvent(mk('keyup'));},90); }""")
        await asyncio.sleep(2)
        await page.screenshot(path="../captures/st_00_setting.png")
        await page.mouse.move(1064,716); await asyncio.sleep(0.3)
        await page.mouse.down(); await asyncio.sleep(0.15); await page.mouse.up()
        await asyncio.sleep(3)
        calls = await page.evaluate("() => window.__cloudCalls")
        print("CALLS:", json.dumps(calls, ensure_ascii=False))
        print("CC count:", len(calls))
        await page.screenshot(path="../captures/st_01_after_save.png")
        await asyncio.sleep(1)
        print("errcount:", sum(1 for l in logs if 'Error' in l and '5054399' not in l and 'googlesyn' not in l and 'imga5' not in l))
        for l in logs[-5:]: print("  ", l[:160])
        await b.close()
asyncio.run(main())
