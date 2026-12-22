_parent.tim = 60;
_parent.func = function()
{
   if(_xscale < 100)
   {
      _xscale = _xscale + 10;
      _yscale = _xscale;
   }
   else if(_parent.tim > 0)
   {
      _parent.tim = _parent.tim - 1;
   }
   else if(_parent._alpha > 0)
   {
      _parent._alpha -= 20;
   }
   else
   {
      _parent.remove = true;
   }
};
