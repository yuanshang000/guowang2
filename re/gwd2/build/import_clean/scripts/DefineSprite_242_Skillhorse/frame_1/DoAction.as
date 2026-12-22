var This = this;
keybtn.onRollOver = function()
{
   this.gotoAndStop(2);
};
keybtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
keybtn.onPress = function()
{
   _global.player.quick.horse = This.name;
   _global.Config.root.healthmc.icorefresh();
   this.gotoAndStop(1);
};
