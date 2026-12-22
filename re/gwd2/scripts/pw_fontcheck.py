import asyncio
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":777,"height":360}, device_scale_factor=2)
        page=await ctx.new_page()
        logs=[]; page.on("console", lambda m: logs.append(m.text[:200]))
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto("http://127.0.0.1:8777/index.html?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc","玩家")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        info = await page.evaluate("""(function(){
          function m(fam, txt, size){ var c=document.createElement('canvas'); var x=c.getContext('2d'); x.font=(size||12)+'px "'+fam+'"'; var r=x.measureText(txt); return {w:+(r.width).toFixed(2), fAsc:r.fontBoundingBoxAscent, fDesc:r.fontBoundingBoxDescent}; }
          var txt='4399小勇士 职业：游侠';
          return JSON.stringify({fonts: Array.from(document.fonts).map(f=>f.family+':'+f.status), simhei:m('SimHei',txt,12), simsun:m('SimSun',txt,12), sans:m('sans-serif',txt,12)});
        })()""")
        print(info)
        await b.close()
asyncio.run(main())
