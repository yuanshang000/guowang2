import asyncio, json
from playwright.async_api import async_playwright

BASE = "http://127.0.0.1:8777/"
lso = json.load(open("captures/lso_dump.json", encoding="utf-8"))
k, v = list(lso.items())[0]
INIT = "try{ localStorage.setItem('gwd2_account','玩家'); localStorage.setItem('127.0.0.1//gwd2_save_29609_23478', " + json.dumps(v) + "); }catch(e){}"

async def main():
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"])
        ctx = await b.new_context(viewport={"width": 1280, "height": 800})
        page = await ctx.new_page()
        logs = []
        page.on("console", lambda m: logs.append(m.text[:300]))
        page.on("pageerror", lambda e: logs.append("PAGEERR " + str(e)[:300]))
        await page.add_init_script(INIT)
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE + "index.html?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#loginBtn")
        await asyncio.sleep(13)
        async def st(x, y, hold=0.12):
            r = await page.evaluate("() => { var b=document.querySelector('ruffle-player').getBoundingClientRect(); return {x:b.x,y:b.y,w:b.width,h:b.height}; }")
            s = min(r["w"]/940.0, r["h"]/600.0)
            ox = r["x"] + (r["w"]-940*s)/2
            oy = r["y"] + (r["h"]-600*s)/2
            cx, cy = ox+x*s, oy+y*s
            await page.mouse.move(cx, cy); await asyncio.sleep(0.15)
            await page.mouse.down(); await asyncio.sleep(hold); await page.mouse.up()
        async def shot(n):
            await page.screenshot(path="captures/v3/" + n + ".png")
        await st(485, 566); await asyncio.sleep(2.5)
        await st(470, 300); await asyncio.sleep(2.5)
        await st(462, 352); await asyncio.sleep(3)
        await st(196, 495); await asyncio.sleep(1.2)
        await st(459, 318); await asyncio.sleep(10)
        async def key(k, code, kc):
            await page.evaluate("""([k,code,kc]) => { var p=window.__player; function mk(t){ var ev=new KeyboardEvent(t,{key:k,code:code,keyCode:kc,which:kc,bubbles:true,cancelable:true}); try{Object.defineProperty(ev,'keyCode',{get:function(){return kc;}});}catch(e){} try{Object.defineProperty(ev,'which',{get:function(){return kc;}});}catch(e){} return ev; } p.dispatchEvent(mk('keydown')); setTimeout(function(){p.dispatchEvent(mk('keyup'));},100); }""", [k, code, kc])
        await key("b", "KeyB", 66); await asyncio.sleep(1.5)
        await shot("bag_00_open")
        # click first item slot (col0,row0)
        await st(545, 185); await asyncio.sleep(1.5)
        await shot("bag_01_item")
        # close info/menu by clicking outside (empty area)
        await st(800, 300); await asyncio.sleep(0.8)
        await shot("bag_02_after_close")
        # close bag window via X (screen ~1198,190)
        await st(889, 133); await asyncio.sleep(1.0)
        # open 人物属性 (bottom bar 属性)
        await st(697, 581); await asyncio.sleep(1.5)
        await shot("bag_03_perty")
        print("errors:", [l for l in logs if "error" in l.lower() or "panic" in l.lower() or "PAGEERR" in l][-6:])
        await b.close()

asyncio.run(main())
