var This = this;
_global.playSound("DeathMp3");
_X = _global.Config.width / 2;
_Y = _global.Config.height / 2;
if(_global.item.maxinbag({id:"十字架"}) == 0)
{
   relifebtn.gotoAndStop(3);
   relifebtn.enabled = false;
}
relifebtn.onRollOver = function()
{
   _global.playSound("OverMp3_0");
   this.gotoAndStop(2);
};
relifebtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
relifebtn.onPress = function()
{
   _global.playSound("ClickMp3");
   this.gotoAndStop(3);
   this.enabled = false;
   _global.Config.root.rootmc.Pet._visible = true;
   _global.Config.root.rootmc.Pet.enemy = _global.Config.root.rootmc.Player;
   _global.Config.root.rootmc.CreateRelife(_global.Config.root.rootmc.Player);
   _global.item.delinbag({id:"十字架",max:1});
   _global.gameSave();
   removeMovieClip(This);
};
backbtn.onRollOver = function()
{
   _global.playSound("OverMp3_0");
   this.gotoAndStop(2);
};
backbtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
backbtn.onPress = function()
{
   _global.playSound("ClickMp3");
   var _loc3_ = _global.imap.gethome();
   while(_loc3_.length > 0)
   {
      if(_global.imap["get"](_loc3_[_loc3_.length - 1].id).home)
      {
         break;
      }
      _loc3_.pop();
   }
   _global.imap.y = Number(_loc3_[_loc3_.length - 1].y);
   _global.Config.root.createExcess(Number(_loc3_[_loc3_.length - 1].x));
   false;
   _global.Config.root.rootmc.Player.relife();
   _global.Config.root.rootmc.Player._visible = false;
   _global.Config.root.rootmc.Player.isrelife = true;
   this.gotoAndStop(3);
   this.enabled = false;
   removeMovieClip(This);
};
