import json, sys, urllib.request, websocket
PORT = int(sys.argv[1]) if len(sys.argv) > 2 else 9300
EXPR = sys.argv[2] if len(sys.argv) > 2 else sys.argv[1]
if EXPR.startswith("@"):
    import io
    EXPR = io.open(EXPR[1:], encoding="utf-8").read()
info = json.load(urllib.request.urlopen("http://127.0.0.1:%d/json" % PORT))
target = None
for t in info:
    if t.get("type") == "page":
        target = t; break
if not target:
    print("no page"); sys.exit(1)
ws = websocket.create_connection(target["webSocketDebuggerUrl"], max_size=None, suppress_origin=True, timeout=60)
ws.send(json.dumps({"id": 1, "method": "Runtime.evaluate", "params": {"expression": EXPR, "returnByValue": True, "awaitPromise": True}}))
while True:
    m = json.loads(ws.recv())
    if m.get("id") == 1:
        r = m.get("result", {})
        if "exceptionDetails" in r:
            print("EXC:", json.dumps(r["exceptionDetails"], ensure_ascii=False)[:1500])
        else:
            v = r.get("result", {}).get("value")
            print(json.dumps({"url": target.get("url"), "value": v}, ensure_ascii=True, default=str)[:6000])
        break
ws.close()
