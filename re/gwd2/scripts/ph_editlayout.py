import json, socket, base64, struct, os, time, urllib.request
PORT=9335
class WS:
    def __init__(self, host, port, path):
        self.s = socket.create_connection((host, port)); key=base64.b64encode(os.urandom(16)).decode()
        self.s.sendall((f"GET {path} HTTP/1.1\r\nHost: {host}:{port}\r\nUpgrade: websocket\r\nConnection: Upgrade\r\nSec-WebSocket-Key: {key}\r\nSec-WebSocket-Version: 13\r\n\r\n").encode())
        buf=b""
        while b"\r\n\r\n" not in buf: buf+=self.s.recv(4096)
        self.s.settimeout(30); self.buf=buf.split(b"\r\n\r\n",1)[1]; self.id=0
    def _recvn(self,n):
        while len(self.buf)<n: self.buf+=self.s.recv(65536)
        d=self.buf[:n]; self.buf=self.buf[n:]; return d
    def send(self,obj):
        data=json.dumps(obj).encode(); hdr=bytearray([0x81]); n=len(data)
        if n<126: hdr.append(0x80|n)
        elif n<65536: hdr.append(0x80|126); hdr+=struct.pack(">H",n)
        else: hdr.append(0x80|127); hdr+=struct.pack(">Q",n)
        mask=os.urandom(4); hdr+=mask
        self.s.sendall(bytes(hdr)+bytes(b^mask[i%4] for i,b in enumerate(data)))
    def recv(self):
        h=self._recvn(2); ln=h[1]&0x7f
        if ln==126: ln=struct.unpack(">H",self._recvn(2))[0]
        elif ln==127: ln=struct.unpack(">Q",self._recvn(8))[0]
        return json.loads(self._recvn(ln).decode("utf-8","replace"))
    def call(self,method,params=None):
        self.id+=1; mid=self.id; self.send({"id":mid,"method":method,"params":params or {}})
        while True:
            m=self.recv()
            if m.get("id")==mid: return m
    def eval(self,expr):
        r=self.call("Runtime.evaluate",{"expression":expr,"returnByValue":True,"awaitPromise":True})
        return r["result"]["result"].get("value")
lst=json.load(urllib.request.urlopen(f"http://127.0.0.1:{PORT}/json/list"))
path="/"+lst[0]["webSocketDebuggerUrl"].split("/",3)[3]
w=WS("127.0.0.1",PORT,path)
w.call("Runtime.enable")
print("before layout:", w.eval("localStorage.getItem('gwd2_layout_v1')"))
w.eval("document.getElementById('m-layout').click(); 'x'")
time.sleep(0.3)
print("layedingiting:", w.eval("document.getElementById('vk-root').classList.contains('layedingiting')"))
r=json.loads(w.eval("(function(){var b=document.querySelector('#vk-root .vk[data-act=attack]'); var r=b.getBoundingClientRect(); return JSON.stringify({x:r.x+r.width/2,y:r.y+r.height/2,w:r.width});})()"))
print("attack before:", r)
def touch(x,y): return {"x":x,"y":y,"id":1,"radiusX":6,"radiusY":6,"force":1}
w.call("Input.dispatchTouchEvent",{"type":"touchStart","touchPoints":[touch(r["x"],r["y"])]})
time.sleep(0.1)
# move to new location (300, 200)
w.call("Input.dispatchTouchEvent",{"type":"touchMove","touchPoints":[touch(300,200)]})
time.sleep(0.1)
w.call("Input.dispatchTouchEvent",{"type":"touchEnd","touchPoints":[]})
time.sleep(0.3)
print("layout after drag:", w.eval("localStorage.getItem('gwd2_layout_v1')"))
r2=json.loads(w.eval("(function(){var b=document.querySelector('#vk-root .vk[data-act=attack]'); var r=b.getBoundingClientRect(); return JSON.stringify({x:r.x+r.width/2,y:r.y+r.height/2});})()"))
print("attack after:", r2)
w.eval("document.getElementById('e-done').click(); 'x'")
print("edit mode off:", w.eval("document.getElementById('vk-root').classList.contains('layedingiting')"))
# simulate reload: check applied layout via class cust
print("attack cust:", w.eval("document.querySelector('#vk-root .vk[data-act=attack]').classList.contains('cust')"))
w.s.close()
