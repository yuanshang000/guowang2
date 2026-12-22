function func()
{
   if(tim > 0)
   {
      tim--;
      if(tim % 5 == 0)
      {
         _global.Config.root.rootmc.hitFunc({target:this,same:false,width:200,height:20,both:false,movex:_xscale / Math.abs(_xscale) * 15,fly:false,high:10,spx:_xscale / Math.abs(_xscale) * 5,hit:false,audio:"HitMp3_" + random(3),effect:"Hit_mc_0"});
      }
   }
   else if(this._alpha > 0)
   {
      this._alpha -= 25;
   }
   else
   {
      this.remove = true;
   }
   this._x += _xscale / Math.abs(_xscale) * 20;
}
this.data.atk *= this.skill.lvmin * this.skill.beishu + 1;
var tim = 60;
stop();
