function func()
{
   if(this._x > 650 && _visible)
   {
      this._x -= 100;
   }
   if(g._xscale > 100)
   {
      g._xscale -= 2;
      s._xscale = s._yscale = b._xscale = b._yscale = g._yscale = g._xscale;
   }
   _visible = max > 1;
   if(savemax != max)
   {
      var _loc2_ = max.toString().split("");
      s._visible = _loc2_.length > 1;
      b._visible = _loc2_.length > 2;
      g.gotoAndStop(Number(_loc2_[_loc2_.length - 1]) + 1);
      s.gotoAndStop(Number(_loc2_[_loc2_.length - 2]) + 1);
      b.gotoAndStop(Number(_loc2_[_loc2_.length - 3]) + 1);
      savemax = max;
      sec = 60;
      g._xscale = g._yscale = s._xscale = s._yscale = b._xscale = b._yscale = 120;
      false;
   }
   if(sec > 0)
   {
      sec--;
   }
   else
   {
      _X = 950;
      max = 0;
   }
}
_X = 950;
_Y = 100;
_visible = false;
var sec = 0;
var max = 0;
var savemax = max;
