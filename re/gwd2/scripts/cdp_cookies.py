import json, sys, urllib.request, websocket
PORT = int(sys.argv[1]) if len(sys.argv)>1 else 9300
info = json.load(urllib.request.urlopen("http://127.0.0.1:%d/json" % PORT))
t = [x for x in info if x.get("type")=="page"][0]
ws = websocket.create_connection(t["webSocketDebuggerUrl"], max_size=None, suppress_origin=True, timeout=30)
ws.send(json.dumps({"id":1,"method":"Network.getAllCookies"}))
while True:
    m=json.loads(ws.recv())
    if m.get("id")==1:
        for c in m.get("result",{}).get("cookies",[]):
            print(c["domain"], c["name"], "=", c["value"][:160], "| httpOnly" if c.get("httpOnly") else "", "| expires", c.get("expires"))
        break
ws.close()
