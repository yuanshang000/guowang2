on(press){
   if(_global.item.full)
   {
      _global.Config.root.rootmc.bagisfull();
   }
   else
   {
      _global.playSound("ClickMp3");
      _global.playSound("GoldMp3");
      givefunc();
      _global.packs.array = [3000,3000,3000];
      Btn._visible = false;
   }
}
