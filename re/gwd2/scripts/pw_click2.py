import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:300]))
        page.on("pageerror", lambda e: logs.append("PE "+str(e)))
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        bb = await page.evaluate("""() => { const r=document.querySelector('ruffle-player').getBoundingClientRect(); return {x:r.x,y:r.y,w:r.width,h:r.height}; }""")
        print("player bbox", bb)
        # stage -> css: player has 940x600 scaled by min(w/940,h/600)
        sc = min(bb["w"]/940, bb["h"]/600)
        ox = bb["x"] + (bb["w"] - 940*sc)/2
        oy = bb["y"] + (bb["h"] - 600*sc)/2
        def s2c(x,y): return (ox + x*sc, oy + y*sc)
        print("btn css", s2c(484,566))
        cx,cy = s2c(484,566)
        await page.mouse.click(cx, cy)
        await asyncio.sleep(2)
        await page.screenshot(path="captures/ck2_01.png")
        # try touch tap
        cdp = await ctx.new_cdp_session(page)
        await cdp.send("Input.dispatchTouchEvent", {"type":"touchStart","touchPoints":[{"x":cx,"y":cy,"id":0}]})
        await asyncio.sleep(0.08)
        await cdp.send("Input.dispatchTouchEvent", {"type":"touchEnd","touchPoints":[]})
        await asyncio.sleep(2)
        await page.screenshot(path="captures/ck2_02.png")
        print("logs:", [l for l in logs[-10:]])
        await b.close()
asyncio.run(main())
