on(press){
   _global.playSound("BackMp3");
   _global.moreopen[_global.saveid] = 0;
   _global.Config.root.saveCodekey(null);
   _global.gameSave();
   _global.Config.root.islogFunc({type:"logout"});
}
