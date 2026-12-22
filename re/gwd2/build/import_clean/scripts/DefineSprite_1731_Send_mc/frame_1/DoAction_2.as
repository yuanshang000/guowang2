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
      _loc3_ = pn + _loc2_;
      if(_loc3_ < arr.length)
      {
         This["T" + _loc2_]._visible = true;
         This["T" + _loc2_].text = _loc3_ + 1 + "." + _global.imap["get"](arr[_loc3_].id).name;
      }
      _loc2_ = _loc2_ + 1;
   }
   false;
   false;
}
function func()
{
   var _loc1_ = 0;
   while(_loc1_ < 14)
   {
      if(This["T" + _loc1_]._visible && _xmouse > This["T" + _loc1_]._x && _xmouse < This["T" + _loc1_]._x + This["T" + _loc1_]._width && _ymouse > This["T" + _loc1_]._y && _ymouse < This["T" + _loc1_]._y + This["T" + _loc1_]._height)
      {
         This["T" + _loc1_].backgroundColor = 16764006;
      }
      else
      {
         This["T" + _loc1_].backgroundColor = 16777215;
      }
      _loc1_ = _loc1_ + 1;
   }
}
stop();
var pn = 0;
var no = 0;
var arr = _global.imap.getsend(wmc.data.send);
refresh();
var keydown = false;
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
         if(This["T" + _loc2_]._visible && _xmouse > This["T" + _loc2_]._x && _xmouse < This["T" + _loc2_]._x + This["T" + _loc2_]._width && _ymouse > This["T" + _loc2_]._y && _ymouse < This["T" + _loc2_]._y + This["T" + _loc2_]._height)
         {
            no = pn + _loc2_;
            This.onMouseDown = null;
            This.onMouseUp = null;
            _global.playSound("OverMp3_0");
            nextFrame();
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      keydown = false;
   }
};
