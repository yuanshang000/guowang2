function horsenote()
{
   var _loc2_ = This.createEmptyMovieClip("horseNote",555);
   _loc2_.attachBitmap(flash.display.BitmapData.loadBitmap("Horse_Add_Note"),0);
   _loc2_._x = -50;
   _loc2_._y = 220;
   _loc2_._alpha = 0;
   _loc2_.tim = 30;
   _loc2_.func = function()
   {
      if(this.tim == 30 && this._alpha < 100)
      {
         this._alpha += 5;
         this._y = this._y - 1;
      }
      else if(this.tim > 0)
      {
         this.tim = this.tim - 1;
      }
      else if(this._alpha > 0)
      {
         this._alpha -= 5;
         this._y = this._y - 1;
      }
   };
}
function setinfo($o)
{
   if($o.object.type == "equip")
   {
      T.htmlText = "<font size=\"18\" color=\"#" + _global.item.color($o.bag.color) + "\">" + $o.bag.name + ($o.object.type != "equip" ? "" : ($o.bag.glow <= 0 ? "" : "+" + $o.bag.glow + "<font size=\"12\" color=\"#ffff00\">(" + ($o.bag.md != 0 ? "魔" : "亚") + ")</font>")) + "</font>" + (!$o.bag.unknow ? "" : "<font size=\"12\" color=\"#ffff99\">[未鉴定]</font>") + "\n";
   }
   else
   {
      T.htmlText = "<font size=\"18\" color=\"#00ff00\">" + $o.bag.name + "</font>\n";
   }
   T.htmlText += "类型：<font color=\"#99cc00\">" + _global.item.typecn($o.object.type) + "</font>\n";
   if($o.object.type != "equip")
   {
      T.htmlText += "持有数量：<font color=\"#00ffff\">" + $o.bag.max + " / " + $o.object.max + "</font>\n";
      T.htmlText += "出售价格：<font color=\"#ffcc00\">" + int($o.object.sell / 10 * $o.bag.max) + "</font>\n";
   }
   else
   {
      T.htmlText += "等级：<font color=\"#99cc00\">" + ($o.bag.glow + 1) + "</font>\n";
      T.htmlText += "出售价格：<font color=\"#ffcc00\">" + $o.sell + "</font>\n";
      T.htmlText += "专属职业：<font color=\"#ffcc00\">" + $o.object.job + "</font>\n";
   }
   if($o.object.type == "tool" || $o.object.type == "magic")
   {
      T.htmlText += "<font color=\"#" + (_global.player.lv >= $o.object.lv ? "ffffff" : "ff0000") + "\">使用等级：</font><font color=\"#ff6600\">" + ($o.object.lv + 1) + "</font>\n";
   }
   else if($o.object.type == "equip")
   {
      T.htmlText += "<font color=\"#" + (_global.player.lv >= $o.object.lv ? "ffffff" : "ff0000") + "\">装备等级：</font><font color=\"#ff6600\">" + ($o.object.lv + 1) + "</font>\n";
   }
   if($o.object.type == "equip")
   {
      T.htmlText += "位置：<font color=\"#cc9900\">" + _global.item.partcn($o.object.part) + "</font>\n";
      var _k;
      for(_k in $o.bag.value)
      {
         if(_k == "miss" || _k == "thump" || _k == "speed")
         {
            T.htmlText += _global.player.pertycn(_k) + "：<font color=\"#ffff00\">+" + $o.bag.value[_k].value + "%</font>\n";
         }
         else
         {
            T.htmlText += _global.player.pertycn(_k) + "：<font color=\"#ffff00\">+" + $o.bag.value[_k].value + (!$o.bag.value[_k].pc ? "" : "%") + "</font>\n";
         }
      }
      var _ef = "";
      var _k2;
      for(_k2 in $o.bag.valuex)
      {
         if(_k2 == "miss" || _k2 == "thump" || _k2 == "speed")
         {
            _ef += "　" + _global.player.pertycn(_k2) + " + " + $o.bag.valuex[_k2].value + "%\n";
         }
         else
         {
            _ef += "　" + _global.player.pertycn(_k2) + " + " + $o.bag.valuex[_k2].value + (!$o.bag.valuex[_k2].pc ? "" : "%") + "\n";
         }
      }
      if(_ef != "")
      {
         T.htmlText += "效果：\n<font color=\"#00cc99\">" + _ef + "</font>";
      }
   }
   T.htmlText += "介绍：\n　　<font color=\"#99ff99\">" + $o.object.text + "</font>";
}
function showinfo($o)
{
   T.pin = true;
   T.autoSize = "none";
   T.wordWrap = true;
   T._width = 330;
   setinfo($o);
   T.htmlText = T.htmlText;
   var _th = T.textHeight;
   if(isNaN(_th) || _th < 20)
   {
      _th = 260;
   }
   T._height = _th + 12;
   T._x = -345;
   T._y = 20;
   T.swapDepths(This.getNextHighestDepth());
   T._visible = true;
}
function hideinfo()
{
   T.pin = false;
   T._visible = false;
   T.autoSize = "left";
   T.wordWrap = false;
   T.htmlText = "";
}
function openmenu($id)
{
   This.createEmptyMovieClip("menumc",This.getNextHighestDepth());
   menumc._x = This._xmouse - 2;
   menumc._y = This._ymouse - 2;
   menumc.arr = [null];
   menumc.id = $id;
   menumc.bag = _global.item.bag[$id];
   menumc.object = _global.item["get"](menumc.bag.name);
   menumc.btn = function($title)
   {
      var _loc2_ = this.attachMovie("bagmenu","btn_" + this.arr.length,this.arr.length,{_x:5,_y:-25 + this.arr.length * 30});
      _loc2_.text = $title;
      _loc2_.gotoAndStop(1);
      _loc2_.id = this.id;
      _loc2_.bag = this.bag;
      _loc2_.object = this.object;
      _loc2_.onRollOver = function()
      {
         this.gotoAndStop(2);
      };
      _loc2_.onRollOut = function()
      {
         this.gotoAndStop(1);
      };
      _loc2_.onPress = function()
      {
         this.gotoAndStop(3);
      };
      this.arr.push(null);
      return _loc2_;
   };
   menumc.createEmptyMovieClip("bgmc",0).onPress = function()
   {
   };
   menumc.bgmc.useHandCursor = false;
   menumc.bgmc.lineStyle(0);
   menumc.bgmc.beginFill(16777215,60);
   menumc.bgmc.moveTo(0,0);
   if(_global.Config.app)
   {
      if(menumc.bag.name == "幸运石")
      {
         menumc.btn("装 备").onRelease = function()
         {
            _global.playSound("EnterMp3_0");
            _global.Config.root.healthmc.App_mc.stoneformat(this.id);
            hideinfo();
            removeMovieClip(this._parent);
         };
      }
      else
      {
         menumc.btn("选 择").onRelease = function()
         {
            _global.playSound("EnterMp3_0");
            _global.Config.root.healthmc.App_mc.appsformat(this.id);
            hideinfo();
            removeMovieClip(this._parent);
         };
      }
   }
   else if(_global.Config.lvup)
   {
      if(menumc.bag.name == "魔石")
      {
         if(_global.Config.root.healthmc.App_mc.equipmc.fin && menumc.bag.max - 1 >= _global.Config.root.healthmc.App_mc.Stone.length)
         {
            menumc.btn("装 备").onRelease = function()
            {
               _global.playSound("EnterMp3_0");
               _global.Config.root.healthmc.App_mc.addStone(this.id);
               hideinfo();
               removeMovieClip(this._parent);
            };
         }
      }
      else if(menumc.object.part != "fashion" && menumc.object.part != "title")
      {
         menumc.btn("选 择").onRelease = function()
         {
            _global.playSound("EnterMp3_0");
            _global.Config.root.healthmc.App_mc.lvupformat(this.bag);
            hideinfo();
            removeMovieClip(this._parent);
         };
      }
   }
   else if(_global.Config.depot)
   {
      var _loc9_ = menumc.btn("放 入");
      var _loc7_ = 0;
      for(var _loc8_ in _global.depot)
      {
         _loc7_ = _loc7_ + 1;
      }
      if(_loc7_ >= 36)
      {
         _loc9_.enabled = false;
         _loc9_.gotoAndStop(3);
      }
      else
      {
         _loc9_.onRelease = function()
         {
            _global.playSound("EnterMp3_0");
            var _loc3_ = 0;
            while(_global.depot[this.bag.name + "_" + _loc3_] != undefined)
            {
               _loc3_ = _loc3_ + 1;
            }
            _global.depot[this.bag.name + "_" + _loc3_] = as.item.copyObject(_global.item.bag[this.id]);
            if(_global.depot[this.bag.name + "_" + _loc3_].value != undefined)
            {
               _global.depot[this.bag.name + "_" + _loc3_].value = _global.item.sortvalue(_global.depot[this.bag.name + "_" + _loc3_].value);
            }
            if(_global.depot[this.bag.name + "_" + _loc3_].valuex != undefined)
            {
               _global.depot[this.bag.name + "_" + _loc3_].valuex = _global.item.sortvalue(_global.depot[this.bag.name + "_" + _loc3_].valuex);
            }
            _global.Config.root.healthmc.Depot_mc.refresh();
            _global.item.del(this.id);
            refresh();
            hideinfo();
            removeMovieClip(this._parent);
         };
      }
   }
   else
   {
      switch(menumc.object.type)
      {
         case "item":
            var _loc10_ = "," + _global.horselist.toString() + ",";
            if(menumc.object.part == "horse" && _loc10_.indexOf("," + menumc.object.name + ",") == -1)
            {
               menumc.btn("使 用").onRelease = function()
               {
                  _global.playSound("EnterMp3_0");
                  horsenote();
                  _global.horselist.push(this.object.name);
                  _global.item.del(this.id);
                  canSave = true;
                  refresh();
                  hideinfo();
                  removeMovieClip(this._parent);
               };
            }
            else if(_global.Config.lock && (menumc.object.name == "魔" || menumc.object.name == "封" || menumc.object.name == "解"))
            {
               menumc.btn("放 置").onRelease = function()
               {
                  _global.playSound("EnterMp3_0");
                  _global.item.del(this.id);
                  _global.Config.root.healthmc.Mofengjie_mc.stoneformat(this.bag.name);
                  refresh();
                  hideinfo();
                  removeMovieClip(this._parent);
               };
            }
            else if(_global.Config.egymh && menumc.object.name.indexOf("恶鬼炎魔唤") > -1)
            {
               menumc.btn("放 置").onRelease = function()
               {
                  _global.playSound("EnterMp3_0");
                  _global.item.del(this.id);
                  _global.Config.root.healthmc.Eguiyanmohuan_mc.stoneformat(this.bag.name);
                  refresh();
                  hideinfo();
                  removeMovieClip(this._parent);
               };
            }
            else if((_global.Config.wcolor || _global.Config.bcolor) && menumc.object.name.indexOf("染料") > -1)
            {
               menumc.btn("放 置").onRelease = function()
               {
                  _global.playSound("EnterMp3_0");
                  if(_global.Config.wcolor)
                  {
                     _global.Config.root.healthmc.Weapon_mc.colorformat(this.id);
                  }
                  else if(_global.Config.bcolor)
                  {
                     _global.Config.root.healthmc.Chibang_mc.colorformat(this.id);
                  }
                  hideinfo();
                  removeMovieClip(this._parent);
               };
            }
            break;
         case "magic":
         case "tool":
            if(_global.player.lv >= menumc.object.lv && (_global.player.getjobcn == menumc.object.job || menumc.object.job == "所有"))
            {
               _loc9_ = menumc.btn("使 用");
               if(_global.player.lv < menumc.object.lv || _global.Config.root.rootmc.MapConfig.home && menumc.id.indexOf("回城卷") > -1)
               {
                  _loc9_.enabled = false;
                  _loc9_.gotoAndStop(3);
               }
               else
               {
                  _loc9_.onRelease = function()
                  {
                     _global.playSound("EnterMp3_0");
                     if(_global.item.use(_global.player,this.id))
                     {
                        _global.gameSave();
                        _global.Config.root.healthmc.icorefresh();
                        refresh();
                     }
                     hideinfo();
                     removeMovieClip(this._parent);
                  };
               }
               menumc.btn("快捷键").onRelease = function()
               {
                  _global.Config.root.createQuick(false,this.id);
                  hideinfo();
                  removeMovieClip(this._parent);
               };
            }
            break;
         case "equip":
            if(_global.Config.wcolor && !isNaN(menumc.bag.glow) && menumc.bag.glow > 3 || _global.Config.bcolor && !isNaN(menumc.bag.glow) && menumc.bag.glow > 8 && menumc.object.part == "back")
            {
               menumc.btn("放 置").onRelease = function()
               {
                  _global.playSound("EnterMp3_0");
                  if(_global.Config.wcolor)
                  {
                     _global.Config.root.healthmc.Weapon_mc.weaponformat(this.id);
                  }
                  else if(_global.Config.bcolor)
                  {
                     _global.Config.root.healthmc.Chibang_mc.weaponformat(this.id);
                  }
                  hideinfo();
                  removeMovieClip(this._parent);
               };
            }
            if(_global.player.equip[menumc.object.part] == menumc.id)
            {
               menumc.btn("卸 下").onRelease = function()
               {
                  _global.item.merge(_global.player,_global.item.bag[_global.player.equip[this.object.part]],true);
                  _global.player.equip[this.object.part] = null;
                  if(This._parent.Perty_mc != null)
                  {
                     This._parent.Perty_mc.refresh();
                  }
                  refresh();
                  hideinfo();
                  removeMovieClip(this._parent);
               };
            }
            else if(_global.player.getjobcn == menumc.object.job || menumc.object.job == "所有")
            {
               _loc9_ = menumc.btn("装 备");
               var _loc6_ = true;
               if(menumc.object.part == "title")
               {
                  _loc6_ = false;
                  for(_loc8_ in _global.item.bag)
                  {
                     if(_global.item.bag[_loc8_].name == "证书")
                     {
                        _loc6_ = true;
                        break;
                     }
                  }
               }
               if(!_loc6_)
               {
                  _global.player.equip.title = null;
               }
               if(_global.player.lv < menumc.object.lv)
               {
                  _loc9_.enabled = false;
                  _loc9_.gotoAndStop(3);
               }
               else
               {
                  _loc9_.onRelease = function()
                  {
                     if(_global.Config.root.rootmc.Player.horse)
                     {
                        _global.Config.root.rootmc.Player.horsefunc();
                     }
                     _global.playSound("SelectMp3");
                     if(_global.player.equip[this.object.part] != null)
                     {
                        _global.item.merge(_global.player,_global.item.bag[_global.player.equip[this.object.part]],true);
                     }
                     _global.player.equip[this.object.part] = this.id;
                     _global.player.equipitem[this.object.part] = as.item.copyObject(_global.item.bag[this.id]);
                     _global.item.merge(_global.player,_global.item.bag[_global.player.equip[this.object.part]],false);
                     _global.Config.root.rootmc.Player.mc.equip(this.object.part);
                     _global.player.maxlock();
                     if(This._parent.Perty_mc != null)
                     {
                        This._parent.Perty_mc.refresh();
                     }
                     refresh();
                     hideinfo();
                     removeMovieClip(this._parent);
                  };
               }
            }
      }
      if(!menumc.object.lock)
      {
         menumc.btn("出 售").onRelease = function()
         {
            _global.playSound("GoldMp3");
            if(this.object.type == "equip" && _global.player.equip[this.object.part] == this.id)
            {
               _global.item.merge(_global.player,_global.item.bag[_global.player.equip[this.object.part]],true);
               _global.player.equip[this.object.part] = null;
               if(This._parent.Perty_mc != null)
               {
                  This._parent.Perty_mc.refresh();
               }
            }
            _global.gold.value = this.object.type != "equip" ? int(this.object.sell / 10 * this.bag.max) : int(this.object.sell * (this.bag.color != 0 ? this.bag.color : 0.5) / 10);
            _global.item.del(this.id);
            canSave = true;
            refresh();
            hideinfo();
            removeMovieClip(this._parent);
         };
      }
      if(!menumc.object.unlose)
      {
         menumc.btn("丢 弃").onRelease = function()
         {
            _global.playSound("EnterMp3_0");
            if(this.object.type == "equip" && _global.player.equip[this.object.part] == this.id)
            {
               _global.item.merge(_global.player,_global.item.bag[_global.player.equip[this.object.part]],true);
               _global.player.equip[this.object.part] = null;
               if(This._parent.Perty_mc != null)
               {
                  This._parent.Perty_mc.refresh();
               }
            }
            _global.item.del(this.id);
            canSave = true;
            refresh();
            hideinfo();
            removeMovieClip(this._parent);
         };
      }
   }
   menumc.btn("关 闭").onRelease = function()
   {
      hideinfo();
      removeMovieClip(this._parent);
   };
   menumc.onMouseDown = function()
   {
      if(!this.hitTest(_root._xmouse,_root._ymouse,true))
      {
         hideinfo();
         removeMovieClip(this);
      }
   };
   menumc.h = -23 + menumc.arr.length * 30;
   menumc.bgmc.lineTo(80,0);
   menumc.bgmc.lineTo(80,menumc.h);
   menumc.bgmc.lineTo(0,menumc.h);
   menumc.bgmc.lineTo(0,0);
   menumc.bgmc.endFill();
}
function refresh()
{
   var _loc9_ = 0;
   var _loc6_ = new Array();
   for(var _loc8_ in _global.item.bag)
   {
      if(_global.player.equip[_global.item["get"](_global.item.bag[_loc8_].name).part] != _loc8_)
      {
         _loc6_.push(_loc8_);
         _loc9_ = _loc9_ + 1;
      }
   }
   sizeT.text = _loc9_ + "/79";
   dragbar._visible = _loc6_.length > 36;
   if(dragbar._visible)
   {
      _global.item.dragbarAs(dragbar,_loc6_.length,6,6,50,325,"pn",refresh);
   }
   else
   {
      pn = 0;
   }
   var _loc3_ = undefined;
   var _loc7_ = 0;
   var _loc4_ = 0;
   while(_loc4_ < 36)
   {
      if(This["mc_" + _loc4_] != null)
      {
         removeMovieClip(This["mc_" + _loc4_]);
      }
      _loc7_ = pn * 6 + _loc4_;
      if(_loc7_ < _loc6_.length)
      {
         _loc3_ = This.attachMovie("Empty","mc_" + _loc4_,_loc4_);
         _loc3_._x = 20 + _loc4_ % 6 * 55;
         _loc3_._y = 50 + int(_loc4_ / 6) * 55;
         _loc3_.id = _loc6_[_loc7_];
         _loc3_.bag = _global.item.bag[_loc3_.id];
         _loc3_.bag.max = !isNaN(_loc3_.bag.max) ? _loc3_.bag.max : 1;
         _loc3_.object = _global.item["get"](_loc3_.bag.name);
         if(_loc3_.object.type == "equip" && _global.player.equip[_loc3_.object.part] == _loc3_.id)
         {
            _loc3_.attachBitmap(_global.Image_List.EPNG,0);
         }
         _global.item.newitemas(_loc3_,_global.Image_List[_loc3_.object.ico],_loc3_.object.cd);
         if(_loc3_.object.type == "item" || _loc3_.object.type == "equip")
         {
            _loc3_.mask._visible = false;
         }
         _loc3_.sell = int(_loc3_.object.sell * (_loc3_.bag.color != 0 ? _loc3_.bag.color : 0.5) / 10);
         if(_loc3_.bag.color != 1)
         {
            _loc3_.createEmptyMovieClip("Bian",17).attachBitmap(_global.item.fill(50,50,3,"0xff" + _global.item.color(_loc3_.bag.color),0),0);
         }
         _loc3_.onRollOver = function()
         {
            this.gotoAndStop(2);
            T._visible = true;
            setinfo(this);
         };
         _loc3_.onRollOut = function()
         {
            this.gotoAndStop(1);
            if(!T.pin)
            {
               T._visible = false;
            }
         };
         _loc3_.onPress = function()
         {
            this.gotoAndStop(1);
            T._visible = false;
            showinfo(this);
            openmenu(this.id);
         };
         _loc3_.func = function()
         {
            this.cdrefresh();
         };
         if(_global.Config.wcolor && (_loc3_.object.part != "weapon" && _loc3_.bag.name.indexOf("染料") == -1 || !isNaN(_loc3_.bag.glow) && _loc3_.bag.glow < 4 || isNaN(_loc3_.bag.glow) && _loc3_.bag.name.indexOf("染料") == -1))
         {
            _loc3_.enabled = false;
            _loc3_._alpha = 30;
         }
         else if(_global.Config.bcolor && _loc3_.object.part != "back" && _loc3_.bag.name.indexOf("染料") == -1)
         {
            _loc3_.enabled = false;
            _loc3_._alpha = 30;
         }
         else if(_global.Config.app && !_loc3_.bag.unknow && _loc3_.bag.name != "幸运石")
         {
            _loc3_.enabled = false;
            _loc3_._alpha = 30;
         }
         else if(_global.Config.lvup && _loc3_.bag.name != "魔石")
         {
            if(isNaN(_loc3_.bag.glow) || _loc3_.bag.glow > 9)
            {
               _loc3_.enabled = false;
               _loc3_._alpha = 30;
            }
            else if(!isNaN(_loc3_.bag.md) && _loc3_.bag.md != _global.imap.SITE[1])
            {
               _loc3_.enabled = false;
               _loc3_._alpha = 30;
            }
         }
      }
      _loc4_ = _loc4_ + 1;
   }
}
function func()
{
   goldT.text = _global.gold.max;
   horseNote.func();
   var _loc2_ = 0;
   while(_loc2_ < 36)
   {
      if(This["mc_" + _loc2_] != null)
      {
         This["mc_" + _loc2_].func();
      }
      _loc2_ = _loc2_ + 1;
   }
   false;
}
var This = this;
_X = 500;
_Y = 110;
var canSave = false;
closebtn.onPress = function()
{
   if(canSave)
   {
      _global.gameSave();
   }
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
createTextField("T",36,0,0,0,0);
T.selectable = false;
T.autoSize = "left";
T.border = true;
T.background = true;
T.backgroundColor = 6710886;
T.textColor = 16777215;
T.multiline = true;
T._visible = false;
T.html = true;
T.htmlText = "";
This.onMouseMove = function()
{
   if(!T.pin)
   {
      T._x = This._xmouse + 20;
      T._y = This._ymouse;
   }
};
var pn = 0;
_global.item.tidy();
_global.Config.root.healthmc.icorefresh();
refresh();
