function refresh()
{
   dragbar._visible = target.data.mission.length > 14;
   if(dragbar._visible)
   {
      _global.item.dragbarAs(dragbar,target.data.mission.length,1,14,50,340,"pn",refresh);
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
      if(_loc3_ < target.data.mission.length && _loc3_ <= target.data.mno)
      {
         This["T" + _loc2_]._visible = true;
         This["T" + _loc2_].text = _loc3_ + 1 + "." + target.data.mission[_loc3_].id;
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
var keydown = false;
if(target.data.mission.length == 1)
{
   nextFrame();
}
else
{
   refresh();
}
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
            _global.playSound("OverMp3_0");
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
