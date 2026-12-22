import asyncio, json
from playwright.async_api import async_playwright

BASE = "http://127.0.0.1:8777/"
lso = json.load(open("captures/lso_dump.json", encoding="utf-8"))
k, v = list(lso.items())[0]

INIT = "try{ localStorage.setItem('gwd2_account','玩家'); localStorage.setItem('127.0.0.1//gwd2_save_29609_23478', " + json.dumps(v) + "); }catch(e){}"


HOOK = """
window.__fontLog = {};
window.__fontLogText = {};
(function(){
  function hook(proto){
    if (!proto) return;
    var desc = Object.getOwnPropertyDescriptor(proto, 'font');
    if (desc && desc.set) {
      Object.defineProperty(proto, 'font', { get: desc.get, set: function(v){ try{ window.__fontLog[String(v)]=(window.__fontLog[String(v)]||0)+1; }catch(e){} return desc.set.call(this,v); }, configurable: true });
    }
    var of = proto.fillText;
    if (of) proto.fillText = function(txt,x,y){ try{ var k = String(this.font)+' || '+String(txt).slice(0,12); window.__fontLogText[k]=(window.__fontLogText[k]||0)+1; }catch(e){} return of.apply(this, arguments); };
  }
  hook(CanvasRenderingContext2D.prototype);
  if (window.OffscreenCanvasRenderingContext2D) hook(window.OffscreenCanvasRenderingContext2D.prototype);
  if (window.OffscreenCanvas) {
    var og = OffscreenCanvas.prototype.getContext;
    if (og) OffscreenCanvas.prototype.getContext = function(t){ var c = og.apply(this, arguments); try { if (t === '2d' && c && !c.__hooked) { c.__hooked = true; } } catch(e){} return c; };
  }
})();
"""

async def main():
    async with async_playwright() as p:
        b = await p.chromium.launch(headless=True, args=["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"])
        ctx = await b.new_context(viewport={"width": 1280, "height": 800})
        page = await ctx.new_page()
        logs=[]
        page.on("console", lambda m: logs.append(m.text[:400]))
        page.on("pageerror", lambda e: logs.append("PAGEERR "+str(e)[:200]))
        await page.add_init_script(INIT)
        await page.add_init_script(HOOK)
        await page.route("**/*", lambda r: r.abort() if ("5054399" in r.request.url or "googlesyndication" in r.request.url) else r.continue_())
        await page.goto(BASE + "test_trace.html?g=game.swf", wait_until="load")
        await asyncio.sleep(1)
        await page.click("#loginBtn")
        await asyncio.sleep(13)
        async def st(x, y, hold=0.12):
            r = await page.evaluate("() => { var b=document.querySelector('ruffle-player').getBoundingClientRect(); return {x:b.x,y:b.y,w:b.width,h:b.height}; }")
            s = min(r["w"]/940.0, r["h"]/600.0)
            ox = r["x"] + (r["w"]-940*s)/2
            oy = r["y"] + (r["h"]-600*s)/2
            cx, cy = ox+x*s, oy+y*s
            await page.mouse.move(cx, cy); await asyncio.sleep(0.12)
            await page.mouse.down(); await asyncio.sleep(hold); await page.mouse.up()
        async def shot(n):
            await page.screenshot(path="captures/v3/" + n + ".png")
        await st(485, 566); await asyncio.sleep(2.5)
        await st(470, 300); await asyncio.sleep(2.5)
        await st(462, 352); await asyncio.sleep(3)
        await shot("pw_slots")
        await st(196, 495); await asyncio.sleep(1.2)
        await shot("pw_confirm")
        await st(459, 318); await asyncio.sleep(10)
        await shot("pw_ingame")
        async def hold(k, code, kc, ms):
            await page.evaluate("""([k,code,kc]) => { var p=window.__player; var ev=new KeyboardEvent('keydown',{key:k,code:code,keyCode:kc,which:kc,bubbles:true,cancelable:true}); try{Object.defineProperty(ev,'keyCode',{get:function(){return kc;}});}catch(e){} try{Object.defineProperty(ev,'which',{get:function(){return kc;}});}catch(e){} p.dispatchEvent(ev); }""", [k, code, kc])
            await asyncio.sleep(ms/1000.0)
            await page.evaluate("""([k,code,kc]) => { var p=window.__player; var ev=new KeyboardEvent('keyup',{key:k,code:code,keyCode:kc,which:kc,bubbles:true,cancelable:true}); try{Object.defineProperty(ev,'keyCode',{get:function(){return kc;}});}catch(e){} try{Object.defineProperty(ev,'which',{get:function(){return kc;}});}catch(e){} p.dispatchEvent(ev); }""", [k, code, kc])
        await hold("w", "KeyW", 87, 600); await asyncio.sleep(0.3)
        await hold("d", "KeyD", 68, 5600); await asyncio.sleep(0.6)
        await hold("a", "KeyA", 65, 3200); await asyncio.sleep(0.6)
        await hold("d", "KeyD", 68, 2450); await asyncio.sleep(0.6)
        await hold("a", "KeyA", 65, 1800); await asyncio.sleep(0.4)
        await hold("d", "KeyD", 68, 550); await asyncio.sleep(0.6)
        await shot("pw_walk")
        await st(440,350); await asyncio.sleep(1.5)
        await shot("pw_na_talk")
        await st(700,420); await asyncio.sleep(1.5)
        await shot("pw_na_mission")
        await page.evaluate("() => { window.__fontLogText = {}; window.__fontLog = {}; }")
        await st(400,174); await asyncio.sleep(1.5)
        await shot("pw_na_detail")
        ft = await page.evaluate("() => window.__fontLogText")
        byfont = {}
        for k,v in ft.items():
            fam, ch = k.split(' || ',1)
            d = byfont.setdefault(fam, {"n":0, "cjk":0, "other":0, "cjk_chars":""})
            d["n"] += v
            if ord(ch[0]) > 0x2000:
                d["cjk"] += v; d["cjk_chars"] += ch[0][:1]
            else:
                d["other"] += v
        print("AFTER_DETAIL byfont:", json.dumps({k:{kk:vv for kk,vv in d.items() if kk!='cjk_chars'} for k,d in byfont.items()}))
        print("CJKCHARS:", json.dumps({k:d["cjk_chars"] for k,d in byfont.items()}, ensure_ascii=True)[:1200])
        print("FONTLOG_RESET:", json.dumps(await page.evaluate("() => window.__fontLog"), ensure_ascii=True))
        import io
        io.open("captures/v3/logs_mission.txt","w",encoding="utf-8").write(u"\n".join(logs))
        print("FONTLOG:", json.dumps(await page.evaluate("() => window.__fontLog"), ensure_ascii=False))
        print("TEXTLOG:", json.dumps(await page.evaluate("() => window.__fontLogText"), ensure_ascii=False)[:3000])
        await b.close(); return
        print("LOGS:", [l for l in logs if "error" in l.lower() or "panic" in l.lower() or "ERR" in l][:8])
        await b.close()

asyncio.run(main())
