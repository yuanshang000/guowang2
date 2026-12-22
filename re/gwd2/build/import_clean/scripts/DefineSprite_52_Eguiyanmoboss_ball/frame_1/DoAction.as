play();
this.blendMode = 8;
var tim = 35;
var spx = (_global.Config.root.rootmc.Player._x - _parent._x) / tim;
var spy = (_global.Config.root.rootmc.Player.shadowmc._y - _parent._y) / tim;
_parent.func = function()
{
   _parent._x += spx;
   _parent._y += spy;
};
