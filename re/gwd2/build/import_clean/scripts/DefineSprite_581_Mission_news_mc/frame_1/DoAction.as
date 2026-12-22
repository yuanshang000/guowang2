var This = this;
_X = 220;
_Y = 110;
closebtn.onPress = function()
{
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
var _config = target.data.mission[target.data.mno];
var _mission = _global.mission["get"](_config.id);
var _text = " 任务：<font size=\"18\" color=\"#0000ff\">" + _config.id + "</font>\n";
_text += "\n 等级：<font color=\"#990000\">" + (_mission.lv + 1) + " 以上</font>\n";
_text += "\n NPC：<font color=\"#006600\">" + _config.target + "</font>\n";
_text += "\n 介绍：\n　　<font color=\"#996600\">" + _mission.text + "</font>\n";
_text += "\n 需求：\n";
var i = 0;
while(i < _mission.need.length)
{
   if(_mission.need[i].max == 0)
   {
      _text += " 　<font size=\"9\">◆</font><font color=\"#9900cc\"> " + _config.id + "</font>\n";
   }
   else
   {
      _text += " 　<font size=\"9\">◆</font><font color=\"#9900cc\"> " + _mission.need[i].id + "　x" + _mission.need[i].max + "</font>\n";
   }
   i++;
}
_text += "\n 奖励：\n";
i = 0;
while(i < _mission.award.length)
{
   _text += " 　<font size=\"9\">◆</font><font color=\"#009900\"> " + _mission.award[i].id + "　x" + _mission.award[i].max + "</font>\n";
   i++;
}
if(_config.exp.value > 0)
{
   _text += " 　<font size=\"9\">◆</font><font color=\"#0066ff\"> 经验　+" + _config.exp.value + "</font>\n";
}
if(_config.gold.value > 0)
{
   _text += " 　<font size=\"9\">◆</font><font color=\"#ff6600\"> 金钱　+" + _config.gold.value + "</font>\n";
}
textT.text = _text;
delete _config;
delete _mission;
delete _text;
