import json, sys, io, urllib.request, websocket
PORT=9300
EXPR=sys.argv[1]
if EXPR.startswith("@"): EXPR=io.open(EXPR[1:],encoding="utf-8").read()
try:
    info=json.load(urllib.request.urlopen("http://127.0.0.1:%d/json"%PORT, timeout=4))
    t=[x for x in info if x.get("type")=="page"][0]
    ws=websocket.create_connection(t["webSocketDebuggerUrl"], max_size=None, suppress_origin=True, timeout=6)
    ws.send(json.dumps({"id":1,"method":"Runtime.evaluate","params":{"expression":EXPR,"returnByValue":True}}))
    while True:
        m=json.loads(ws.recv())
        if m.get("id")==1:
            r=m.get("result",{}).get("result",{})
            print(json.dumps(r.get("value"), ensure_ascii=True)[:3000])
            break
    ws.close()
except Exception as e:
    print("CDP_ERR", type(e).__name__, str(e)[:100])
