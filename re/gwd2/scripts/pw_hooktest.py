import asyncio
from playwright.async_api import async_playwright
JS = r"""
(function(){
  window.__fontLog = {};
  var proto = CanvasRenderingContext2D.prototype;
  var desc = Object.getOwnPropertyDescriptor(proto, 'font');
  window.__desc = desc ? {get: !!desc.get, set: !!desc.set} : null;
  if (desc && desc.set) {
    Object.defineProperty(proto, 'font', {
      get: desc.get,
      set: function(v){ window.__fontLog[v] = (window.__fontLog[v]||0)+1; return desc.set.call(this, v); },
      configurable: true
    });
  }
  window.__oc = typeof OffscreenCanvasRenderingContext2D;
  if (window.OffscreenCanvasRenderingContext2D) {
    var p2 = OffscreenCanvasRenderingContext2D.prototype;
    var d2 = Object.getOwnPropertyDescriptor(p2, 'font');
    window.__desc2 = d2 ? {get: !!d2.get, set: !!d2.set} : null;
  }
})();
"""
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True)
        page=await b.new_page()
        await page.add_init_script(JS)
        await page.goto("http://127.0.0.1:8777/index.html")
        r = await page.evaluate("""(function(){ var c=document.createElement('canvas'); var x=c.getContext('2d'); x.font='12px Arial'; x.fillText('测试',0,0); return JSON.stringify({log:window.__fontLog, desc:window.__desc, oc:window.__oc, desc2:window.__desc2}); })()""")
        print(r)
        await b.close()
asyncio.run(main())
