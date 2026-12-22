import asyncio, json, io
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/index.html"
STUB = io.open("pw_cloud.py", encoding="utf-8").read().split('STUB = """')[1].split('"""')[0]
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800}, storage_state="../captures/cl_state.json")
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:300]))
        await page.add_init_script(STUB)
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE + "?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(12)
        await page.mouse.move(640,400)
        await page.mouse.click(660,755); await asyncio.sleep(2)
        await page.mouse.click(640,400); await asyncio.sleep(2)
        await page.mouse.click(630,470); await asyncio.sleep(3)
        await page.mouse.move(300,300); await asyncio.sleep(0.5)
        await page.screenshot(path="../captures/cl3_00.png")
        print("before:", await page.evaluate("() => window.__cloudCalls"))
        pts = [(575,424),(560,424),(590,424),(575,410),(575,440),(573,425),(700,424),(640,424)]
        for i,(x,y) in enumerate(pts):
            await page.mouse.move(x-2,y); await asyncio.sleep(0.15)
            await page.mouse.move(x,y); await asyncio.sleep(0.2)
            await page.mouse.click(x,y); await asyncio.sleep(1.5)
            calls = await page.evaluate("() => window.__cloudCalls")
            print(i,(x,y), json.dumps(calls))
            await page.screenshot(path="../captures/cl3_%02d.png"%(i+1))
            if any(c[0]=="get" for c in calls): break
        async def dummy(): pass
        for l in logs:
            if l.startswith("CLOUD"): print("  ", l)
        await b.close()
asyncio.run(main())
