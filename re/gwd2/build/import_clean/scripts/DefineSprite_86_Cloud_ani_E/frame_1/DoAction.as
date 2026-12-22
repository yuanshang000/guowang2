function func()
{
   if(chang)
   {
      if(this._xscale < 250)
      {
         this._xscale += 0.1;
         this._yscale += 0.1;
      }
      else
      {
         chang = false;
      }
   }
   else if(this._xscale > 200)
   {
      this._xscale -= 0.1;
      this._yscale -= 0.1;
   }
   else
   {
      chang = true;
   }
}
createEmptyMovieClip("mc",0).attachBitmap(_global.Image_List.Map13_cloud,0);
mc._x = (- mc._width) / 2;
mc._y = (- mc._height) / 2;
var chang = true;
_X = _global.Config.root.rootmc.MapConfig.rect.right / 2;
_xscale = 200;
_yscale = 120;
