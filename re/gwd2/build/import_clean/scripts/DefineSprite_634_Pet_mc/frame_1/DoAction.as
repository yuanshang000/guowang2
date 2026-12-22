function added()
{
   switch(_global.player.pet.select)
   {
      case 0:
      case 2:
         return [5,10,15,20,25][_pet.lno];
      case 1:
         return [20,40,60,80,100][_pet.lno];
      case 3:
         return [10,60,150,280,430][_pet.lno];
      default:
   }
}
function func()
{
   if(_global.player.pet.chang)
   {
      closebtn.onPress();
   }
   nameT.htmlText = "名称：<font color=\"#006600\">" + _pet.name[_pet.lno] + "</font>\n形态：<font color=\"#0000cc\">" + _type[_pet.lno] + "</font>\n等级：<font color=\"#990000\">" + (_pet.lv + 1) + "</font>";
   valueT.htmlText = "攻击力：<font color=\"#ff0000\">" + _pet.atk + "</font>\n暴击率：<font color=\"#990099\">" + _pet.thump + "</font>\n特别属性：<font color=\"#cc9900\">" + _pet.text.split("%s").join(added()) + (_pet.chang <= 0 ? "" : _pet.text0.split("%s").join(50 * _pet.lno + 50)) + "</font>";
   pcT.htmlText = "成长进度：" + (_pet.lv >= 109 ? 100 : int(_pet.exp.value / _pet.expmax * 100)) + "%";
   bar._xscale = _pet.exp.value / _pet.expmax * 100;
   bar._xscale = bar._xscale <= 100 ? bar._xscale : 100;
}
var This = this;
_X = 300;
_Y = 150;
closebtn.onPress = function()
{
   removeMovieClip(This);
};
dragbtn.onPress = function()
{
   startDrag(This,0);
};
dragbtn.onRelease = dragbtn.onReleaseOutside = function()
{
   stopDrag();
};
bgbtn.useHandCursor = false;
var _type = ["阶段 - 1","阶段 - 2","阶段 - 3","阶段 - 4","最终形态"];
var _pet = _global.player.pet["pet" + _global.player.pet.select];
if(_pet.chang == 1)
{
   _type = ["转生阶段 - 1","转生阶段 - 2","转生阶段 - 3","转生阶段 - 4","转生最终形态"];
}
ico.ico.attachBitmap(target.mc.ico(_pet.ico[_pet.lno]),0);
nameT.htmlText = "名称：<font color=\"#006600\">" + _pet.name[_pet.lno] + "</font>\n形态：<font color=\"#0000cc\">" + _type[_pet.lno] + "</font>\n等级：<font color=\"#990000\">" + (_pet.lv + 1) + "</font>";
valueT.htmlText = "攻击力：<font color=\"#ff0000\">" + _pet.atk + "</font>\n暴击率：<font color=\"#990099\">" + _pet.thump + "</font>\n特别属性：<font color=\"#cc9900\">" + _pet.text.split("%s").join(added()) + (_pet.chang <= 0 ? "" : _pet.text0.split("%s").join(50 * _pet.lno + 50)) + "</font>";
pcT.htmlText = "成长进度：" + int(_pet.exp.value / _pet.expmax * 100) + "%";
bar._xscale = _pet.exp.value / _pet.expmax * 100;
bar._xscale = bar._xscale <= 100 ? bar._xscale : 100;
