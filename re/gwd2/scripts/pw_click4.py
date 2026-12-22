import asyncio
from playwright.async_api import async_playwright
URL="http://127.0.0.1:8777/index.html"
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":1280,"height":800})
        page=await ctx.new_page()
        await page.goto(URL, wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc", "测试号")
        await page.click("#loginBtn")
        await asyncio.sleep(12)
        info = await page.evaluate("""() => {
           const pl=document.querySelector('ruffle-player');
           const sr=pl.shadowRoot;
           const c=sr.getElementById('container');
           const cv=sr.querySelector('canvas');
           const r=c?c.getBoundingClientRect():null;
           const rc=cv?cv.getBoundingClientRect():null;
           let inside=null;
           if(c){ const el=sr.elementFromPoint(658,754); inside = el ? (el.tagName+'.'+el.className) : null; }
           return {container: r?{x:r.x,y:r.y,w:r.width,h:r.height}:null, canvas: rc?{x:rc.x,y:rc.y,w:rc.width,h:rc.height}:null, inside, pe: c?getComputedStyle(c).pointerEvents:null};
        }""")
        print(info)
        # inject pointerdown listener to test
        await page.evaluate("""() => { window.__pd=[]; const pl=document.querySelector('ruffle-player'); pl.shadowRoot.getElementById('container').addEventListener('pointerdown', e=>window.__pd.push('shadow-pointerdown '+e.clientX+','+e.clientY)); document.addEventListener('pointerdown', e=>window.__pd.push('doc-pointerdown')); }""")
        await page.mouse.click(658,754)
        await asyncio.sleep(1)
        print(await page.evaluate("window.__pd"))
        await b.close()
asyncio.run(main())
