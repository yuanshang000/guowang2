var _mc;
var i = 0;
while(i < _global.Config.root.rootmc.MapCOM.length)
{
   if(_global.Config.root.rootmc.MapCOM[i].team != this.target.team && _global.Config.root.rootmc.MapCOM[i].act && !_global.Config.root.rootmc.MapCOM[i].sleep)
   {
      _mc = _global.Config.root.rootmc.CreateSlay("Ranger_Slay_3x",_global.Config.root.rootmc.MapCOM[i]);
      _mc.data.atk = this.target.data.getvalue("atk");
      _mc.data.thump = this.target.data.getvalue("thump");
      _mc.team = this.target.team;
      _mc.skill = this.skill;
   }
   i++;
}
stop();
this.remove = true;
