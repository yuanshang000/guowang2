import subprocess, time, sys
CAP="D:/6/guowang2/re/gwd2/captures/"
SCR="D:/6/guowang2/re/gwd2/scripts/"
def adb(*a):
    return subprocess.run(["adb"]+list(a), capture_output=True, text=True, timeout=30).stdout.strip()
def shot(name):
    subprocess.run(["adb","exec-out","screencap","-p"], stdout=open(CAP+name,"wb"), timeout=30)
def tap(x,y):
    adb("shell","input","tap",str(x),str(y))
def cdp(expr):
    return subprocess.run([sys.executable, SCR+"cdp_quick.py", expr], capture_output=True, text=True, timeout=30).stdout.strip()
adb("shell","am","force-stop","com.gwd2.player"); time.sleep(1)
adb("shell","am","start","-n","com.gwd2.player/.MainActivity"); time.sleep(5)
p=adb("shell","pidof","com.gwd2.player")
print("pid",p)
adb("forward","tcp:9300","localabstract:webview_devtools_remote_"+p); time.sleep(0.5)
print("hook:", cdp("@hook2.js"))
tap(715,510); time.sleep(8)
tap(843,680); time.sleep(2.5)
tap(800,300); time.sleep(2.5)
tap(820,425); time.sleep(2.5)
tap(460,600); time.sleep(1.5)
tap(765,382); time.sleep(4)
shot("sav_00_ingame.png")
print("cc:", cdp("JSON.stringify(window.__cc2)"))
print("keyp:", cdp("@keyp.js"))
time.sleep(2)
shot("sav_01_setting.png")
print("cc2:", cdp("JSON.stringify(window.__cc2)"))
