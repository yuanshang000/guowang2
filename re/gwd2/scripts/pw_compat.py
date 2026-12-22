import asyncio, sys, json
from playwright.async_api import async_playwright
MODE = sys.argv[1] if len(sys.argv) > 1 else "normal"
async def main():
    args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"]
    if MODE == "nowebgl":
        args += ["--disable-webgl","--disable-webgl2","--disable-3d-apis"]
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=args)
        ctx=await b.new_context(viewport={"width":777,"height":360}, device_scale_factor=2)
        page=await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:260]))
        page.on("pageerror", lambda e: logs.append("PAGEERR "+str(e)[:260]))
        if MODE == "nowasm":
            await page.add_init_script("try{ Object.defineProperty(window,'WebAssembly',{get:function(){return undefined;},set:function(){}}); }catch(e){}")
        if MODE in ("canvas","webgl"):
            await page.add_init_script("""(function(){ document.addEventListener('DOMContentLoaded', function(){ setTimeout(function(){ try{ window.RufflePlayer.config.preferredRenderer='%s'; }catch(e){} }, 0); }); })();""" % MODE)
        await page.goto("http://127.0.0.1:8777/index.html?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        if MODE in ("canvas","webgl"):
            await page.evaluate("(m) => { window.RufflePlayer.config.preferredRenderer=m; }", MODE)
        await page.fill("#acc","测试")
        await page.click("#loginBtn")
        await asyncio.sleep(25)
        await page.screenshot(path="captures/v3/compat_%s.png" % MODE)
        info = await page.evaluate("""() => { var p=document.querySelector('ruffle-player'); var out={panicked: p? p.panicked : null, hasPlayer: !!p}; try{ if(p && p.shadowRoot){ var els=[...p.shadowRoot.querySelectorAll('*')].filter(function(e){return e.children.length===0 && e.textContent && e.textContent.trim().length>0 && e.tagName!=='STYLE';}); out.texts=els.slice(-8).map(function(e){return e.tagName+':'+e.textContent.trim().slice(0,80);}); } }catch(e){ out.e=String(e);} return JSON.stringify(out); }""")
        print("MODE", MODE, "INFO", info)
        print("RLOGS:", [l for l in logs if any(k in l for k in ["Creating ","renderer","panic","Serious error","Ruffle instance created","movie","loaded"])][-15:])
        await b.close()
asyncio.run(main())
