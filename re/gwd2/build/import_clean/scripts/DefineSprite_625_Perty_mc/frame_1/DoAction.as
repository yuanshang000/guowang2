function setinfo($o)
{
   T.htmlText = "<font size=\"18\" color=\"#" + _global.item.color($o.bag.color) + "\">" + $o.bag.name + ($o.object.type != "equip" ? "" : ($o.bag.glow <= 0 ? "" : "+" + $o.bag.glow)) + "</font>" + (!$o.bag.unknow ? "" : "<font size=\"12\" color=\"#ffff99\">[未鉴定]</font>") + "\n";
   T.htmlText += "等级：<font color=\"#ff6600\">" + ($o.object.lv + 1) + "</font>\n";
   T.htmlText += "类型：<font color=\"#99cc00\">" + _global.item.typecn($o.object.type) + "</font>\n";
   T.htmlText += "位置：<font color=\"#cc9900\">" + _global.item.partcn($o.object.part) + "</font>\n";
   var _k;
   if($o.bag.value != undefined)
   {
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
   }
   if($o.bag.valuex != undefined)
   {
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
   T._x = 420;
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
   menumc.object = _global.item["get"](_global.item.bag[$id].name);
   menumc.btn = function($title)
   {
      var _loc2_ = this.attachMovie("bagmenu","btn_" + this.arr.length,this.arr.length,{_x:5,_y:-25 + this.arr.length * 30});
      _loc2_.text = $title;
      _loc2_.gotoAndStop(1);
      _loc2_.id = this.id;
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
   menumc.btn("卸 下").onRelease = function()
   {
      if(_global.Config.root.rootmc.Player.horse)
      {
         _global.Config.root.rootmc.Player.horsefunc();
      }
      _global.playSound("SelectMp3");
      _global.item.merge(_global.player,_global.item.bag[_global.player.equip[this.object.part]],true);
      _global.player.equip[this.object.part] = null;
      _global.player.equipitem[this.object.part] = null;
      _global.Config.root.rootmc.Player.mc.equip(this.object.part);
      _global.player.maxlock();
      if(This._parent.Bag_mc != null)
      {
         This._parent.Bag_mc.refresh();
      }
      refresh();
      hideinfo();
      removeMovieClip(this._parent);
   };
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
function getdepth()
{
   var _loc1_ = 0;
   while(This.getInstanceAtDepth(_loc1_) != undefined)
   {
      _loc1_ = _loc1_ + 1;
   }
   return _loc1_;
}
function refresh()
{
   for(var _loc2_ in _global.player.equip)
   {
      if(_global.player.equip[_loc2_] != null)
      {
         This[_loc2_].enabled = true;
         This[_loc2_ + "T"]._visible = false;
         This[_loc2_].id = _global.player.equip[_loc2_];
         This[_loc2_].bag = _global.item.bag[This[_loc2_].id];
         This[_loc2_].object = _global.item["get"](This[_loc2_].bag.name);
         This[_loc2_].ico.attachBitmap(_global.Image_List[This[_loc2_].object.ico],0);
         This[_loc2_].mask._visible = false;
         if(This[_loc2_].bag.color != 1)
         {
            This[_loc2_].createEmptyMovieClip("Bian",17).attachBitmap(_global.item.fill(50,50,3,"0xff" + _global.item.color(This[_loc2_].bag.color),0),0);
         }
      }
      else
      {
         if(This[_loc2_].Bian != null)
         {
            removeMovieClip(This[_loc2_].Bian);
         }
         This[_loc2_].enabled = false;
         This[_loc2_ + "T"]._visible = true;
         This[_loc2_].ico.attachBitmap(_global.Image_List.empty,0);
      }
   }
   false;
}
function func()
{
   nameT.text = _global.player.name;
   jobT.text = _global.player.getjobcn;
   lvT.text = _global.player.lv + 1;
   hpT.text = _global.player.getvalue("hpmax");
   mpT.text = _global.player.getvalue("mpmax");
   rhpT.text = _global.player.getvalue("rhp");
   rmpT.text = _global.player.getvalue("rmp");
   atkT.text = _global.player.getvalue("atk");
   defT.text = _global.player.getvalue("def");
   thumpT.text = _global.player.getvalue("thump") + "%";
   missT.text = _global.player.getvalue("miss") + "%";
   speedT.text = _global.player.getvalue("speed") + "%";
}
var This = this;
_X = 50;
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
createTextField("T",9,0,0,0,0);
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
for(var i in _global.player.equip)
{
   This[i + "T"].text = _global.player.partcn(i);
   if(_global.player.display[i] != undefined)
   {
      This.attachMovie("Display_mc","display_" + i,getdepth()).T.text = !_global.player.display[i] ? "隐藏 □" : "隐藏 ☑";
      This["display_" + i]._x = This[i]._x;
      This["display_" + i]._y = This[i]._y;
      This["display_" + i].id = i;
      This["display_" + i].onPress = function()
      {
         if(_global.player.display[this.id])
         {
            _global.player.display[this.id] = false;
         }
         else
         {
            _global.player.display[this.id] = true;
         }
         this.T.text = !_global.player.display[this.id] ? "隐藏 □" : "隐藏 ☑";
      };
   }
   This[i].onRollOver = function()
   {
      this.gotoAndStop(2);
      T._visible = true;
      setinfo(this);
   };
   This[i].onRollOut = function()
   {
      this.gotoAndStop(1);
      if(!T.pin)
      {
         T.htmlText = "";
         T._visible = false;
      }
   };
   This[i].onPress = function()
   {
      this.gotoAndStop(1);
      T.htmlText = "";
      T._visible = false;
      showinfo(this);
      openmenu(this.id);
   };
}
refresh();
