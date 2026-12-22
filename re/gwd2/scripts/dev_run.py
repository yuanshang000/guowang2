import subprocess, time, sys
CAP="D:/6/guowang2/re/gwd2/captures/"
def adb(*a):
    return subprocess.run(["adb"]+list(a), capture_output=True, text=True, timeout=30).stdout.strip()
def shot(name):
    subprocess.run(["adb","exec-out","screencap","-p"], stdout=open(CAP+name,"wb"), timeout=30)
def tap(x,y):
    adb("shell","input","tap",str(x),str(y))
adb("shell","am","force-stop","com.gwd2.player"); time.sleep(1)
adb("shell","am","start","-n","com.gwd2.player/.MainActivity"); time.sleep(5)
shot("fin_00_overlay.png")
tap(715,510); time.sleep(8); shot("fin_01_ann.png")
tap(843,680); time.sleep(2.5); shot("fin_02_title.png")
tap(800,300); time.sleep(2.5); shot("fin_03_menu.png")
tap(820,425); time.sleep(2.5); shot("fin_04_slots.png")
tap(460,600); time.sleep(1.5); shot("fin_05_dialog.png")
tap(765,382); time.sleep(4); shot("fin_06_game.png")
print("pid", adb("shell","pidof","com.gwd2.player"))
