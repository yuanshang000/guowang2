function func()
{
   var _loc3_ = int(_global.packs.max / 30 / 60);
   var _loc2_ = int(_global.packs.max / 30 % 60);
   T.text = (_loc3_ >= 10 ? _loc3_ : "0" + _loc3_) + ":" + (_loc2_ >= 10 ? _loc2_ : "0" + _loc2_);
   Btn._visible = !_global.packs.than(0);
}
function getList()
{
   switch(_global.player.select)
   {
      case 0:
         return ["小型治疗药剂","小型魔法药剂","红宝石","木剑","练习剑","黑铁剑","新兵手套","勇士手套","新兵皮靴","勇士皮靴","新兵发型","勇士发型","新兵肩甲","勇士护肩","新兵皮甲","勇士之衣","新兵披风","勇士披风"];
      case 1:
         return ["小型治疗药剂","小型魔法药剂","红宝石","猎户弓","白银弓","精金弓","猎户肩甲","星座护肩","猎户皮甲","星座之衣","猎户手套","星座手套","猎户发型","星座发型","猎户皮靴","星座皮靴","新兵披风","勇士披风"];
      default:
   }
}
function relist()
{
   var _loc3_ = getList();
   var _loc2_ = 0;
   while(_loc3_.length > 4)
   {
      _loc2_ = random(_loc3_.length);
      _loc3_.splice(_loc2_,1);
   }
   _loc2_ = 0;
   while(_loc2_ < _loc3_.length)
   {
      _global.packslist[_loc2_] = _loc3_[_loc2_];
      _loc2_ = _loc2_ + 1;
   }
   _global.packslist[0] = "小型治疗药剂";
   _global.packslist[1] = "小型魔法药剂";
   if(_global.player.lv > 29)
   {
      var _loc4_ = ["中型治疗药剂","中型魔法药剂","红宝石","回城卷[亚丁城]"];
      _global.packslist[2] = _loc4_[random(_loc4_.length)];
   }
   _global.packslist[3] = "红宝石";
   false;
}
function getgold()
{
   if(_global.player.lv < 20)
   {
      return 100;
   }
   if(_global.player.lv < 40)
   {
      return 200;
   }
   return 300;
}
function format()
{
   var _loc3_ = 0;
   while(_loc3_ < _global.packslist.length)
   {
      var _loc4_ = _global.item["get"](_global.packslist[_loc3_]);
      this["m" + _loc3_].attachBitmap(_global.Image_List[_loc4_.ico],0);
      this["t" + _loc3_].text = _loc4_.name + "x1";
      _loc3_ = _loc3_ + 1;
   }
   m4.attachBitmap(_global.Image_List.钱袋,0);
   t4.text = "金钱+" + getgold();
}
function givefunc()
{
   var _loc2_ = 0;
   while(_loc2_ < _global.packslist.length)
   {
      _global.item.addinbag(as.config.getlose(_global.packslist[_loc2_]));
      _loc2_ = _loc2_ + 1;
   }
   _global.gold.value = getgold();
   relist();
   format();
}
var This = this;
_X = 470;
_Y = 300;
closebtn.onPress = function()
{
   removeMovieClip(This);
};
if(_global.packslist == null)
{
   _global.packslist = new Array(4);
   relist();
}
format();
