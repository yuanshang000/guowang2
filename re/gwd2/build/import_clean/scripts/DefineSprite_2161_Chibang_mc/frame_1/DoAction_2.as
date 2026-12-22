function weaponformat($bagitemid)
{
   equipico.id = $bagitemid;
   equipico.bagitem = _global.item.bag[equipico.id];
   equipico.item = _global.item["get"](equipico.bagitem.name);
   equipico.ico.attachBitmap(_global.Image_List[equipico.item.ico],0);
   equipico.ico._visible = true;
   equipico.gold = equipico.item.sell;
   goldT.htmlText = "花费金钱：<font color=\"#ff9900\">" + equipico.gold + "</font>";
   equipico.fin = true;
   btnformat();
}
function colorformat($bagitemid)
{
   itemico.id = $bagitemid;
   itemico.bagitem = _global.item.bag[itemico.id];
   itemico.item = _global.item["get"](itemico.bagitem.name);
   itemico.fin = true;
   itemico.ico.attachBitmap(_global.Image_List[itemico.item.ico],0);
   itemico.ico._visible = true;
   btnformat();
}
function btnformat()
{
   if(equipico.fin && itemico.fin && _global.gold.than(equipico.gold))
   {
      appbtn.gotoAndStop(1);
      appbtn.enabled = true;
   }
}
function appyfunc()
{
   _global.playSound("GoldMp3");
   equipico.fin = false;
   itemico.fin = false;
   _global.item.reduce(itemico.id);
   _global.gold.value = - equipico.gold;
   equipico.bagitem.cid = itemico.item.cid;
   _global.Config.root.healthmc.Bag_mc.refresh();
   _global.gameSave();
   equipico.ico._visible = false;
   itemico.ico._visible = false;
   appbtn.gotoAndStop(3);
   appbtn.enabled = false;
}
_global.Config.bcolor = true;
if(_global.Config.root.healthmc.Bag_mc == null)
{
   _global.Config.root.healthmc.attach("Bag_mc");
}
else
{
   _global.Config.root.healthmc.Bag_mc.refresh();
}
equipico.fin = false;
itemico.fin = false;
appbtn.gotoAndStop(3);
appbtn.enabled = false;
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
