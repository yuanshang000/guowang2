import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html?g=game_job.swf&uid=99999&uname=t"
STUB = open("pw_cloud.py",encoding="utf-8").read().split('STUB = """')[1].split('"""')[0]
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(("C",m.text[:400])))
        page.on("pageerror", lambda e: logs.append(("E",str(e)[:400])))
        await page.add_init_script(STUB)
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(14)
        await page.screenshot(path="../captures/cl_probe.png")
        print("calls:", await page.evaluate("() => window.__cloudCalls"))
        for t,l in logs:
            if "GL" in l and "Error" not in l: continue
            print(t, l[:380])
        await b.close()
asyncio.run(main())
