import json, socket, base64, struct, os, sys, time, urllib.request
PORT=int(sys.argv[1]) if len(sys.argv)>1 else 9334
class WS:
    def __init__(self, host, port, path):
        self.s = socket.create_connection((host, port))
        key = base64.b64encode(os.urandom(16)).decode()
        req = (f"GET {path} HTTP/1.1\r\nHost: {host}:{port}\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n"
               f"Sec-WebSocket-Key: {key}\r\nSec-WebSocket-Version: 13\r\n\r\n")
        self.s.sendall(req.encode()); buf=b""
        while b"\r\n\r\n" not in buf: buf += self.s.recv(4096)
        self.s.settimeout(20); self.buf = buf.split(b"\r\n\r\n",1)[1]; self.id=0
    def _recvn(self,n):
        while len(self.buf)<n: self.buf += self.s.recv(65536)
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
        return self.call("Runtime.evaluate",{"expression":expr,"returnByValue":True,"awaitPromise":True})
    def drain(self, secs=2.0):
        self.s.settimeout(0.2); t=time.time(); evs=[]
        while time.time()-t<secs:
            try: evs.append(self.recv())
            except Exception: pass
        self.s.settimeout(20); return evs

lst=json.load(urllib.request.urlopen(f"http://127.0.0.1:{PORT}/json/list"))
path="/"+lst[0]["webSocketDebuggerUrl"].split("/",3)[3]
w=WS("127.0.0.1",PORT,path)
w.call("Runtime.enable")
w.call("Log.enable")
w.call("Page.enable")
r=w.drain(1)
print("LS keys:", w.eval("JSON.stringify(Object.keys(localStorage))")["result"]["result"].get("value"))
print("acc:", w.eval("localStorage.getItem('gwd2_account')")["result"]["result"].get("value"))
print("save keys:", w.eval("JSON.stringify(Object.keys(localStorage).filter(k=>k.indexOf('save')>-1))")["result"]["result"].get("value"))
# click login via JS to avoid keyboard
w.eval("document.getElementById('loginBtn').click()")
t0=time.time()
for i in range(12):
    evs=w.drain(1.8)
    for e in evs:
        m=e.get("method","")
        if m in ("Runtime.consoleAPICalled",):
            args=e["params"].get("args",[])
            txt=" ".join(str(a.get("value",""))[:120] for a in args)
            print("CON:",e["params"].get("type"),txt[:200])
        elif m=="Runtime.exceptionThrown":
            print("EXC:", str(e["params"])[:200])
    print("t=%.1f"%(time.time()-t0))
