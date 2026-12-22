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
   _global.Config.root.createQuick(true,This.skill.name);
   this.gotoAndStop(1);
};
