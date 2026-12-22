var This = this;
_X = 460;
_Y = 360;
var pid = _global.mission.paymission(target);
if(pid != null)
{
   var _mc = _global.Config.root.healthmc.attach("Sumbit_mission");
   _mc.id = pid;
   _mc.wmc = target;
   _mc.target = _global.mission.getmission(pid);
   removeMovieClip(This);
}
var tno;
var talk;
_global.playSound(target.data.sound);
This.createEmptyMovieClip("icomc",0).attachBitmap(_global.Image_List[target.data.ico],0);
icomc._x = target.data.xx + (!target.data.scale ? 0 : icomc._width);
icomc._y = target.data.yy;
icomc._xscale = !target.data.scale ? 100 : -100;
tno = 0;
talk = target.data.talk;
textT.text = talk[target.data.tno][tno];
This.onPress = function()
{
   if(talk != null && tno < talk[target.data.tno].length - 1)
   {
      _global.playSound(target.data.sound);
      tno++;
      textT.text = talk[target.data.tno][tno];
   }
   else if(target.data.type == "TALK")
   {
      _global.Config.root.rootmc.Player.action = true;
      removeMovieClip(This);
   }
   else if(target.data.type == "WINDOW")
   {
      var _loc2_ = _global.Config.root.healthmc.attach(target.data.load);
      _loc2_.wmc = target;
      _loc2_.aid = target.aid;
      removeMovieClip(This);
   }
   else if(target.data.type == "MISSION")
   {
      _loc2_ = _global.Config.root.healthmc.attach("Mission_mc");
      _loc2_.target = target;
      _loc2_.wmc = target;
      _loc2_.aid = target.aid;
      removeMovieClip(This);
   }
};
if(talk == null)
{
   This.onPress();
}
