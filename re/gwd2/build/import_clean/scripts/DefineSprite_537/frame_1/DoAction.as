function func()
{
   if(_global.packs.than(0))
   {
      var _loc3_ = int(_global.packs.max / 30 / 60);
      var _loc2_ = int(_global.packs.max / 30 % 60);
      T.text = (_loc3_ >= 10 ? _loc3_ : "0" + _loc3_) + ":" + (_loc2_ >= 10 ? _loc2_ : "0" + _loc2_);
      gotoAndStop(1);
   }
   else
   {
      T.text = "点击领取";
      gotoAndStop(2);
   }
   if(_global.player.lv >= 49)
   {
      delete func;
      gotoAndStop(3);
   }
}
