removeMovieClip(MenuLibraryMc);
MenuLibraryMc.loadMovie("");
stop();
swfloader(_global.Folder + _global.player.getswf,This.createEmptyMovieClip("FigureLibraryMc",791));
swfloader(_global.Folder + "enemy.swf",This.createEmptyMovieClip("EnemyLibraryMc",792));
swfloader(_global.Folder + "horse.swf",This.createEmptyMovieClip("HorseLibraryMc",793));
This.onEnterFrame = function()
{
   FigureLibraryMc._visible = false;
   EnemyLibraryMc._visible = false;
   var _loc5_ = FigureLibraryMc.getBytesLoaded() / FigureLibraryMc.getBytesTotal() * 30;
   var _loc4_ = EnemyLibraryMc.getBytesLoaded() / EnemyLibraryMc.getBytesTotal() * 50;
   var _loc3_ = HorseLibraryMc.getBytesLoaded() / HorseLibraryMc.getBytesTotal() * 20;
   var _loc2_ = int((_loc5_ + _loc4_ + _loc3_) * 100) / 100;
   loadMc.mc.gotoAndStop(int(_loc2_) + 1);
   loadMc.pcT.text = _loc2_ + "%";
   if(_loc2_ >= 100)
   {
      delete This.onEnterFrame;
      removeMovieClip(FigureLibraryMc);
      removeMovieClip(EnemyLibraryMc);
      removeMovieClip(HorseLibraryMc);
      ifzuobiFunc();
      _global.bridge.getData(This,loadUpdata,false,7);
   }
};
