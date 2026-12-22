function DrawBarFunc()
{
   barNum = target.data.hp / MAX;
   barT.text = barNum <= 1 ? "" : "x" + int(barNum + 1);
   cid = color.length - Math.ceil(barNum % color.length);
   if(int(barNum) > 0)
   {
      var _loc1_ = cid != color.length - 1 ? cid + 1 : 0;
      bar.bgbmd = new flash.display.BitmapData(WIDTH,HEIGHT,false,Number("0xff" + color[_loc1_]));
      bar.botom.attachBitmap(bar.bgbmd,1,"always",true);
   }
   else if(bar.botom)
   {
      bar.bgbmd.dispose();
      delete bar.bgbmd;
      removeMovieClip(bar.botom);
   }
   bar.topbmd = new flash.display.BitmapData(WIDTH,HEIGHT,false,Number("0xff" + color[cid]));
   bar.toop.attachBitmap(bar.topbmd,1,"always",true);
   bar.toop._xscale = target.data.hp % MAX / MAX * 100;
   bar.centerbmd = new flash.display.BitmapData(WIDTH,HEIGHT,true,Number("0x66" + color[cid]));
   bar.center.attachBitmap(bar.centerbmd,1,"always",true);
   if(bar.center._xscale < bar.toop._xscale)
   {
      bar.center._xscale = bar.toop._xscale;
   }
}
function thisRemove()
{
   ico.icobmd.dispose();
   bar.toopbmd.dispose();
   bar.centerbmd.dispose();
   for(var _loc2_ in bar)
   {
      removeMovieClip(bar[_loc2_]);
      delete bar[_loc2_];
   }
   for(_loc2_ in this)
   {
      delete this[_loc2_];
   }
   delete ico.icobmd;
   removeMovieClip(this);
}
function func()
{
   if(Ico && target._visible)
   {
      ico.attachBitmap(target.mc.ico(target.ico),0);
      Ico = false;
   }
   if(target.data.hp > 0)
   {
      if(oldhp != target.data.hp)
      {
         DrawBarFunc();
         oldhp = target.data.hp;
      }
      if(bar.center._xscale > bar.toop._xscale)
      {
         bar.center._xscale -= 0.2;
      }
   }
   else
   {
      thisRemove();
   }
}
var WIDTH = 520;
var HEIGHT = 22;
var Ico = true;
var MAX = 5000;
nameT.text = "BOSS　等级." + (target.lv + 1) + "　" + target.name;
var barNum = target.data.hp / MAX;
barT.text = barNum <= 1 ? "" : "x" + int(barNum + 1);
var color = ["ff0000","009900","0066ff","9933ff","99cc00","ff9900","ffff00"];
var cid = color.length - Math.ceil(barNum % color.length);
var oldhp = target.data.hp;
bar.createEmptyMovieClip("botom",0);
bar.createEmptyMovieClip("center",1);
bar.createEmptyMovieClip("toop",2);
DrawBarFunc();
bar.center._xscale = bar.toop._xscale;
