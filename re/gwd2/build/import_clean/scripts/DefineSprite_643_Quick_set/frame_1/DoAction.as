var This = this;
_X = 470;
_Y = 300;
bg.useHandCursor = false;
bg.onPress = function()
{
};
if(skill)
{
   var a = ["H","U","I","O","L"];
   var i = 0;
   while(i < 5)
   {
      This["t" + i].text = a[i];
      This["m" + i].id = i;
      This["m" + i].ico.attachBitmap(_global.Image_List[_global.skill["get"](_global.player.select)[_global.player.quick["skill" + i]].ico],0);
      This["m" + i].onRollOver = function()
      {
         this.gotoAndStop(2);
      };
      This["m" + i].onRollOut = function()
      {
         this.gotoAndStop(1);
      };
      This["m" + i].onPress = function()
      {
         _global.player.quick["skill" + this.id] = name;
         _global.Config.root.healthmc["skill" + this.id].enabled = true;
         _global.Config.root.healthmc.icorefresh();
         removeMovieClip(This);
      };
      i++;
   }
}
else
{
   var i = 0;
   while(i < 5)
   {
      This["t" + i].text = i + 1;
      This["m" + i].id = i;
      This["m" + i].ico.attachBitmap(_global.Image_List[_global.item["get"](_global.item.bag[_global.player.quick["tool" + i]].name).ico],0);
      This["m" + i].onRollOver = function()
      {
         this.gotoAndStop(2);
      };
      This["m" + i].onRollOut = function()
      {
         this.gotoAndStop(1);
      };
      This["m" + i].onPress = function()
      {
         _global.player.quick["tool" + this.id] = name;
         _global.Config.root.healthmc.icorefresh();
         removeMovieClip(This);
      };
      i++;
   }
}
