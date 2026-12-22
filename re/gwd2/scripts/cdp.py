import json, sys, time, websocket

WS = "ws://127.0.0.1:9222/devtools/page/8"

def send(ws, mid, method, params=None):
    ws.send(json.dumps({"id": mid, "method": method, "params": params or {}}))
    while True:
        m = json.loads(ws.recv())
        if m.get("id") == mid:
            return m

def main():
    ws = websocket.create_connection(WS, max_size=None, suppress_origin=True)
    expr = sys.argv[1] if len(sys.argv) > 1 else "1+1"
    r = send(ws, 1, "Runtime.evaluate", {"expression": expr, "returnByValue": True, "awaitPromise": True})
    print(json.dumps(r.get("result", {}), ensure_ascii=False)[:4000])
    ws.close()

if __name__ == "__main__":
    main()
