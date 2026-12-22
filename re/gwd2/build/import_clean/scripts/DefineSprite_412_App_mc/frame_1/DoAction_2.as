function islog(ret)
{
   if(ret != null)
   {
      appbtn.gotoAndStop(1);
      appbtn.enabled = true;
      lvupbtn.gotoAndStop(1);
      lvupbtn.enabled = true;
   }
}
stop();
_global.Config.app = false;
appbtn.onRollOver = function()
{
   _global.playSound("OverMp3_0");
};
appbtn.onPress = function()
{
   nextFrame();
};
_global.Config.lvup = false;
lvupbtn.onRollOver = function()
{
   _global.playSound("OverMp3_0");
};
lvupbtn.onPress = function()
{
   gotoAndStop(3);
};
appbtn.gotoAndStop(3);
appbtn.enabled = false;
lvupbtn.gotoAndStop(3);
lvupbtn.enabled = false;
if(_global.Config.root.Net)
{
   _global.Config.root.payMoneyFunc({type:"islog",callbackfunc:islog});
}
else
{
   appbtn.gotoAndStop(1);
   appbtn.enabled = true;
   lvupbtn.gotoAndStop(1);
   lvupbtn.enabled = true;
}
