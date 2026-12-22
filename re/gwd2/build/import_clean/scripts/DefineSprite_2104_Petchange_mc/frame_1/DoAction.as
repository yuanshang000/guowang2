var This = this;
if(_global.player.lv < 69 || _global.player.pet["pet" + _global.player.pet.select].chang > 0)
{
   wmc.activity = true;
   _global.Config.root.rootmc.Player.action = true;
   removeMovieClip(This);
}
