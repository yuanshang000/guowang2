exec(open("re/gwd2/scripts/cdp_multitouch.py",encoding="utf-8").read().split("# ---- multi-touch test ----")[0])
import time, subprocess
# press skill H (605,330) and check keyDown + button active, hold for effect
w.call(30,"Input.dispatchTouchEvent",{"type":"touchStart","touchPoints":[{"x":605,"y":330,"id":0,"radiusX":6,"radiusY":6,"force":1}]})
time.sleep(0.4)
r=w.eval(31,'(function(){var s=[];document.querySelectorAll("#vk-root .vk.on").forEach(function(b){s.push(b.textContent.trim())});return JSON.stringify(s)})()')
print("H active:", r["result"]["result"]["value"])
with open("re/gwd2/captures/verify_skillH.png","wb") as f:
    f.write(subprocess.check_output(["adb","exec-out","screencap","-p"]))
w.call(32,"Input.dispatchTouchEvent",{"type":"touchEnd","touchPoints":[]})
print("done")
