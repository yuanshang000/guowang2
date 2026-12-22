on(press){
   _global.playSound("BackMp3");
   wmc.activity = true;
   _global.Config.root.rootmc.Player.action = true;
   removeMovieClip(This);
}
