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
         This["T" + _loc2_].htmlText = _loc3_ + 1 + ".<font color=\"#" + (_global.gold.getvalue() < mon[_loc3_] ? "cccccc" : "007800") + "\">" + arr[_loc3_] + "</font><font size=\"12\" color=\"#000000\"> [价格<font color=\"#ff9900\">" + mon[_loc3_] + "</font>]</font>";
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
var id = "练级卷Lv";
var day = -1;
var arr = ["Lv.1-3 练级副本","Lv.5-7 练级副本","Lv.9-11 练级副本","Lv.15-17 练级副本","Lv.21-25 练级副本","Lv.28-31 练级副本","Lv.35-39 练级副本","Lv.43-45 练级副本","Lv.49-53 练级副本"];
var mon = [100,300,500,700,1000,1300,1600,2000,3000];
if(_global.imap.y == 3)
{
   arr = ["日常打钱副本","GM藏身所"];
   mon = [1,1];
   id = "日常Lv";
}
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
            if(_global.daythings[no] != _global.Config.root.ServerDay)
            {
               _global.daythings[no] = _global.Config.root.ServerDay;
               _global.playSound("GoldMp3");
               _global.gold.value = - mon[no];
               This.onMouseDown = null;
               This.onMouseUp = null;
               nextFrame();
               break;
            }
            _global.alert("当前副本一天只能进入一次，今天你已进过一次了！（双击关闭）");
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      keydown = false;
   }
};
