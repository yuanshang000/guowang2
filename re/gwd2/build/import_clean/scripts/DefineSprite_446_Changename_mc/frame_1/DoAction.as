var This = this;
_X = _global.Config.width / 2;
_Y = _global.Config.height / 2;
input.text = _global.player.name;
btn.onRollOver = function()
{
   _global.playSound("OverMp3_0");
   this.gotoAndStop(2);
};
btn.onRollOut = function()
{
   this.gotoAndStop(1);
};
btn.onPress = function()
{
   _global.playSound("ClickMp3");
   _global.player.name = input.text;
   _global.Config.root.rootmc.Player.changeName();
   removeMovieClip(This);
};
