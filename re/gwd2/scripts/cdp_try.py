import json, sys, time, urllib.request, websocket
PORT=9300
info=json.load(urllib.request.urlopen("http://127.0.0.1:%d/json"%PORT, timeout=5))
t=[x for x in info if x.get("type")=="page"][0]
print("target", t["url"], t["id"], flush=True)
ws=websocket.create_connection(t["webSocketDebuggerUrl"], max_size=None, suppress_origin=True, timeout=15)
ws.send(json.dumps({"id":1,"method":"Runtime.enable"}))
ws.send(json.dumps({"id":2,"method":"Runtime.evaluate","params":{"expression":"1+2","returnByValue":True}}))
t0=time.time()
try:
    while time.time()-t0 < 12:
        m=json.loads(ws.recv())
        if m.get("id") in (1,2):
            print("RESP", json.dumps(m)[:300], flush=True)
            if m.get("id")==2: break
        elif m.get("method") in ("Runtime.executionContextCreated","Runtime.consoleAPICalled"):
            print("EVT", m.get("method"), flush=True)
except Exception as e:
    print("ERR", type(e).__name__, e, flush=True)
ws.close()
