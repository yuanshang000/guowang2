function refresh()
{
   dragbar._visible = arr.length > 14;
   if(dragbar._visible)
   {
      _global.item.dragbarAs(dragbar,arr.length,1,14,50,340,"pn",refresh);
   }
   else
   {
      pn = 0;
   }
   var _loc3_ = 0;
   var _loc2_ = 0;
   while(_loc2_ < 14)
   {
      This["T" + _loc2_].background = true;
      This["T" + _loc2_]._visible = false;
      This["T" + _loc2_].html = true;
      _loc3_ = pn + _loc2_;
      if(_loc3_ < arr.length)
      {
         This["T" + _loc2_]._visible = true;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function dater($value)
{
   var _loc1_ = int($value / 30 / 60 / 60);
   _loc1_ = _loc1_ >= 10 ? _loc1_ : "0" + _loc1_;
   var _loc3_ = int($value / 30 / 60 % 60);
   _loc3_ = _loc3_ >= 10 ? _loc3_ : "0" + _loc3_;
   var _loc2_ = int($value / 30 % 60);
   _loc2_ = _loc2_ >= 10 ? _loc2_ : "0" + _loc2_;
   return _loc1_ + ":" + _loc3_ + ":" + _loc2_;
}
function func()
{
   var _loc2_ = 0;
   while(_loc2_ < 14)
   {
      if(This["T" + _loc2_]._visible && _xmouse > This["T" + _loc2_]._x && _xmouse < This["T" + _loc2_]._x + This["T" + _loc2_]._width && _ymouse > This["T" + _loc2_]._y && _ymouse < This["T" + _loc2_]._y + This["T" + _loc2_]._height)
      {
         This["T" + _loc2_].backgroundColor = 16768443;
      }
      else
      {
         This["T" + _loc2_].backgroundColor = 16777215;
      }
      if(isNaN(_global.imap["get"]("map_2_" + (pn + _loc2_)).cd))
      {
         _global.imap["get"]("map_2_" + (pn + _loc2_)).cd = 0;
      }
      This["T" + _loc2_].htmlText = pn + _loc2_ + 1 + ".<font color=\"#" + (_global.gold.getvalue() < mon[pn + _loc2_] ? "cccccc" : "007800") + "\">" + arr[pn + _loc2_] + "</font><font size=\"12\"> <font color=\"#ff9900\">$" + mon[pn + _loc2_] + "</font> " + (_global.imap["get"]("map_2_" + (pn + _loc2_)).cd <= 0 ? "</font>" : "<font color=\"#9900ff\">冷却[<font color=\"#0066ff\">" + dater(_global.imap["get"]("map_2_" + (pn + _loc2_)).cd) + "</font>]</font></font>");
      _loc2_ = _loc2_ + 1;
   }
}
stop();
var pn = 0;
var no = 0;
var keydown = false;
var arr = ["霸王角龙副本","海妖巫后副本","金刚狼副本","哥布林法师副本","霸王雪魔副本","节日大掉宝"];
var mon = [1000,2000,3000,4000,5000,6000];
refresh();
This.onMouseDown = function()
{
   keydown = true;
};
This.onMouseUp = function()
{
   if(keydown)
   {
      var _loc2_ = 0;
      while(_loc2_ < 14)
      {
         if(_global.gold.getvalue() >= mon[pn + _loc2_] && This["T" + _loc2_]._visible && _xmouse > This["T" + _loc2_]._x && _xmouse < This["T" + _loc2_]._x + This["T" + _loc2_]._width && _ymouse > This["T" + _loc2_]._y && _ymouse < This["T" + _loc2_]._y + This["T" + _loc2_]._height)
         {
            no = pn + _loc2_;
            This.onMouseDown = null;
            This.onMouseUp = null;
            nextFrame();
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      keydown = false;
   }
};
