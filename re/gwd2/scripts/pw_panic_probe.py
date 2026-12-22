import asyncio
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":777,"height":360}, device_scale_factor=2)
        page=await ctx.new_page()
        await page.add_init_script("try{ Object.defineProperty(window,'WebAssembly',{get:function(){return undefined;},set:function(){}}); }catch(e){}")
        await page.goto("http://127.0.0.1:8777/index.html?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.fill("#acc","测试"); await page.click("#loginBtn")
        await asyncio.sleep(6)
        info = await page.evaluate("""() => {
          var p=document.querySelector("ruffle-player") || window.__player;
          var out={keys: p? Object.getOwnPropertyNames(p).slice(0,60):null};
          try{ out.panicked = p ? p.panicked : null; out.hasPanicked = p ? ('panicked' in p) : null; }catch(e){ out.pe=String(e); }
          try{
            var sr=p&&p.shadowRoot; if(sr){
              var ids=[...sr.querySelectorAll('[id]')].map(e=>e.id+'.'+e.className).slice(0,40);
              out.ids=ids;
              var els=[...sr.querySelectorAll('*')].filter(e=>e.id && (e.id.includes('panic')||e.id.includes('error')||e.id.includes('message')));
              out.panicEls=els.map(e=>e.outerHTML.slice(0,300));
            }
          }catch(e){ out.srE=String(e); }
          return JSON.stringify(out);
        }""")
        import sys; sys.stdout.buffer.write(info.encode('utf-8')+b"\n")
        await b.close()
asyncio.run(main())
