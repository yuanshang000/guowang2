import asyncio, json
from playwright.async_api import async_playwright
BASE="http://127.0.0.1:8777/"
cloud=json.load(open("captures/cloud_decoded.json",encoding="utf-8"))
LIST=json.loads(cloud["list"]) if isinstance(cloud["list"],str) else cloud["list"]
DATA={k:cloud[k] for k in ["0","1","2","3","4","5","7"] if k in cloud}
STUB = "window.__cloudCalls=[]; var __list="+json.dumps(LIST)+"; var __data="+json.dumps(DATA)+";\n" + """
window.Android4399={cloudList:function(){return JSON.stringify(__list);},cloudGet:function(u,i){return __data[String(i)]||"";},cloudSave:function(u,i,t,d){__data[String(i)]=String(d);return "1";},openLogin:function(){},logout:function(){},getUid:function(){return "99999";},getUname:function(){return "云端测试";},onLoginCookie:function(){}};
try{localStorage.setItem("gwd2_4399_uid","99999");localStorage.setItem("gwd2_4399_uname","云端测试");}catch(e){}
"""
FONTLOG = """
window.__fontLog = {};
(function(){
  function hook(proto){
    if (!proto || !proto.setProperty) return;
    var desc = Object.getOwnPropertyDescriptor(proto, 'font');
    if (!desc || !desc.set) return;
    var orig = desc.set;
    Object.defineProperty(proto, 'font', {
      get: desc.get,
      set: function(v){ try { window.__fontLog[v] = (window.__fontLog[v]||0) + 1; } catch(e){} return orig.call(this, v); },
      configurable: true
    });
    var origFill = proto.fillText;
    proto.fillText = function(txt, x, y){ try { var k = this.font + ' || ' + String(txt).slice(0,12); window.__fontLogText = window.__fontLogText || {}; window.__fontLogText[k] = (window.__fontLogText[k]||0)+1; } catch(e){} return origFill.apply(this, arguments); };
  }
  hook(CanvasRenderingContext2D.prototype);
  if (window.OffscreenCanvasRenderingContext2D) hook(window.OffscreenCanvasRenderingContext2D.prototype);
})();
"""
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True,args=["--use-gl=swiftshader","--enable-unsafe-swiftshader","--autoplay-policy=no-user-gesture-required"])
        ctx=await b.new_context(viewport={"width":777,"height":360}, device_scale_factor=2)
        page=await ctx.new_page()
        await page.add_init_script(STUB)
        await page.add_init_script(FONTLOG)
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE+"index.html?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#cloudEnterBtn")
        await asyncio.sleep(13)
        async def st(pt):
            r=await page.evaluate("() => { var b=document.querySelector('ruffle-player').getBoundingClientRect(); return {x:b.x,y:b.y,w:b.width,h:b.height}; }")
            s=min(r["w"]/940.0, r["h"]/600.0)
            ox=r["x"]+(r["w"]-940*s)/2; oy=r["y"]+(r["h"]-600*s)/2
            await page.mouse.click(ox+pt[0]*s, oy+pt[1]*s)
        await st((485,566)); await asyncio.sleep(2)
        await st((470,300)); await asyncio.sleep(2)
        await st((462,352)); await asyncio.sleep(3)
        fl = await page.evaluate("() => window.__fontLog")
        ft = await page.evaluate("() => window.__fontLogText")
        print("FONTLOG:", json.dumps(fl, ensure_ascii=False))
        print("TEXTLOG:", json.dumps(ft, ensure_ascii=False)[:1500])
        await b.close()
asyncio.run(main())
