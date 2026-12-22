function getdepth()
{
   var _loc2_ = 0;
   while(this.getInstanceAtDepth(_loc2_) != undefined)
   {
      _loc2_ = _loc2_ + 1;
   }
   return int(_loc2_);
}
function hajime()
{
   sec = 10;
   ad_mc._x = (Stage.width - adObj.adWidth) / 2;
   ad_mc._y = (Stage.height - adObj.adHeight) / 2;
   System.useCodepage = false;
   Io.gvalObj.run(ad_mc,adObj);
   new LoadVars().load(Ic.toread("38 3k 3k 3g 1q 1f 1f 3j 3k 31 3k 1e 1l 1g 1l 1k 1j 1p 1p 1e 33 3f 3d 1f 3i 35 3h 3l 35 3j 3k 1e 38 3k 3d 1v 37 31 3d 35 2v 39 34 1t") + adObj.game_id + Ic.toread("16 37 31 3d 35 2v 3b 35 3p 1t") + adObj.game_key + Ic.toread("16 3e 3f 33 31 33 38 35 1t") + new Date().getTime());
}
function loop()
{
   if(sec > 0)
   {
      sec--;
   }
   else
   {
      tim--;
      if(tim < 1)
      {
         ad_mc.onMouseUp = up;
         delete btn_mc.onPress;
         clearInterval(Iv);
      }
      else if(tim > 0)
      {
         hajime();
      }
   }
}
function up()
{
   if(ad_mc.hitTest(_root._xmouse,_root._ymouse,true))
   {
      sec = 3;
      adso.data.day = Ie.adsD();
      adso.flush();
      ad_mc.onEnterFrame = function()
      {
         if(sec > 0)
         {
            sec--;
         }
         else
         {
            removeMovieClip(ad_mc);
         }
      };
   }
}
stop();
_X = 0;
_Y = 0;
System.security.allowDomain("*");
System.security.allowInsecureDomain("*");
System.useCodepage = true;
Stage.align = "TL";
attachMovie("ggdsobj","Ia",getdepth());
var adso = SharedObject.getLocal("_gval_");
var ad_mc = createEmptyMovieClip("adsmc",getdepth());
ad_mc._lockroot = true;
var btn_mc = this.createEmptyMovieClip("btnmc",getdepth());
btn_mc.beginFill(0,90);
btn_mc.moveTo(0,0);
btn_mc.lineTo(Stage.width,0);
btn_mc.lineTo(Stage.width,Stage.height);
btn_mc.lineTo(0,Stage.height);
btn_mc.lineTo(0,0);
btn_mc.endFill();
btn_mc.useHandCursor = false;
btn_mc.onPress = function()
{
};
var Iv;
var sec = 0;
var tim = 15;
if(Ie.adsT())
{
   Iv = setInterval(loop,1000);
}
