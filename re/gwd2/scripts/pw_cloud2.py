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
        print("pre:", await page.evaluate("() => 0") if False else "n/a")
        await page.goto(BASE + "?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        print("seeded:", await page.evaluate("() => ({list: localStorage.getItem('__cloud_list'), d0: (localStorage.getItem('__cloud_data_0')||'').length, uid: localStorage.getItem('gwd2_4399_uid')})"))
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(12)
        await page.mouse.click(660,755); await asyncio.sleep(2)
        await page.mouse.click(640,400); await asyncio.sleep(2)
        await page.mouse.click(630,470); await asyncio.sleep(3)
        await page.screenshot(path="../captures/cl2_00_slots.png")
        await page.mouse.click(575,424); await asyncio.sleep(5)
        await page.screenshot(path="../captures/cl2_01_after_confirm.png")
        calls0 = await page.evaluate("() => window.__cloudCalls")
        print("CALLS after confirm:", json.dumps(calls0, ensure_ascii=False))
        for i in range(10):
            await page.mouse.click(640,300); await asyncio.sleep(1.2)
        await page.screenshot(path="../captures/cl2_02_ingame.png")
        calls = await page.evaluate("() => window.__cloudCalls")
        print("CALLS:", json.dumps(calls, ensure_ascii=False))
        for l in logs:
            if l.startswith("CLOUD") or "boot" in l:
                print("  ", l)
        await b.close()
asyncio.run(main())
