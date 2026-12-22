function closefunc()
{
   wmc.activity = true;
   _global.Config.root.rootmc.Player.action = true;
   removeMovieClip(This);
}
var This = this;
_X = 310;
_Y = 110;
closebtn._visible = true;
closebtn.onPress = function()
{
   closefunc();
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
