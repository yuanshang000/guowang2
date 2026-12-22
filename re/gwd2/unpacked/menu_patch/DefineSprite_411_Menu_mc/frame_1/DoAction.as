function islog(ret)
{
   if(ret)
   {
      _global.stopSound("MenuMp3");
      nextFrame();
   }
}
stop();
B0._visible = false;
B1._visible = false;
B2._visible = false;
logoutBtn._visible = false;
noteMc.onPress = function()
{
   B0._visible = true;
   B1._visible = true;
   B2._visible = true;
   logoutBtn._visible = true;
   noteMc._visible = false;
};
logoutBtn._alpha = 50;
logoutBtn.enabled = false;
noteMc.onPress();
_global.playSound("MenuMp3");
