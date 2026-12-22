var _map = _global.imap["get"](arr[no].id);
var _text = " 传送地点：<font size=\"18\" color=\"#0000ff\">" + _map.name + "</font>\n";
_text += "\n 传送等级：<font color=\"#990000\">" + (_map.send.lv + 1) + " 以上</font>\n";
if(_global.player.lv < _map.send.lv)
{
   yesbtn.enabled = false;
}
_text += "\n 传送价格：<font color=\"#006600\">" + _map.send.gold.value + "</font>\n";
if(!_global.gold.than(_map.send.gold.value))
{
   yesbtn.enabled = false;
}
_text += "\n 传送需求：\n";
var i = 0;
while(i < _map.send.item.length)
{
   _text += " 　<font size=\"9\">◆</font><font color=\"#9900cc\"> " + _map.send.item[i].id + "　x" + _map.send.item[i].max + "</font>\n";
   if(_global.item.maxinbag({id:_map.send.item[i].id}) < _map.send.item[i].max)
   {
      yesbtn.enabled = false;
   }
   i++;
}
_text += "\n 地点介绍：\n　　<font color=\"#996600\">" + _map.text + "</font>\n";
textT.text = _text;
delete _text;
yesbtn._alpha = !yesbtn.enabled ? 30 : 100;
yesbtn.onPress = function()
{
   _global.playSound("GoldMp3");
   _global.gold.value = - _map.send.gold.value;
   var _loc2_ = 0;
   while(_loc2_ < _map.send.item.length)
   {
      _global.item.delinbag(_map.send.item[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   if(arr[no].y == 3)
   {
      _global.Config.root.createSend(arr[no].y,arr[no].x,"Send_mojie");
   }
   else
   {
      _global.Config.root.createSend(arr[no].y,arr[no].x);
   }
   closebtn.onPress();
};
nobtn.onRelease = function()
{
   prevFrame();
};
