on(press, keyPress "p"){
   removeMovieClip(This.Hand_mc);
   if(_global.Config.root.maskmc.act)
   {
      attach("Setting_mc");
   }
}
