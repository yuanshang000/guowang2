on(press){
   _global.playSound("BackMp3");
   _global.Config.root.createSend(3,0,"Send_mojie");
   _global.item.delinbag({id:"魔界船票",max:1});
   removeMovieClip(This);
}
