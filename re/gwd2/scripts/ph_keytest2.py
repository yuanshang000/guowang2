import json, socket, base64, struct, os, sys, time, urllib.request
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
    def drain(self,secs):
        self.s.settimeout(0.2); t=time.time(); evs=[]
        while time.time()-t<secs:
            try: evs.append(self.recv())
            except Exception: pass
        self.s.settimeout(30); return evs
lst=json.load(urllib.request.urlopen(f"http://127.0.0.1:{PORT}/json/list"))
path="/"+lst[0]["webSocketDebuggerUrl"].split("/",3)[3]
w=WS("127.0.0.1",PORT,path)
w.call("Runtime.enable")
w.drain(0.5)
print("login click:", w.eval("document.getElementById('loginBtn').click(), 'ok'"))
time.sleep(3)
r=w.eval("""(function(){
  window.__keylog=[];
  window.addEventListener('keydown', function(e){ window.__keylog.push(['down',e.keyCode,Date.now()]); }, true);
  window.addEventListener('keyup', function(e){ window.__keylog.push(['up',e.keyCode,Date.now()]); }, true);
  var out={};
  document.querySelectorAll('#vk-root .vk').forEach(function(b){ var r=b.getBoundingClientRect(); out[b.getAttribute('data-act')]={x:Math.round(r.x+r.width/2),y:Math.round(r.y+r.height/2)}; });
  out.vp=[innerWidth,innerHeight];
  return JSON.stringify(out);
})()""")
print("rects:", r)
btns=json.loads(r)
def touch(tid,x,y): return {"x":x,"y":y,"id":tid,"radiusX":6,"radiusY":6,"force":1}
atk=btns["attack"]; right=btns["right"]
# quick tap (30ms) on attack
w.call("Input.dispatchTouchEvent",{"type":"touchStart","touchPoints":[touch(0,atk["x"],atk["y"])]})
time.sleep(0.02)
w.call("Input.dispatchTouchEvent",{"type":"touchEnd","touchPoints":[]})
time.sleep(0.3)
# multi-touch right+attack 0.5s
w.call("Input.dispatchTouchEvent",{"type":"touchStart","touchPoints":[touch(1,right["x"],right["y"]),touch(2,atk["x"],atk["y"])]})
time.sleep(0.5)
w.call("Input.dispatchTouchEvent",{"type":"touchEnd","touchPoints":[]})
time.sleep(0.3)
log=json.loads(w.eval("JSON.stringify(window.__keylog)"))
print("keylog:", log)
downs={}
for kind,kc,ts in log:
    if kind=='down': downs.setdefault(kc,[]).append(ts)
    else:
        if downs.get(kc):
            st=downs[kc].pop(0); print("kc",kc,"hold_ms",ts-st)
# check active class
print("active buttons:", w.eval("JSON.stringify([...document.querySelectorAll('#vk-root .vk.on')].map(b=>b.textContent))"))
w.s.close()
