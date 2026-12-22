function func()
{
   if(_global.losepc.getvalue() > 0)
   {
      _visible = true;
      var _loc3_ = int(_global.losepc.getvalue() / 30 / 60 / 60);
      _loc3_ = _loc3_ >= 10 ? _loc3_ : "0" + _loc3_;
      var _loc5_ = int(_global.losepc.getvalue() / 30 / 60 % 60);
      _loc5_ = _loc5_ >= 10 ? _loc5_ : "0" + _loc5_;
      var _loc4_ = int(_global.losepc.getvalue() / 30 % 60);
      _loc4_ = _loc4_ >= 10 ? _loc4_ : "0" + _loc4_;
      T.text = _loc3_ + ":" + _loc5_ + ":" + _loc4_;
      if(Math.abs(_X - _parent._xmouse) < 25 && Math.abs(_Y - _parent._ymouse) < 25)
      {
         TT._visible = true;
         TT._x = _xmouse + 10;
         TT._y = _ymouse + 10;
      }
      else
      {
         TT._visible = false;
      }
      return true;
   }
   _visible = false;
   return false;
}
TT._visible = false;
_visible = false;
