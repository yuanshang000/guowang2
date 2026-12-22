import json, sys, time, urllib.request, websocket
PORT=9300
info=json.load(urllib.request.urlopen("http://127.0.0.1:%d/json"%PORT, timeout=5))
t=[x for x in info if x.get("type")=="page"][0]
print("target", t["url"], flush=True)
ws=websocket.create_connection(t["webSocketDebuggerUrl"], max_size=None, suppress_origin=True, timeout=8)
ws.send(json.dumps({"id":1,"method":"Debugger.enable"}))
ws.send(json.dumps({"id":2,"method":"Debugger.pause"}))
t0=time.time()
got=False
try:
    while time.time()-t0 < 10:
        m=json.loads(ws.recv())
        if m.get("method")=="Debugger.paused":
            cf=m["params"]["callFrames"]
            print("PAUSED frames:", len(cf), "reason:", m["params"].get("reason"))
            for f in cf[:25]:
                loc=f.get("location",{})
                print("  ", f.get("functionName"), loc.get("scriptId"), loc.get("lineNumber"), loc.get("columnNumber"), f.get("url","")[:80])
            got=True
            break
        if m.get("id")==1:
            print("enable resp", flush=True)
except Exception as e:
    print("ERR", type(e).__name__, e, flush=True)
print("paused:", got)
try:
    ws.send(json.dumps({"id":3,"method":"Debugger.resume"}))
except Exception: pass
ws.close()
