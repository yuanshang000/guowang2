function func()
{
   j++;
   if(j == 40)
   {
      _xscale = -100;
      _X = 940;
      _global.Config.root.rootmc.JumpMap(this.mapid);
   }
   i = 0;
   while(i < arr.length)
   {
      if(arr[i].func == undefined)
      {
         arr.splice(i,1);
         i--;
      }
      else
      {
         arr[i].func();
      }
      i++;
   }
   if(arr.length == 0)
   {
      removeMovieClip(this);
   }
}
var bg = new flash.display.BitmapData(47,600,false,4278190080);
var arr = new Array();
var mc;
var i = 0;
while(i < 10)
{
   mc = createEmptyMovieClip("m" + i,i);
   mc._alpha = 0;
   mc.attachBitmap(bg,0);
   mc._x = 47 + 94 * i;
   mc.tim = i;
   mc.wait = 30;
   mc.chang = false;
   mc.func = function()
   {
      if(this.tim > 0)
      {
         this.tim = this.tim - 1;
      }
      else if(this.chang)
      {
         if(this._alpha > 0)
         {
            this._alpha -= 10;
         }
         else
         {
            removeMovieClip(this);
         }
      }
      else if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else if(this.wait > 0)
      {
         this.wait = this.wait - 1;
      }
      else
      {
         this.chang = true;
      }
   };
   arr.push(mc);
   i++;
}
i = 0;
while(i < 10)
{
   mc = createEmptyMovieClip("m" + (10 + i),10 + i);
   mc._alpha = 0;
   mc.attachBitmap(bg,0);
   mc._x = 94 * i;
   mc.tim = 2 + i;
   mc.wait = 30;
   mc.chang = false;
   mc.func = function()
   {
      if(this.tim > 0)
      {
         this.tim = this.tim - 1;
      }
      else if(this.chang)
      {
         if(this._alpha > 0)
         {
            this._alpha -= 10;
         }
         else
         {
            removeMovieClip(this);
         }
      }
      else if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else if(this.wait > 0)
      {
         this.wait = this.wait - 1;
      }
      else
      {
         this.chang = true;
      }
   };
   arr.push(mc);
   i++;
}
var j = 0;
stop();
