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
   T._x = 405;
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
   menumc.bag = _global.depot[$id];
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
   menumc.btn("取 出").onRelease = function()
   {
      if(_global.item.full)
      {
         _global.Config.root.rootmc.bagisfull();
      }
      else
      {
         _global.playSound("EnterMp3_0");
         var _loc3_ = as.item.copyObject(_global.depot[this.id]);
         _loc3_.id = _loc3_.name;
         _global.item.addinbag(_loc3_);
         delete _global.depot[this.id];
         refresh();
         _global.Config.root.healthmc.Bag_mc.refresh();
      }
      hideinfo();
      removeMovieClip(this._parent);
   };
   if(!menumc.object.lock)
   {
      menumc.btn("出 售").onRelease = function()
      {
         _global.playSound("GoldMp3");
         _global.gold.value = this.object.type != "equip" ? int(this.object.sell / 10 * this.bag.max) : int(this.object.sell * (this.bag.color != 0 ? this.bag.color : 0.5) / 10);
         delete _global.depot[this.id];
         canSave = true;
         refresh();
         hideinfo();
         removeMovieClip(this._parent);
      };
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
   var _loc6_ = new Array();
   for(var _loc8_ in _global.depot)
   {
      _loc6_.push(_loc8_);
   }
   sizeT.text = _loc6_.length + "/36";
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
         _loc3_.bag = _global.depot[_loc3_.id];
         _loc3_.object = _global.item["get"](_loc3_.bag.name);
         _global.item.newitemas(_loc3_,_global.Image_List[_loc3_.object.ico],_loc3_.object.cd);
         _loc3_.mask._visible = false;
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
      }
      _loc4_ = _loc4_ + 1;
   }
}
_global.Config.depot = true;
if(_global.Config.root.healthmc.Bag_mc == null)
{
   _global.Config.root.healthmc.attach("Bag_mc");
}
else
{
   _global.Config.root.healthmc.Bag_mc.refresh();
}
var This = this;
_X = 50;
_Y = 110;
wmc._mc_.gotoAndStop(2);
var canSave = false;
closebtn.onPress = function()
{
   if(canSave)
   {
      _global.gameSave();
   }
   _global.Config.depot = false;
   wmc._mc_.gotoAndStop(1);
   wmc.activity = true;
   if(_global.Config.root.healthmc.Bag_mc != null)
   {
      removeMovieClip(_global.Config.root.healthmc.Bag_mc);
   }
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
refresh();
