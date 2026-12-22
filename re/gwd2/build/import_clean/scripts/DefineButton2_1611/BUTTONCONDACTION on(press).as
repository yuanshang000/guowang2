on(press){
   _global.playSound("BackMp3");
   _global.gameSave();
   _global.Config.root.islogFunc({type:"logout"});
}
