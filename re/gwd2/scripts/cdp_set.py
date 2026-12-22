import json, sys, io, urllib.request, websocket
PORT=9300
info=json.load(urllib.request.urlopen("http://127.0.0.1:%d/json"%PORT, timeout=5))
t=[x for x in info if x.get("type")=="page"][0]
ws=websocket.create_connection(t["webSocketDebuggerUrl"], max_size=None, suppress_origin=True, timeout=15)
expr = io.open(sys.argv[1][1:],encoding="utf-8").read() if sys.argv[1].startswith("@") else sys.argv[1]
ws.send(json.dumps({"id":1,"method":"Runtime.evaluate","params":{"expression":expr,"returnByValue":True}}))
while True:
    m=json.loads(ws.recv())
    if m.get("id")==1:
        r=m.get("result",{})
        print(json.dumps(r, ensure_ascii=True)[:2500]); break
ws.close()
