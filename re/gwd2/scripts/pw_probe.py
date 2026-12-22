import asyncio, json, sys
from playwright.async_api import async_playwright
URL = "http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--autoplay-policy=no-user-gesture-required"])
        page = await b.new_page(viewport={"width": 960, "height": 620})
        logs = []
        page.on("console", lambda m: logs.append("%s: %s" % (m.type, m.text)))
        page.on("pageerror", lambda e: logs.append("PAGEERROR: %s" % e))
        await page.goto(URL, wait_until="load")
        for i, t in enumerate([4, 8, 15, 25, 40, 60]):
            await asyncio.sleep(t - (0 if i == 0 else [4,8,15,25,40,60][i-1]))
            await page.screenshot(path="captures/probe_%02d.png" % t)
            # sample canvas pixel stats
            stats = await page.evaluate("""() => {
              const pl=document.querySelector('ruffle-player');
              const c=pl && pl.shadowRoot && pl.shadowRoot.querySelector('canvas');
              if(!c) return null;
              try{
                const g=c.getContext('2d');
                const d=g.getImageData(0,0,c.width,c.height).data;
                let nz=0, sum=0;
                for(let i=0;i<d.length;i+=4*97){ if(d[i]||d[i+1]||d[i+2]) nz++; sum+=d[i]+d[i+1]+d[i+2]; }
                return {w:c.width,h:c.height,nz:nz,avg:Math.round(sum/(d.length/ (4*97)*3))};
              }catch(e){return {err:String(e)};}
            }""")
            print(t, json.dumps(stats))
        for l in logs[-60:]:
            print(l)
        await b.close()
asyncio.run(main())
