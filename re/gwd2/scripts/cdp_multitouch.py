import json, socket, base64, struct, os, sys, time

# minimal websocket client over the forwarded CDP port
class WS:
    def __init__(self, host, port, path):
        self.s = socket.create_connection((host, port))
        key = base64.b64encode(os.urandom(16)).decode()
        req = (f"GET {path} HTTP/1.1\r\nHost: {host}:{port}\r\n"
               f"Upgrade: websocket\r\nConnection: Upgrade\r\n"
               f"Sec-WebSocket-Key: {key}\r\nSec-WebSocket-Version: 13\r\n\r\n")
        self.s.sendall(req.encode())
        buf=b""
        while b"\r\n\r\n" not in buf:
            buf += self.s.recv(4096)
        self.s.settimeout(10)
        self.buf = buf.split(b"\r\n\r\n",1)[1]
    def _recvn(self,n):
        while len(self.buf)<n:
            self.buf += self.s.recv(65536)
        d=self.buf[:n]; self.buf=self.buf[n:]; return d
    def send(self,obj):
        data=json.dumps(obj).encode()
        hdr=bytearray([0x81])
        n=len(data)
        if n<126: hdr.append(0x80|n)
        elif n<65536: hdr.append(0x80|126); hdr+=struct.pack(">H",n)
        else: hdr.append(0x80|127); hdr+=struct.pack(">Q",n)
        mask=os.urandom(4); hdr+=mask
        masked=bytes(b^mask[i%4] for i,b in enumerate(data))
        self.s.sendall(bytes(hdr)+masked)
    def recv(self):
        h=self._recvn(2); ln=h[1]&0x7f
        if ln==126: ln=struct.unpack(">H",self._recvn(2))[0]
        elif ln==127: ln=struct.unpack(">Q",self._recvn(8))[0]
        payload=self._recvn(ln)
        return json.loads(payload.decode())
    def call(self,mid,method,params):
        self.send({"id":mid,"method":method,"params":params})
        while True:
            m=self.recv()
            if m.get("id")==mid: return m
    def eval(self,mid,expr):
        r=self.call(mid,"Runtime.evaluate",{"expression":expr,"returnByValue":True,"awaitPromise":True})
        return r

port=9333
# get ws path
import urllib.request
lst=json.load(urllib.request.urlopen(f"http://127.0.0.1:{port}/json/list"))
wsurl=lst[0]["webSocketDebuggerUrl"]
path="/"+wsurl.split("/",3)[3]
w=WS("127.0.0.1",port,path)

# 1. get bounding rects of the buttons we care about
expr='''(function(){
  var out={};
  document.querySelectorAll("#vk-root .vk").forEach(function(b){
    var r=b.getBoundingClientRect();
    out[b.textContent.trim()+":"+Array.from(b.classList).join(".")]={x:Math.round(r.x+r.width/2),y:Math.round(r.y+r.height/2),w:Math.round(r.width)};
  });
  out["__vp"]={w:innerWidth,h:innerHeight,dpr:devicePixelRatio};
  return out;
})()'''
r=w.eval(1,expr)
sys.stdout.buffer.write(json.dumps(r,ensure_ascii=False,indent=1).encode("utf-8")[:4000])

# ---- multi-touch test ----
# press ▶ (right) and 攻 (attack) simultaneously with two touch points
def touch(tid, x, y):
    return {"x": x, "y": y, "id": tid, "radiusX": 6, "radiusY": 6, "force": 1}

# read state before
r=w.eval(10,'(function(){var s=[];document.querySelectorAll("#vk-root .vk.on").forEach(function(b){s.push(b.textContent.trim())});return JSON.stringify(s)})()')
print("before on:", r["result"]["result"]["value"])

# touchStart with 2 points at once
w.call(11,"Input.dispatchTouchEvent",{"type":"touchStart","touchPoints":[touch(0,114,290),touch(1,737,312)]})
time.sleep(0.25)
r=w.eval(12,'(function(){var s=[];document.querySelectorAll("#vk-root .vk.on").forEach(function(b){s.push(b.textContent.trim())});return JSON.stringify(s)})()')
print("during on:", r["result"]["result"]["value"])

time.sleep(0.6)
# lift both
w.call(13,"Input.dispatchTouchEvent",{"type":"touchEnd","touchPoints":[]})
time.sleep(0.15)
r=w.eval(14,'(function(){var s=[];document.querySelectorAll("#vk-root .vk.on").forEach(function(b){s.push(b.textContent.trim())});return JSON.stringify(s)})()')
print("after on:", r["result"]["result"]["value"])

# visual proof: hold right + attack for 1.5s, screenshot mid-hold
import subprocess
w.call(20,"Input.dispatchTouchEvent",{"type":"touchStart","touchPoints":[touch(0,114,290),touch(1,737,312)]})
time.sleep(0.8)
with open("re/gwd2/captures/verify_multitouch.png","wb") as f:
    f.write(subprocess.check_output(["adb","exec-out","screencap","-p"]))
time.sleep(0.8)
w.call(21,"Input.dispatchTouchEvent",{"type":"touchEnd","touchPoints":[]})
print("saved verify_multitouch.png")
