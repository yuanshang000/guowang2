function appsformat($bagitemid)
{
   equipico.id = $bagitemid;
   equipico.item = _global.item["get"](_global.item.bag[equipico.id].name);
   equipico.ico.attachBitmap(_global.Image_List[equipico.item.ico],0);
   equipico.gold = equipico.item.sell;
   goldT.htmlText = "鉴定花费金钱：<font color=\"#ff9900\">" + equipico.gold + "</font>";
   if(_global.gold.than(equipico.gold))
   {
      appbtn.gotoAndStop(1);
      appbtn.enabled = true;
   }
   else
   {
      appbtn.gotoAndStop(3);
      appbtn.enabled = false;
   }
}
function stoneformat($bagitemid)
{
   itemmc.id = $bagitemid;
   itemmc.fin = true;
   itemmc.ico.attachBitmap(_global.Image_List[_global.item["get"](_global.item.bag[itemmc.id].name).ico],0);
}
function appallformat()
{
   equipico.id = null;
   equipico.item = null;
   equipico.gold = 0;
   itemmc.id = null;
   itemmc.fin = false;
   equipico.ico.createEmptyMovieClip("mc",0);
   itemmc.ico.createEmptyMovieClip("mc",0);
   goldT.htmlText = "鉴定花费金钱：---";
   appbtn.gotoAndStop(3);
   appbtn.enabled = false;
}
function appyfunc()
{
   _global.playSound("GoldMp3");
   _global.item.appraisal(_global.item.bag[equipico.id],itemmc.fin);
   itemmc.fin = false;
   _global.item.reduce(itemmc.id);
   _global.gold.value = - equipico.gold;
   _global.Config.root.healthmc.Bag_mc.refresh();
   _global.gameSave();
   animc.gotoAndPlay(2);
   appbtn.gotoAndStop(3);
   appbtn.enabled = false;
}
_global.Config.app = true;
if(_global.Config.root.healthmc.Bag_mc == null)
{
   _global.Config.root.healthmc.attach("Bag_mc");
}
else
{
   _global.Config.root.healthmc.Bag_mc.refresh();
}
appallformat();
appbtn.onRollOver = function()
{
   this.gotoAndStop(2);
};
appbtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
appbtn.onPress = function()
{
   this.gotoAndStop(3);
   if(_global.Config.root.Net)
   {
      _global.Config.root.payMoneyFunc({type:"islog",callbackfunc:appyfunc});
   }
   else
   {
      appyfunc();
   }
};
