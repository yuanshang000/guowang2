"""Device test: inject webfonts (FontFace) before starting game, then enter
local account 玩家 and screenshot the save-slot screen.

Usage: python dev_fonttest.py [fonts-mode]
fonts-mode: hei (default) = SimHei + SimSun aliases all -> simhei.ttf
"""
import json, sys, time, urllib.request, websocket

PORT = 9300
MODE = sys.argv[1] if len(sys.argv) > 1 else "hei"

targets = json.load(urllib.request.urlopen("http://127.0.0.1:%d/json" % PORT))
page = [t for t in targets if t.get("type") == "page"][0]
ws = websocket.create_connection(page["webSocketDebuggerUrl"], max_size=None,
                                 suppress_origin=True, timeout=60)
mid = [0]

def call(method, params=None):
    mid[0] += 1
    ws.send(json.dumps({"id": mid[0], "method": method, "params": params or {}}))
    while True:
        m = json.loads(ws.recv())
        if m.get("id") == mid[0]:
            return m

def ev(js):
    r = call("Runtime.evaluate", {"expression": js, "returnByValue": True, "awaitPromise": True})
    if "exceptionDetails" in r.get("result", {}):
        print("EXC:", json.dumps(r["result"]["exceptionDetails"], ensure_ascii=False)[:500])
        return None
    return r["result"].get("result", {}).get("value")

def reload():
    ev("location.reload(); 1")
    time.sleep(2.5)

def inject_fonts():
    if MODE == "hei":
        names = ["SimHei", "SimSun", "SimSun_12pt_st", "_sans", "Times New Roman"]
        js = """(async function(){
          var names = %s;
          var res = [];
          for (var i=0;i<names.length;i++){
            try {
              var ff = new FontFace(names[i], 'url(fonts/simhei.ttf)');
              await ff.load();
              document.fonts.add(ff);
              res.push(names[i]+':ok');
            } catch(e){ res.push(names[i]+':ERR '+e); }
          }
          return res.join(',');
        })()""" % json.dumps(names)
    elif MODE == "none":
        print("fonts: none (no injection)")
        return
    else:
        js = "(async function(){ return 'mode '+%s; })()" % json.dumps(MODE)
    print("fonts:", ev(js))

def stage_rect():
    return json.loads(ev("""(function(){ var b=document.querySelector('ruffle-player').getBoundingClientRect(); return JSON.stringify({x:b.x,y:b.y,w:b.width,h:b.height}); })()"""))

def click_stage(gx, gy, tap=False):
    r = stage_rect()
    s = min(r["w"] / 940.0, r["h"] / 600.0)
    ox = r["x"] + (r["w"] - 940 * s) / 2
    oy = r["y"] + (r["h"] - 600 * s) / 2
    x, y = ox + gx * s, oy + gy * s
    call("Input.dispatchMouseEvent", {"type": "mouseMoved", "x": x, "y": y, "button": "none"})
    time.sleep(0.12)
    call("Input.dispatchMouseEvent", {"type": "mousePressed", "x": x, "y": y, "button": "left", "buttons": 1, "clickCount": 1})
    time.sleep(0.1)
    call("Input.dispatchMouseEvent", {"type": "mouseReleased", "x": x, "y": y, "button": "left", "buttons": 0, "clickCount": 1})
    time.sleep(0.4)

def shot(name):
    import subprocess, os
    out = "captures/v3/" + name + ".png"
    with open(out, "wb") as f:
        f.write(subprocess.check_output(["adb", "exec-out", "screencap", "-p"]))
    from PIL import Image
    im = Image.open(out)
    im.resize((1200, 540), Image.LANCZOS).save(out.replace(".png", "_s.png"))

def main():
    reload()
    time.sleep(1)
    inject_fonts()
    ev("document.getElementById('acc').value='玩家'; document.getElementById('loginBtn').click(); 1")
    time.sleep(13)
    shot("dev_aw")
    click_stage(485, 566)   # 公告 进入游戏
    time.sleep(2.5)
    shot("dev_title")
    click_stage(470, 300)   # 跳过标题动画
    time.sleep(2.5)
    click_stage(462, 352)   # 开始游戏
    time.sleep(3)
    shot("dev_slots")

if __name__ == "__main__":
    main()
