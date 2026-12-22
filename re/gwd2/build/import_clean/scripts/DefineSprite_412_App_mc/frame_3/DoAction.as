function lvupformat($bagitem)
{
   equipmc.fin = true;
   equipmc.item = $bagitem;
   equipmc.need = _global.imap.y != 3 ? as.config.itemlvup("lv" + (equipmc.item.glow + 1)) : as.config.mojieitemlvup("lv" + (equipmc.item.glow + 1));
   equipmc.gold = equipmc.need.gold;
   equipmc.ico.attachBitmap(_global.Image_List[_global.item["get"](equipmc.item.name).ico],0);
   pcT.htmlText = "成功率:\n<font color=\"#990000\">" + equipmc.need.pc + "%</font>";
   listT.htmlText = "";
   var _loc2_ = 0;
   var _loc3_ = 0;
   while(_loc2_ < equipmc.need.need.length)
   {
      _loc3_ = _global.item.maxinbag(equipmc.need.need[_loc2_]);
      if(_loc3_ < equipmc.need.need[_loc2_].max)
      {
         listT.htmlText += "<font color=\"#999999\">" + equipmc.need.need[_loc2_].id + " x" + equipmc.need.need[_loc2_].max + "</font>　<font color=\"#009900\">( " + _loc3_ + " )</font>\n";
         equipmc.fin = false;
      }
      else
      {
         listT.htmlText += equipmc.need.need[_loc2_].id + " x" + equipmc.need.need[_loc2_].max + "　<font color=\"#009900\">( " + _loc3_ + " )</font>\n";
      }
      _loc2_ = _loc2_ + 1;
   }
   goldT.htmlText = "鉴定花费金钱：<font color=\"#ff9900\">" + equipmc.gold + "</font>";
   if(_global.gold.than(equipmc.gold) && equipmc.fin && !equipmc.item.unknow)
   {
      lvupbtn.gotoAndStop(1);
      lvupbtn.enabled = true;
   }
   else
   {
      lvupbtn.gotoAndStop(3);
      lvupbtn.enabled = false;
   }
}
function lvupallformat()
{
   equipmc.item = null;
   equipmc.need = null;
   equipmc.gold = 0;
   equipmc.fin = false;
   equipmc.ico.createEmptyMovieClip("mc",0);
   pcT.htmlText = "成功率:\n<font color=\"#990000\">0%</font>";
   listT.htmlText = "";
   goldT.htmlText = "鉴定花费金钱：---";
   lvupbtn.gotoAndStop(3);
   lvupbtn.enabled = false;
}
function addStone($data)
{
   if(Stone.length < 5)
   {
      This["stone" + Stone.length].createEmptyMovieClip("mc",0).attachBitmap(_global.Image_List.魔石,0);
      Stone.push($data);
   }
   pcT.htmlText = "成功率:\n<font color=\"#990000\">" + (equipmc.need.pc + Stone.length * 16) + "%</font>";
}
function appyfuncx()
{
   _global.playSound("GoldMp3");
   var _loc4_ = _global.imap.y != 3 ? 0 : 2;
   animc.fin = false;
   var _loc2_ = 0;
   while(_loc2_ < Stone.length)
   {
      _global.item.reduce(Stone[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   _loc2_ = 0;
   while(_loc2_ < 6)
   {
      removeMovieClip(This["stone" + _loc2_].mc);
      _loc2_ = _loc2_ + 1;
   }
   var _loc5_ = Stone.length * 16 + equipmc.need.pc;
   Stone = [];
   if(isNaN(equipmc.item.md))
   {
      equipmc.item.md = _global.imap.SITE[1];
   }
   if(equipmc.item.glow < 10 && Math.random() * 100 < _loc5_)
   {
      _global.item.lvupequip(equipmc.item,equipmc.item.glow + 1,_loc4_);
      animc.fin = true;
      animc.gotoAndPlay(2);
   }
   else if(equipmc.item.glow > 0)
   {
      _global.item.lvupequip(equipmc.item,equipmc.item.glow - 1,_loc4_);
      animc.gotoAndPlay(85);
   }
   else
   {
      animc.gotoAndPlay(85);
   }
   var _loc3_ = 0;
   while(_loc3_ < equipmc.need.need.length)
   {
      _global.item.delinbag(equipmc.need.need[_loc3_]);
      _loc3_ = _loc3_ + 1;
   }
   _global.gold.value = - equipmc.gold;
   _global.Config.root.rootmc.Player.front.weapon.filters = [new GlowFilter(16763904,100,3 + _global.item.bag[_global.player.equip.weapon].lv,3 + _global.item.bag[_global.player.equip.weapon].lv,3,3,false,false)];
   lvupbtn.gotoAndStop(3);
   lvupbtn.enabled = false;
   _global.Config.root.healthmc.Bag_mc.refresh();
   _global.gameSave();
}
_global.Config.lvup = true;
if(_global.Config.root.healthmc.Bag_mc == null)
{
   _global.Config.root.healthmc.attach("Bag_mc");
}
else
{
   _global.Config.root.healthmc.Bag_mc.refresh();
}
lvupallformat();
lvupbtn.onRollOver = function()
{
   this.gotoAndStop(2);
};
lvupbtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
lvupbtn.onPress = function()
{
   this.gotoAndStop(3);
   if(_global.Config.root.Net)
   {
      _global.Config.root.payMoneyFunc({type:"islog",callbackfunc:appyfuncx});
   }
   else
   {
      appyfuncx();
   }
};
var Stone = [];
