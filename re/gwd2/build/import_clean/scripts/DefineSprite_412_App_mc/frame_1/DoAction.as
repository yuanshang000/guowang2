var This = this;
_X = 50;
_Y = 110;
closebtn.onPress = function()
{
   wmc.activity = true;
   _global.Config.app = false;
   _global.Config.lvup = false;
   if(_global.Config.root.healthmc.Bag_mc != null)
   {
      removeMovieClip(_global.Config.root.healthmc.Bag_mc);
   }
   _global.Config.root.rootmc.Player.action = true;
   removeMovieClip(This);
};
dragbtn.onPress = function()
{
   This.swapDepths(_parent.getNextHighestDepth());
   startDrag(This,0);
};
dragbtn.onRelease = dragbtn.onReleaseOutside = function()
{
   stopDrag();
};
bgbtn.useHandCursor = false;
