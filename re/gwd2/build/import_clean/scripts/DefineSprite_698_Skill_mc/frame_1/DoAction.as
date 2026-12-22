function skillfunc($name)
{
   switch($name)
   {
      case "强身健体":
         if(_global.player.select == 0)
         {
            _global.player.hp = 20;
            _global.player.hpmax = 20;
         }
         else if(_global.player.select == 1)
         {
            _global.player.hp = 15;
            _global.player.hpmax = 15;
         }
         _global.Config.root.hpMax();
         break;
      case "迅捷之术":
         _global.player.speed = _global.player.select != 0 ? 2 : 1;
         break;
      case "剑术大师":
      case "箭术大师":
         _global.player.atk = 10;
         break;
      case "小强之体":
         _global.player.rhp = 1;
         _global.player.rmp = 1;
   }
}
function refresh()
{
   eA._visible = false;
   eB._visible = false;
   spT.text = "当前悟性点：" + _global.place.max;
   var _loc3_ = null;
   var _loc6_ = 0;
   var _loc5_ = new Array();
   if(horse)
   {
      _loc5_ = _global.horselist;
   }
   else
   {
      for(var _loc9_ in skill)
      {
         if(skill[_loc9_].type == type)
         {
            _loc5_.push({name:_loc9_,value:skill[_loc9_]});
         }
         if(_global.place.than(skill[_loc9_].sell) && _global.player.lv >= skill[_loc9_].lv && skill[_loc9_].lvmin < skill[_loc9_].lvmax)
         {
            if(skill[_loc9_].type)
            {
               eA._visible = true;
            }
            else
            {
               eB._visible = true;
            }
         }
      }
      _loc5_.reverse();
   }
   pagemax = int((_loc5_.length - 1) / 5);
   page = page <= pagemax ? page : pagemax;
   var _loc4_ = 0;
   while(_loc4_ < 5)
   {
      if(This["mc_" + _loc4_] != null)
      {
         removeMovieClip(This["mc_" + _loc4_]);
      }
      _loc6_ = page * 5 + _loc4_;
      if(_loc6_ < _loc5_.length)
      {
         _loc3_ = This.attachMovie(!horse ? "Skillmenu" : "Skillhorse","mc_" + _loc4_,_loc4_);
         _loc3_._x = 30;
         _loc3_._y = 120 + _loc4_ * 70;
         if(horse)
         {
            _loc3_.name = _loc5_[_loc6_];
            _loc3_.item = _global.item["get"](_loc3_.name);
            _loc3_.ico.ico.attachBitmap(_global.Image_List[_loc3_.name],0);
            _loc3_.textT.htmlText = "<font size=\"16\" color=\"#009900\" >" + _loc3_.name + "</font>" + (_global.horselv >= _global.item["get"](_loc3_.name).lv ? "" : "　　<font size=\"12\" color=\"#ff0000\" >对不起！你的骑术等级低于需求等级，不能使用！</font>") + "\n<font size=\"12\" color=\"#000000\" >" + _loc3_.item.text + "</font>";
            _loc3_.keybtn.enabled = _global.horselv >= _global.item["get"](_loc3_.name).lv;
            _loc3_.keybtn.gotoAndStop(!_loc3_.keybtn.enabled ? 3 : 1);
         }
         else
         {
            _loc3_.name = _loc5_[_loc6_].name;
            _loc3_.skill = _loc5_[_loc6_].value;
            _loc3_.keybtn.enabled = _loc3_.skill.study && _loc3_.skill.type && _loc3_.skill.load != null;
            _loc3_.keybtn.gotoAndStop(!_loc3_.keybtn.enabled ? 3 : 1);
            _loc3_.ico.ico.attachBitmap(_global.Image_List[_loc3_.skill.ico],0);
            _loc3_.textT.htmlText = "<font size=\"16\" color=\"#009900\" >" + _loc3_.skill.name + "</font> <font size=\"13\" color=\"#990000\" >" + (!_loc3_.skill.study ? "" : (_loc3_.skill.lvmin >= _loc3_.skill.lvmax ? "最高级" : "等级：" + (_loc3_.skill.lvmin + 1))) + "</font>" + (_loc3_.skill.lvmin >= _loc3_.skill.lvmax ? "" : "　<font size=\"13\" color=\"#0066ff\" >【 悟性点：" + _loc3_.skill.sell + "】</font>") + (!_loc3_.skill.study ? "　<font size=\"13\" color=\"#ff6600\" >学习：Lv." + (_loc3_.skill.lv + 1) + "</font>" : "") + "\n<font size=\"12\" color=\"#000000\" >" + _loc3_.skill.text + "</font>";
            _loc3_.btnT.text = !_loc3_.skill.study ? "学 习" : (_loc3_.skill.lvmin >= _loc3_.skill.lvmax ? "" : "升 级");
            _loc3_.btn._visible = _loc3_.btnT.text != "";
            if(!_loc3_.btn._visible || !_global.place.than(_loc3_.skill.sell) || _global.player.lv < _loc3_.skill.lv)
            {
               _loc3_.btn.enabled = false;
               _loc3_.btn.gotoAndStop(3);
               _loc3_.e._visible = false;
            }
            else
            {
               _loc3_.e._visible = true;
            }
            _loc3_.btn.onRollOver = function()
            {
               _global.playSound("OverMp3_0");
               this.gotoAndStop(2);
            };
            _loc3_.btn.onRollOut = function()
            {
               this.gotoAndStop(1);
            };
            _loc3_.btn.onPress = function()
            {
               _global.playSound("GoldMp3");
               if(this._parent.skill.study)
               {
                  _global.playSound("WeaponLvupUpMp3");
                  this._parent.skill.lvmin = this._parent.skill.lvmin + 1;
               }
               else
               {
                  this._parent.skill.study = true;
               }
               _global.place.value = - this._parent.skill.sell;
               skillfunc(this._parent.skill.name);
               refresh();
            };
         }
      }
      _loc4_ = _loc4_ + 1;
   }
   pageT.text = page + 1 + "/" + (pagemax + 1);
   prevbtn.enabled = page > 0;
   prevbtn.gotoAndStop(!prevbtn.enabled ? 3 : 1);
   nextbtn.enabled = page < pagemax;
   nextbtn.gotoAndStop(!nextbtn.enabled ? 3 : 1);
}
var This = this;
_X = 120;
_Y = 10;
closebtn.onPress = function()
{
   _global.Config.root.maskmc.act = true;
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
prevbtn.onRollOver = function()
{
   this.gotoAndStop(2);
};
prevbtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
prevbtn.onPress = function()
{
   page--;
   refresh();
};
nextbtn.onRollOver = function()
{
   this.gotoAndStop(2);
};
nextbtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
nextbtn.onPress = function()
{
   page++;
   refresh();
};
inibtn.enabled = false;
inibtn.gotoAndStop(3);
inibtn.onRollOver = function()
{
   this.gotoAndStop(2);
};
inibtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
inibtn.onPress = function()
{
   type = true;
   this.gotoAndStop(3);
   this.enabled = false;
   pasbtn.enabled = true;
   pasbtn.gotoAndStop(1);
   sitbtn.enabled = true;
   sitbtn.gotoAndStop(1);
   horse = false;
   refresh();
};
pasbtn.onRollOver = function()
{
   this.gotoAndStop(2);
};
pasbtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
pasbtn.onPress = function()
{
   type = false;
   this.gotoAndStop(3);
   this.enabled = false;
   inibtn.enabled = true;
   inibtn.gotoAndStop(1);
   sitbtn.enabled = true;
   sitbtn.gotoAndStop(1);
   horse = false;
   refresh();
};
sitbtn.onRollOver = function()
{
   this.gotoAndStop(2);
};
sitbtn.onRollOut = function()
{
   this.gotoAndStop(1);
};
sitbtn.onPress = function()
{
   this.gotoAndStop(3);
   this.enabled = false;
   inibtn.enabled = true;
   inibtn.gotoAndStop(1);
   pasbtn.enabled = true;
   pasbtn.gotoAndStop(1);
   horse = true;
   refresh();
};
var skill = _global.skill["get"](_global.player.select);
var type = true;
var page = 0;
var pagemax = 0;
var horse = false;
refresh();
