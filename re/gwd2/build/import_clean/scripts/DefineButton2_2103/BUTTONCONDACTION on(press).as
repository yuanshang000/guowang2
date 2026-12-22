on(press){
   _global.playSound("BackMp3");
   wmc.activity = true;
   _global.Config.root.rootmc.Player.action = true;
   _global.Config.root.rootmc.Player.drawAni();
   removeMovieClip(This);
}
