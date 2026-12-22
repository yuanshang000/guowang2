function refresh()
{
   musicgou._x = !_global.Config.music ? musicclose._x : musicopen._x;
   voicegou._x = !_global.Config.voice ? voiceclose._x : voiceopen._x;
   qualitygou._x = _global.Config.quality != 0 ? (_global.Config.quality != 1 ? quatilyhigh._x : quatilymedium._x) : quatilylow._x;
}
function callback(ret)
{
   if(ret)
   {
      saveNote.gotoAndPlay(2);
      // 离线/云存档：主存档回调链已包含 itembag/updata 保存，这里不再重复调用 saveBack
   }
   else
   {
      saveNote.gotoAndPlay(61);
   }
}
function func()
{
   saveBtn.enabled = _global.Setting.saveTimer == 0;
   if(saveBtn.enabled && saveBtn._currentframe == 3)
   {
      saveBtn.gotoAndStop(1);
   }
   saveBtn.T.htmlText = _global.Setting.saveTimer <= 0 ? "保存游戏" : "保存游戏 <font color=\"#ff0000\">" + int(_global.Setting.saveTimer / 30) + "</font>";
}
var This = this;
_X = 620;
_Y = 280;
closebtn.onPress = function()
{
   removeMovieClip(This);
};
dragbtn.onPress = function()
{
   This.swapDepths(_parent.getNextHighestDepth());
   startDrag(This,0);
};
dragbtn.onRelease = dragbtn.onReleaseOutside = function()
{
   stopDrag();
};
bgbtn.useHandCursor = false;
refresh();
musicopen.onPress = function()
{
   _global.Config.music = true;
   _global.newVolume(1,100);
   refresh();
};
musicclose.onPress = function()
{
   _global.Config.music = false;
   _global.newVolume(1,0);
   refresh();
};
voiceopen.onPress = function()
{
   _global.Config.voice = true;
   _global.newVolume(0,100);
   refresh();
};
voiceclose.onPress = function()
{
   _global.Config.voice = false;
   _global.newVolume(0,0);
   refresh();
};
quatilylow.onPress = function()
{
   _global.Config.quality = 0;
   _quality = "LOW";
   refresh();
};
quatilymedium.onPress = function()
{
   _global.Config.quality = 1;
   _quality = "MEDIUM";
   refresh();
};
quatilyhigh.onPress = function()
{
   _global.Config.quality = 2;
   _quality = "HIGH";
   refresh();
};
saveBtn.enabled = _global.Setting.saveTimer == 0;
saveBtn.gotoAndStop(!saveBtn.enabled ? 3 : 1);
saveBtn.onRollOver = function()
{
   _global.playSound("OverMp3_0");
};
saveBtn.onPress = function()
{
   _global.playSound("ClickMp3");
   _global.gameSave(callback);
   this.gotoAndStop(3);
   _global.Setting.saveTimer = 300;
};
