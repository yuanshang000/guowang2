function func()
{
   if(tim > 0)
   {
      tim--;
   }
   else if(this._alpha > 0)
   {
      this._alpha -= 25;
   }
   else
   {
      this.remove = true;
   }
   this._x += _xscale / Math.abs(_xscale) * 15;
}
this.data.atk *= this.skill.lvmin * this.skill.beishu + 1;
var tim = 60;
stop();
