"""Move the mouse inside the Ruffle stage (stage coords) without pressing.

Usage: python cdp_move.py <stage_x> <stage_y> [port]
"""
import json, sys, urllib.request, websocket

gx, gy = float(sys.argv[1]), float(sys.argv[2])
PORT = int(sys.argv[3]) if len(sys.argv) > 3 else 9300

targets = json.load(urllib.request.urlopen("http://127.0.0.1:%d/json" % PORT))
page = [t for t in targets if t.get("type") == "page"][0]
ws = websocket.create_connection(page["webSocketDebuggerUrl"], max_size=None,
                                 suppress_origin=True)
mid = [0]

def call(method, params=None):
    mid[0] += 1
    ws.send(json.dumps({"id": mid[0], "method": method, "params": params or {}}))
    while True:
        m = json.loads(ws.recv())
        if m.get("id") == mid[0]:
            return m

r = call("Runtime.evaluate", {"expression": """(function(){
  var b=document.querySelector('ruffle-player').getBoundingClientRect();
  return JSON.stringify({x:b.x,y:b.y,w:b.width,h:b.height});
})()""", "returnByValue": True})
rect = json.loads(r["result"]["result"]["value"])
s = min(rect["w"] / 940.0, rect["h"] / 600.0)
x = rect["x"] + (rect["w"] - 940 * s) / 2 + gx * s
y = rect["y"] + (rect["h"] - 600 * s) / 2 + gy * s
call("Input.dispatchMouseEvent", {"type": "mouseMoved", "x": x, "y": y, "button": "none"})
print("moved css %.1f %.1f" % (x, y))
ws.close()
