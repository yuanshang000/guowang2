var This = this;
closebtn.onRollOver = function()
{
   _global.playSound("OverMp3_0");
   this.gotoAndStop(2);
};
closebtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
closebtn.onPress = function()
{
   stopAllSounds();
   _global.imap["get"]("map_3_33").cd = 324000;
   _global.playSound("BigBossBgmMp3");
   _global.Config.root.rootmc.Player.action = true;
   _global.Config.root.rootmc.Pet.action = true;
   this.gotoAndStop(3);
   this.enabled = false;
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
   stopAllSounds();
   _global.imap["get"]("map_3_33").cd = 324000;
   _global.playSound("ClickMp3");
   _global.Config.root.createExcess(13);
   _global.Config.root.rootmc.Player.relife();
   _global.Config.root.rootmc.Player.isrelife = true;
   this.gotoAndStop(3);
   this.enabled = false;
   removeMovieClip(This);
};
stop();
