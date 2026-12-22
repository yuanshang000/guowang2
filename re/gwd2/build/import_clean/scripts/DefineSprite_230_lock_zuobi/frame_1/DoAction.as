stop();
backbtn.onPress = function()
{
   if(Key.isDown(192))
   {
      nextFrame();
   }
   else
   {
      _global.Config.root.lock_back = true;
      _global.Config.root.ifzuobiFunc();
   }
};
