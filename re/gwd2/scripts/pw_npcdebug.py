import asyncio, io, json
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/test_warn.html"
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
        await page.mouse.click(640,300); await asyncio.sleep(1)
        # probe movieclips through ruffle avm1? try window.__player.instance? use _root via JS API if available
        r = await page.evaluate("""() => {
          const p = window.__player;
          if (!p) return 'no player';
          const out = {keys: Object.keys(p)};
          try { out.inst = Object.keys(p.instance || {}); } catch(e) { out.instErr = String(e); }
          try {
            const i = p.instance;
            out.hasAvm = typeof i.avm1_root;
          } catch(e) {}
          return out;
        }""")
        print(json.dumps(r, ensure_ascii=False)[:2000])
        print("warn lines:", [l[:160] for l in logs if "WARN" in l][-10:])
        await b.close()
asyncio.run(main())
