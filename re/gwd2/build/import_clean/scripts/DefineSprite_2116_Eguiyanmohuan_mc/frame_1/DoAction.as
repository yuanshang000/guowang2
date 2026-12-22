function stoneformat($id)
{
   switch($id)
   {
      case "恶鬼炎魔唤(恶)":
         seton[0] = true;
         m0.attachBitmap(_global.Image_List["恶鬼炎魔唤(恶)"],0);
         break;
      case "恶鬼炎魔唤(鬼)":
         seton[1] = true;
         m1.attachBitmap(_global.Image_List["恶鬼炎魔唤(鬼)"],0);
         break;
      case "恶鬼炎魔唤(炎)":
         seton[2] = true;
         m2.attachBitmap(_global.Image_List["恶鬼炎魔唤(炎)"],0);
         break;
      case "恶鬼炎魔唤(魔)":
         seton[3] = true;
         m3.attachBitmap(_global.Image_List["恶鬼炎魔唤(魔)"],0);
         break;
      case "恶鬼炎魔唤(唤)":
         seton[4] = true;
         m4.attachBitmap(_global.Image_List["恶鬼炎魔唤(唤)"],0);
   }
   if(seton[0] && seton[1] && seton[2] && seton[3] && seton[4])
   {
      delete seton;
      _global.playSound("EnterMp3");
      _global.playSound("MofengjieMp3");
      wmc.unlock = true;
      _global.Config.root.healthmc.Bag_mc.closebtn.onPress();
      _global.Config.egymh = false;
      _global.gameSave();
      removeMovieClip(This);
   }
}
var This = this;
closebtn.onPress = function()
{
   wmc.activity = true;
   if(seton[0])
   {
      _global.item.addinbag(as.config.getlose("恶鬼炎魔唤(恶)"));
   }
   if(seton[1])
   {
      _global.item.addinbag(as.config.getlose("恶鬼炎魔唤(鬼)"));
   }
   if(seton[2])
   {
      _global.item.addinbag(as.config.getlose("恶鬼炎魔唤(炎)"));
   }
   if(seton[3])
   {
      _global.item.addinbag(as.config.getlose("恶鬼炎魔唤(魔)"));
   }
   if(seton[4])
   {
      _global.item.addinbag(as.config.getlose("恶鬼炎魔唤(唤)"));
   }
   _global.Config.root.rootmc.Player.action = true;
   removeMovieClip(This);
};
_X = _global.Config.width / 4;
_Y = _global.Config.height / 2;
_global.Config.egymh = true;
if(_global.Config.root.healthmc.Bag_mc == null)
{
   _global.Config.root.healthmc.attach("Bag_mc");
}
else
{
   _global.Config.root.healthmc.Bag_mc.refresh();
}
var seton = [false,false,false,false,false];
