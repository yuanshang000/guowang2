"""Click inside the Ruffle stage via CDP Input events.

Usage: python cdp_click.py <game_x> <game_y> [port]
Game coords are in SWF stage units (940x600). The stage is scaled into the
ruffle-player element, whose CSS rect is read at runtime.
"""
import json, sys, websocket

PORT = int(sys.argv[3]) if len(sys.argv) > 3 else 9300
gx, gy = float(sys.argv[1]), float(sys.argv[2])

# find the page target
import urllib.request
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
  var el=document.querySelector('ruffle-player');
  var b=el.getBoundingClientRect();
  return JSON.stringify({x:b.x,y:b.y,w:b.width,h:b.height});
})()""", "returnByValue": True})
rect = json.loads(r["result"]["result"]["value"])
s = min(rect["w"] / 940.0, rect["h"] / 600.0)
cx = rect["x"] + gx * s
cy = rect["y"] + gy * s
print("stage scale %.4f -> css (%.1f, %.1f)" % (s, cx, cy))

call("Input.dispatchMouseEvent", {"type": "mouseMoved", "x": cx, "y": cy, "button": "none"})
call("Input.dispatchMouseEvent", {"type": "mousePressed", "x": cx, "y": cy,
                                  "button": "left", "buttons": 1, "clickCount": 1})
call("Input.dispatchMouseEvent", {"type": "mouseReleased", "x": cx, "y": cy,
                                  "button": "left", "buttons": 0, "clickCount": 1})
print("clicked")
ws.close()
