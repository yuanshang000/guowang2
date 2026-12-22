var This = this;
_X = 310;
_Y = 110;
closebtn.onPress = function()
{
   wmc.activity = true;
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
   _text += " 　<font size=\"9\">◆</font><font color=\"#9900cc\"> " + _mission.need[i].id + "　x" + _mission.need[i].max + "</font>\n";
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
delete _mission;
delete _text;
yesbtn.onPress = function()
{
   var _loc3_ = _global.mission["get"](_config.id).award;
   if(_loc3_.length > 0 && _global.item.full)
   {
      _global.Config.root.rootmc.bagisfull();
   }
   else
   {
      _global.playSound("GoldMp3");
      _global.playSound("EnterMp3_0");
      _global.player.exp = _config.exp.value;
      _global.gold.value = _config.gold.value;
      _config.completed = true;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _global.item.addinbag(_loc3_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      var _loc4_ = _global.mission["get"](_config.id).need;
      _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _global.item.delinbag(_loc4_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      var _loc5_ = _global.npc["get"](_config.giver);
      if(_loc5_.mno < _loc5_.mission.length - 1 && (target.npc == target.giver && _loc5_.mno == target.mno || target.npc != target.giver))
      {
         _loc5_.mno = _loc5_.mno + 1;
      }
      _global.mission.delmission(id);
      _global.Config.root.rootmc.CreateText(_global.Config.root.rootmc.Player,_global.Image_List.COMPLETE);
      _global.Config.root.rootmc.Player.attachMovie("Mission_effect","Mission_effect_mc",_global.Config.root.rootmc.Player.getNextHighestDepth());
      false;
      false;
      false;
      delete _mission;
      wmc.casefunc();
      closebtn.onPress();
   }
};
