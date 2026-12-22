import subprocess, time, sys
def adb(*a):
    return subprocess.run(["adb"]+list(a), capture_output=True, text=True, timeout=30).stdout.strip()
def pid():
    return adb("shell","pidof","com.gwd2.player")
def tap(x,y):
    adb("shell","input","tap",str(x),str(y))
print("force-stop"); adb("shell","am","force-stop","com.gwd2.player"); time.sleep(1)
adb("shell","am","start","-n","com.gwd2.player/.MainActivity"); time.sleep(5)
p=pid(); print("pid",p)
adb("forward","tcp:9300","localabstract:webview_devtools_remote_"+p); time.sleep(0.5)
print("hook:", subprocess.run([sys.executable,"cdp_quick.py","@hook2.js"],capture_output=True,text=True).stdout.strip())
print("tap cloud enter"); tap(715,510)
for i in range(20):
    time.sleep(1.5)
    r=subprocess.run([sys.executable,"cdp_quick.py","JSON.stringify(window.__cc2||[])"] ,capture_output=True,text=True).stdout.strip()
    print(i, r[:300], flush=True)
    if r=='"[]"' and i>5: pass
