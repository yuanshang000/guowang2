function stoneformat($id)
{
   switch($id)
   {
      case "魔":
         seton[0] = true;
         m0.attachBitmap(_global.Image_List.魔,0);
         break;
      case "封":
         seton[1] = true;
         m1.attachBitmap(_global.Image_List.封,0);
         break;
      case "解":
         seton[2] = true;
         m2.attachBitmap(_global.Image_List.解,0);
   }
   if(seton[0] && seton[1] && seton[2])
   {
      delete seton;
      _global.playSound("EnterMp3");
      _global.playSound("MofengjieMp3");
      wmc.unlock = true;
      _global.Config.root.healthmc.Bag_mc.closebtn.onPress();
      _global.Config.lock = false;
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
      _global.item.addinbag(as.config.getlose("魔"));
   }
   if(seton[1])
   {
      _global.item.addinbag(as.config.getlose("封"));
   }
   if(seton[2])
   {
      _global.item.addinbag(as.config.getlose("解"));
   }
   _global.Config.root.rootmc.Player.action = true;
   removeMovieClip(This);
};
_X = _global.Config.width / 4;
_Y = _global.Config.height / 2;
_global.Config.lock = true;
if(_global.Config.root.healthmc.Bag_mc == null)
{
   _global.Config.root.healthmc.attach("Bag_mc");
}
else
{
   _global.Config.root.healthmc.Bag_mc.refresh();
}
var seton = [false,false,false];
