"""Hold a key inside Ruffle via CDP (keydown, wait, keyup).

Usage: python cdp_hold.py <key> <ms> [port]
key: single character, e.g. d / a / w / s / j / k
"""
import json, sys, time, urllib.request, websocket

key = sys.argv[1]
ms = int(sys.argv[2]) if len(sys.argv) > 2 else 800
PORT = int(sys.argv[3]) if len(sys.argv) > 3 else 9300

VK = {"w": 87, "a": 65, "s": 83, "d": 68, "j": 74, "k": 75, "q": 81,
      "h": 72, "u": 85, "i": 73, "o": 79, "l": 76,
      "1": 49, "2": 50, "3": 51, "4": 52, "5": 53}
code = "Key" + key.upper() if key.isalpha() else "Digit" + key
vk = VK.get(key.lower())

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

call("Input.dispatchKeyEvent", {"type": "rawKeyDown", "windowsVirtualKeyCode": vk,
                                "nativeVirtualKeyCode": vk, "code": code, "key": key})
time.sleep(ms / 1000.0)
call("Input.dispatchKeyEvent", {"type": "keyUp", "windowsVirtualKeyCode": vk,
                                "nativeVirtualKeyCode": vk, "code": code, "key": key})
print("held %s for %d ms" % (key, ms))
ws.close()
