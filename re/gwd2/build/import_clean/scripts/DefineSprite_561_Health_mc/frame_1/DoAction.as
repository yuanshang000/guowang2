function getdepth()
{
   var _loc1_ = 0;
   while(This.getInstanceAtDepth(_loc1_) != undefined)
   {
      _loc1_ = _loc1_ + 1;
   }
   return _loc1_;
}
function attach($load)
{
   var _loc1_ = $load.split(" ").join("");
   if(This[_loc1_] == null)
   {
      This.attachMovie($load,_loc1_,getdepth());
   }
   else
   {
      This[_loc1_].closebtn.onPress();
      if(This[_loc1_] != null)
      {
         removeMovieClip(This[_loc1_]);
      }
   }
   return This[_loc1_];
}
function icorefresh()
{
   for(var _loc4_ in _global.player.quick)
   {
      This[_loc4_].down = true;
      This[_loc4_].enabled = false;
      if(_loc4_.indexOf("skill") > -1)
      {
         This[_loc4_].onRollOver = This[_loc4_].onRelease = function()
         {
            T.htmlText = "<font color=\"#00ff00\">" + this.bag.name + "</font>\n<font color=\"#00ff00\">MP: -" + (this.bag.mp + this.bag.mp * this.bag.lvmin * this.bag.mppc) + "</font>";
            T._visible = true;
            this.gotoAndStop(2);
         };
         This[_loc4_].onRollOut = function()
         {
            T._visible = false;
            this.gotoAndStop(1);
         };
         This[_loc4_].onPress = function()
         {
            if(this.ico._alpha == 100 && _global.Config.root.rootmc.Player.action && !_global.Config.root.rootmc.Death_mc && _global.Config.root.maskmc.act)
            {
               this.dmp = this.bag.mp + this.bag.mp * this.bag.lvmin * this.bag.mppc;
               if(this.bag.cd == 0 && _global.player.mp >= this.dmp && !_global.Config.root.rootmc.Player.sleep && _global.Config.root.rootmc.Player._y == _global.Config.root.rootmc.Player.shadowmc._y)
               {
                  _global.Config.root.rootmc.Player.attackSlay(this.bag);
                  this.bag.cd = this.bag.cdmax;
                  _global.player.mp = - this.dmp;
               }
               icorefresh();
            }
         };
         This[_loc4_].func = function()
         {
            this.cdrefresh();
            this.ico._alpha = !(!_global.Config.root.rootmc.Player.horse && (!turnedcdmc._visible || turnedcdmc._visible && this.bag.load == "Slay_C") && this.enabled && _global.player.mp > this.bag.mp + this.bag.mp * this.bag.lvmin * this.bag.mppc) ? 25 : 100;
         };
      }
      else if(_loc4_.indexOf("tool") > -1)
      {
         This[_loc4_].onRollOver = This[_loc4_].onRelease = function()
         {
            T.htmlText = "<font color=\"#00ff00\">" + this.bag.name + "</font>";
            T._visible = true;
            this.gotoAndStop(2);
         };
         This[_loc4_].onRollOut = function()
         {
            T._visible = false;
            this.gotoAndStop(1);
         };
         This[_loc4_].onPress = function()
         {
            if(this.ico._alpha == 100 && _global.Config.root.maskmc.act && _global.player.hp > 0 && (!_global.Config.root.rootmc.MapConfig.home || _global.Config.root.rootmc.MapConfig.home && this.bag.name.indexOf("回城卷") == -1))
            {
               if(this.bag.cd == 0 && _global.item.maxinbag({id:this.bag.name}) > 0 && _global.item.use(_global.player,this.id))
               {
                  if(This.Bag_mc != null)
                  {
                     This.Bag_mc.refresh();
                  }
                  this.bag.cd = this.cdmax;
                  _global.gameSave();
                  T._visible = false;
                  this.gotoAndStop(1);
                  this.enabled = false;
               }
               icorefresh();
            }
         };
         This[_loc4_].func = function()
         {
            if(this.bag != null && (!_global.Config.root.rootmc.MapConfig.home || _global.Config.root.rootmc.MapConfig.home && this.bag.name.indexOf("回城卷") == -1))
            {
               this.tim = this.tim + 1;
               if(this.cdrefresh() && this.tim % 5 == 0)
               {
                  this.enabled = _global.item.maxinbag({id:this.bag.name}) > 0;
                  this.ico._alpha = !this.enabled ? 25 : 100;
               }
            }
         };
      }
      if(_loc4_.indexOf("skill") > -1)
      {
         if(_global.player.quick[_loc4_] != null)
         {
            This[_loc4_].bag = _global.skill["get"](_global.player.select)[_global.player.quick[_loc4_]];
            This[_loc4_].enabled = true;
            _global.item.newitemas(This[_loc4_],_global.Image_List[This[_loc4_].bag.ico],This[_loc4_].bag.cdmax);
         }
         else
         {
            This[_loc4_].enabled = false;
            This[_loc4_].ico.attachBitmap(_global.Image_List.empty,0);
         }
      }
      else if(_loc4_.indexOf("tool") > -1)
      {
         if(_global.item.bag[_global.player.quick[_loc4_]] != undefined)
         {
            This[_loc4_].tim = 0;
            This[_loc4_].id = _global.player.quick[_loc4_];
            This[_loc4_].enabled = true;
            This[_loc4_].bag = _global.item.bag[_global.player.quick[_loc4_]];
            This[_loc4_].object = _global.item["get"](This[_loc4_].bag.name);
            _global.item.newitemas(This[_loc4_],_global.Image_List[This[_loc4_].object.ico],This[_loc4_].object.cd);
         }
         else
         {
            This[_loc4_].tim = null;
            This[_loc4_].id = null;
            This[_loc4_].enabled = false;
            This[_loc4_].bag = null;
            This[_loc4_].object = null;
            This[_loc4_].ico.attachBitmap(_global.Image_List.empty,0);
            _global.player.quick[_loc4_] = null;
         }
      }
   }
   false;
   horse.ico.attachBitmap(_global.Image_List[_global.item["get"](_global.player.quick.horse).name],0);
   horse.enabled = _global.player.quick.horse != null;
}
function func()
{
   if(_global.Config.root.rootmc.MapConfig.home)
   {
      if(netsec > 0)
      {
         netsec--;
      }
      else
      {
         netsec = 1800;
         _global.Config.root.imgloader("http://imga5.4399.com/imageyx/4399logo.gif",netmc);
      }
   }
   else
   {
      netsec = 0;
   }
   if(_global.Setting.saveTimer > 0)
   {
      _global.Setting.saveTimer--;
   }
   if(doubleLose.func())
   {
      _global.losepc.value = -1;
   }
   if(doubleExp.func())
   {
      _global.exppc.value = -1;
   }
   libaoBtn.func();
   if(_global.packs.than(0))
   {
      _global.packs.value = -1;
   }
   turnedcdmc._visible = _global.Config.root.rootmc.Player.turned;
   turnedcdmc.bar._xscale = _global.Config.root.rootmc.Player.turnedcd / _global.Config.root.rootmc.Player.turnedcdmax * 100;
   _global.imap.func();
   _global.skill.func();
   if(_global.player.pet["pet" + _global.player.pet.select].lv < 109 && _global.player.petlvupfunc())
   {
      if(_global.Config.root.rootmc.Pet.lvupmc == undefined)
      {
         var _loc4_ = _global.Config.root.rootmc.Pet.attachMovie("Lvup_mc","lvupmc",31);
         _loc4_.target = _global.Config.root.rootmc.Pet;
         _loc4_.func = function()
         {
            this._xscale = this.target._xscale;
         };
         _global.Config.root.rootmc.MapOBJ.push(_loc4_);
      }
      else
      {
         _loc4_ = _global.Config.root.rootmc.Pet.lvupmc;
         _loc4_.remove = false;
         _loc4_.gotoAndPlay(1);
      }
   }
   if(_global.player.lv < 119 && _global.Config.root.rootmc.Player.mode == "move" && _global.player.lvupfunc())
   {
      if(_global.player.lv == 2)
      {
         _global.place.value = 70;
         _global.Config.root.attachNote("SkillNote");
      }
      else if(_global.player.lv == 5)
      {
         _global.item.addinbag({id:"回城卷[亚丁城]",max:1});
         _global.Config.root.attachNote("CityNote");
      }
      if(_global.Config.root.rootmc.Player.lvupmc == undefined)
      {
         _loc4_ = _global.Config.root.rootmc.Player.attachMovie("Lvup_mc","lvupmc",31);
         _loc4_.target = _global.Config.root.rootmc.Player;
         _loc4_.func = function()
         {
            this._xscale = this.target._xscale;
         };
         _global.Config.root.hpMax();
         _global.Config.root.rootmc.MapOBJ.push(_loc4_);
      }
      else
      {
         _loc4_ = _global.Config.root.rootmc.Player.lvupmc;
         _loc4_.remove = false;
         _loc4_.gotoAndPlay(1);
      }
   }
   _global.item.func();
   for(var _loc3_ in _global.player.quick)
   {
      if(Key.isDown(_global.player.keys[_loc3_]))
      {
         if(This[_loc3_].down)
         {
            This[_loc3_].onPress();
            This[_loc3_].down = false;
         }
      }
      else
      {
         This[_loc3_].down = true;
      }
   }
   for(_loc3_ in This)
   {
      if(This != This[_loc3_])
      {
         This[_loc3_].func();
      }
   }
   false;
   lvT.text = _global.player.lv + 1;
   spT.text = _global.place.max;
   hpT.text = int(_global.player.hp) + "/" + int(_global.player.getvalue("hpmax"));
   mpT.text = int(_global.player.mp) + "/" + int(_global.player.getvalue("mpmax"));
   expT.text = _global.player.exp + "/" + _global.player.expmax;
   hpbar._xscale = _global.player.hp / _global.player.getvalue("hpmax") * 100;
   hpbar._xscale = hpbar._xscale <= 100 ? (hpbar._xscale >= 0 ? hpbar._xscale : 0) : 100;
   mpbar._xscale = _global.player.mp / _global.player.getvalue("mpmax") * 100;
   mpbar._xscale = mpbar._xscale <= 100 ? (mpbar._xscale >= 0 ? mpbar._xscale : 0) : 100;
   expbar._xscale = _global.player.exp / _global.player.expmax * 100;
   expbar._xscale = expbar._xscale <= 100 ? (expbar._xscale >= 0 ? expbar._xscale : 0) : 100;
}
var This = this;
attachMovie("News_mc","newsmc",0);
icomc.attachBitmap(_global.Image_List[_global.player.getico],0);
This.createTextField("T",1,0,0,0,0);
T.autoSize = "left";
T.textColor = 16777215;
T.border = true;
T.multiline = true;
T.background = true;
T.backgroundColor = 6710886;
T.html = true;
T.htmlText = "";
T._visible = false;
This.onMouseMove = function()
{
   T._x = _xmouse - T._width / 2;
   T._y = _ymouse - T._height - 20;
   T._x = T._x >= 0 ? (T._x <= _global.Config.width - T._width ? T._x : _global.Config.width - T._width) : 0;
};
horse.mask.beginFill(16711680,50);
horse.mask.moveTo(0,0);
horse.mask.lineTo(50,0);
horse.mask.lineTo(50,50);
horse.mask.lineTo(0,50);
horse.mask.lineTo(0,0);
horse.mask.endFill();
horse.mask._yscale = 0;
horse.cd = 0;
horse.enabled = _global.player.quick.horse != null;
horse.onRollOver = horse.onRelease = function()
{
   T.htmlText = "<font color=\"#00ff00\">" + _global.player.quick.horse + "</font>";
   T._visible = true;
   this.gotoAndStop(2);
};
horse.onRollOut = function()
{
   T._visible = false;
   this.gotoAndStop(1);
};
horse.onPress = function()
{
   if(_global.Config.root.rootmc.Player.horse)
   {
      _global.Config.root.rootmc.Player.horsefunc();
   }
   else if(_global.Config.root.rootmc.Player.mc.skin._currentframe == 1 && _global.player.hp > 0 && _global.player.quick.horse && this.cd == 0)
   {
      _global.Config.root.rootmc.Player.horsefunc();
      this.cd = 300;
   }
};
horse.func = function()
{
   if(this.cd > 0)
   {
      this.cd = this.cd - 1;
      this.mask._yscale = this.cd / 3;
   }
};
var netsec = 1800;
icorefresh();
func();
if(_global.Config.root.Formatting)
{
   attach("Hand_mc");
   _global.Config.root.Formatting = false;
   _global.gameSave();
}
