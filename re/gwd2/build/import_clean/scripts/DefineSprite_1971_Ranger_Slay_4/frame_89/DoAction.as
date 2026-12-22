function func()
{
   if(_currentframe < 116 && _currentframe % 3 == 0)
   {
      _global.Config.root.rootmc.hitFunc({target:this,same:false,width:1000,height:50,both:false,movex:_xscale / Math.abs(_xscale) * 15,fly:false,high:10,spx:_xscale / Math.abs(_xscale) * 15,hit:false,audio:"HitMp3_" + random(3),effect:"Hit_mc_0"});
   }
}
this.data.atk *= this.skill.lvmin * this.skill.beishu + 1;
