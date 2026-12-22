"""Stress-test virtual keys with multi-touch on the real device (CDP touch events).

Pattern: hold left+up, release; hold right+down, release; repeat rapidly.
Then probe a single hold-right and screenshot to see whether the game reacts.
Logs keydown/keyup events and focus changes inside the page.
"""
import json, sys, time, urllib.request, websocket, subprocess, random

PORT = 9300
targets = json.load(urllib.request.urlopen("http://127.0.0.1:%d/json" % PORT))
page = [t for t in targets if t.get("type") == "page"][0]
ws = websocket.create_connection(page["webSocketDebuggerUrl"], max_size=None, suppress_origin=True)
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
    res = r.get("result", {})
    if "exceptionDetails" in res:
        print("EXC:", json.dumps(res["exceptionDetails"], ensure_ascii=False)[:400])
        return None
    return res.get("result", {}).get("value")

def touch(type_, pts):
    tps = [{"x": p[1], "y": p[2], "id": p[0], "radiusX": 6, "radiusY": 6, "force": 1} for p in pts]
    return call("Input.dispatchTouchEvent", {"type": type_, "touchPoints": tps})

def shot(name):
    with open("captures/v3/" + name + ".png", "wb") as f:
        f.write(subprocess.check_output(["adb", "exec-out", "screencap", "-p"]))

acts = json.loads(ev("""(function(){
  window.__klog=[]; window.__flog=[];
  if(!window.__klogged){
    window.__klogged=1;
    window.addEventListener('keydown', function(e){ window.__klog.push(['d', e.keyCode, e.key, Math.round(performance.now())]); }, true);
    window.addEventListener('keyup', function(e){ window.__klog.push(['u', e.keyCode, e.key, Math.round(performance.now())]); }, true);
    document.addEventListener('focusin', function(e){ window.__flog.push(['in', e.target && e.target.tagName]); }, true);
    document.addEventListener('focusout', function(e){ window.__flog.push(['out', e.target && e.target.tagName, e.relatedTarget && e.relatedTarget.tagName]); }, true);
  }
  var out={};
  document.querySelectorAll('#vk-root .vk').forEach(function(b){ var r=b.getBoundingClientRect(); out[b.getAttribute('data-act')]=[0, Math.round(r.x+r.width/2), Math.round(r.y+r.height/2)]; });
  return JSON.stringify(out);
})()"""))
print("acts ok:", list(acts)[:6], "active=", ev("document.activeElement && document.activeElement.tagName"))

def act(name, tid):
    p = acts[name]
    return (tid, p[1], p[2])

mode = sys.argv[1] if len(sys.argv) > 1 else "stress"

if mode == "stress":
    # make sure focus is on the game (tap game area) like a user tapping the screen
    ev("window.__klog=[]; window.__flog=[]; 'c'")
    cycles = int(sys.argv[2]) if len(sys.argv) > 2 else 8
    for c in range(cycles):
        touch("touchStart", [act("left", 0), act("up", 1)])
        time.sleep(random.uniform(0.25, 0.6))
        touch("touchEnd", [])
        time.sleep(random.uniform(0.05, 0.12))
        touch("touchStart", [act("right", 2), act("down", 3)])
        time.sleep(random.uniform(0.25, 0.6))
        touch("touchEnd", [])
        time.sleep(random.uniform(0.05, 0.12))
    time.sleep(0.3)
    on = ev("JSON.stringify([...document.querySelectorAll('#vk-root .vk.on')].map(b=>b.getAttribute('data-act')))")
    print("after stress .on =", on)
    # probe: hold right for 800ms, screenshot mid-hold
    shot("ks_00_before")
    touch("touchStart", [act("right", 4)])
    time.sleep(0.45)
    shot("ks_01_hold_right")
    time.sleep(0.4)
    touch("touchEnd", [])
    time.sleep(0.3)
    shot("ks_02_after")
    log = json.loads(ev("JSON.stringify(window.__klog)"))
    print("klog n=", len(log))
    # analyze pairing per keyCode
    from collections import defaultdict, Counter
    cur = {}
    probs = []
    pairs = Counter()
    for kind, kc, key, t in log:
        if kind == 'd':
            if cur.get(kc):
                probs.append(("double-down", kc, t))
            cur[kc] = t
        else:
            if not cur.get(kc):
                probs.append(("up-no-down", kc, t))
            else:
                pairs[kc] += 1
                cur.pop(kc, None)
    print("leftdown at end:", cur, "pairs:", dict(pairs), "problems:", probs[:10])
    print("focus log:", json.loads(ev("JSON.stringify(window.__flog)"))[:10])
    print("active now:", ev("document.activeElement && (document.activeElement.tagName+'#'+document.activeElement.id)"))

if mode == "fast":
    ev("window.__klog=[]; window.__flog=[]; 'c'")
    cycles = int(sys.argv[2]) if len(sys.argv) > 2 else 30
    for c in range(cycles):
        touch("touchStart", [act("left", 0), act("up", 1)])
        time.sleep(random.uniform(0.015, 0.045))
        touch("touchEnd", [])
        time.sleep(random.uniform(0.015, 0.05))
        touch("touchStart", [act("right", 2), act("down", 3)])
        time.sleep(random.uniform(0.015, 0.045))
        touch("touchEnd", [])
        time.sleep(random.uniform(0.015, 0.05))
    time.sleep(0.25)
    print("fast done .on =", ev("JSON.stringify([...document.querySelectorAll('#vk-root .vk.on')].map(b=>b.getAttribute('data-act')))"))
    shot("kf_00_after_stress")
    touch("touchStart", [act("right", 4)])
    time.sleep(0.5)
    shot("kf_01_probe_right")
    time.sleep(0.35)
    touch("touchEnd", [])
    time.sleep(0.3)
    shot("kf_02_after_probe")
    log = json.loads(ev("JSON.stringify(window.__klog)"))
    from collections import Counter
    cur = {}; probs = []; pairs = Counter(); downs = Counter(); ups = Counter()
    for kind, kc, key, t in log:
        if kind == 'd':
            downs[kc] += 1
            if kc in cur: probs.append(("double-down", kc, t))
            cur[kc] = t
        else:
            ups[kc] += 1
            if kc not in cur: probs.append(("up-no-down", kc, t))
            else: pairs[kc] += 1; cur.pop(kc, None)
    print("klog n=", len(log), "downs", dict(downs), "ups", dict(ups))
    print("leftdown at end:", cur, "problems:", probs[:10])
    print("focus:", json.loads(ev("JSON.stringify(window.__flog)"))[:8], "active:", ev("document.activeElement && document.activeElement.tagName"))

elif mode == "probe":
    # just hold right and screenshot
    shot("kp_00_before")
    touch("touchStart", [act("right", 5)])
    time.sleep(0.5)
    shot("kp_01_hold_right")
    time.sleep(0.4)
    touch("touchEnd", [])
    time.sleep(0.3)
    shot("kp_02_after")
    print("klog:", ev("JSON.stringify(window.__klog).slice(-600)"))
ws.close()
