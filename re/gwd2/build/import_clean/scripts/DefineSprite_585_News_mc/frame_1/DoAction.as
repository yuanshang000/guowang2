function missionFunc(arguments)
{
   var _loc5_ = arguments[0].toString().split(" ").join("").split(",");
   var _loc4_ = _parent.attach("Mission_news_mc");
   _loc4_._x = 220;
   _loc4_._y = 110;
   _loc4_.target = _global.mission.getmission(_loc5_[0]);
   false;
}
function foldallFunc(arguments)
{
   var _loc3_ = arguments[0].toString().split(" ").join("").split(",");
   _global.mission.FOLD = _loc3_[0] == "true";
   refresh();
   false;
}
function foldFunc(arguments)
{
   var _loc3_ = arguments[0].toString().split(" ").join("").split(",");
   _global.mission.fold(_loc3_[0],_loc3_[1] == "true");
   refresh();
   false;
}
function deleteFunc(arguments)
{
   var _loc3_ = arguments[0].toString().split(" ").join("").split(",");
   _global.mission.delmission(_loc3_[0]);
   refresh();
   false;
}
function refresh()
{
   T.htmlText = _global.mission.alltext();
   _X = 10;
   _Y = 100;
}
function func()
{
   if(_global.mission.REFRESH)
   {
      refresh();
      _global.mission.REFRESH = false;
   }
}
var This = this;
createTextField("T",0,0,0,0,0);
T.autoSize = "left";
T.multiline = true;
T.html = true;
T.textColor = 16777215;
T.selectable = false;
T.htmlText = "";
this.cacheAsBitmap = true;
this.filters = [new flash.filters.GlowFilter(0,100,3,3,10,2,false,false)];
refresh();
