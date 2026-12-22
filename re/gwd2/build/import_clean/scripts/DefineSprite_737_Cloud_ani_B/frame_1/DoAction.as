function func()
{
   if(ma._x > - ma._width)
   {
      ma._x--;
   }
   else
   {
      ma._x = _parent._parent.scene.w;
   }
   if(mb._x > - mb._width)
   {
      mb._x--;
   }
   else
   {
      mb._x = _parent._parent.scene.w;
   }
}
createEmptyMovieClip("ma",0).attachBitmap(_global.Image_List.Map3_cloud,0);
createEmptyMovieClip("mb",1).attachBitmap(_global.Image_List.Map3_cloud,0);
mb._x = ma._width + (_parent._parent.scene.w - mb._width) / 2;
