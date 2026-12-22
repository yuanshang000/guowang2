on(press, keyPress "b"){
   if(_global.Config.root.NewNote != undefined)
   {
      _global.Config.root.maskmc.act = true;
      removeMovieClip(_global.Config.root.NewNote);
   }
   if(_global.Config.root.maskmc.act)
   {
      attach("Bag_mc");
   }
}
