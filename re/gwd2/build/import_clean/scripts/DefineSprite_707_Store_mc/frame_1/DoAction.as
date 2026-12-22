function openmenu($item)
{
   This.createEmptyMovieClip("menumc",37);
   menumc._x = This._xmouse - 2;
   menumc._y = This._ymouse - 2;
   menumc.arr = [null];
   menumc.bag = $item;
   menumc.object = _global.item["get"](menumc.bag.id);
   menumc.btn = function($title)
   {
      var _loc2_ = this.attachMovie("bagmenu","btn_" + this.arr.length,this.arr.length,{_x:5,_y:-25 + this.arr.length * 30});
      _loc2_.text = $title;
      _loc2_.gotoAndStop(1);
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
   if(_global.gold.than(Sell))
   {
      menumc.btn("购 买").onRelease = function()
      {
         if(_global.item.full)
         {
            _global.Config.root.rootmc.bagisfull();
         }
         else
         {
            _global.playSound("GoldMp3");
            this.bag.unknow = true;
            _global.item.addinbag(this.bag);
            _global.gold.value = - Sell;
            Sell = 0;
            if(This._parent.Bag_mc != null)
            {
               This._parent.Bag_mc.refresh();
            }
            canSave = true;
            refresh();
            removeMovieClip(this._parent);
         }
      };
   }
   menumc.btn("关 闭").onRelease = function()
   {
      removeMovieClip(this._parent);
   };
   menumc.onMouseDown = function()
   {
      if(!this.hitTest(_root._xmouse,_root._ymouse,true))
      {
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
   dragbar._visible = Item.length > 36;
   if(dragbar._visible)
   {
      _global.item.dragbarAs(dragbar,Item.length,6,6,50,325,"pn",refresh);
   }
   else
   {
      pn = 0;
   }
   var _loc3_ = undefined;
   var _loc6_ = 0;
   var _loc4_ = 0;
   while(_loc4_ < 36)
   {
      if(This["mc_" + _loc4_] != null)
      {
         removeMovieClip(This["mc_" + _loc4_]);
      }
      _loc6_ = pn * 6 + _loc4_;
      if(_loc6_ < Item.length)
      {
         _loc3_ = This.attachMovie("Empty","mc_" + _loc4_,_loc4_);
         _loc3_._x = 20 + _loc4_ % 6 * 55;
         _loc3_._y = 50 + int(_loc4_ / 6) * 55;
         _loc3_.bag = Item[_loc6_];
         _loc3_.object = _global.item["get"](_loc3_.bag.id);
         _global.item.newitemas(_loc3_,_global.Image_List[_loc3_.object.ico],_loc3_.object.cd);
         _loc3_.mask._visible = false;
         _loc3_.sell = _loc3_.object.sell;
         if(!isNaN(_loc3_.bag.max) && _loc3_.bag.max > 1)
         {
            _loc3_.sell *= _loc3_.bag.max;
            _loc3_.attachMovie("MAX","MAX",88).T.text = "x" + _loc3_.bag.max;
         }
         _loc3_.onRollOver = function()
         {
            this.gotoAndStop(2);
            T._visible = true;
            if(this.object.type == "equip")
            {
               T.htmlText = "<font size=\"18\" color=\"#" + _global.item.color(this.bag.color) + "\">" + this.bag.id + "</font>\n";
            }
            else
            {
               T.htmlText = "<font size=\"18\" color=\"#00ff00\">" + this.bag.id + "</font>\n";
            }
            T.htmlText += "类型：<font color=\"#99cc00\">" + _global.item.typecn(this.object.type) + "</font>\n";
            T.htmlText += "持有数量：<font color=\"#ccff00\">" + _global.item.maxinbag(this.bag) + "</font>\n";
            T.htmlText += "售卖价格：<font color=\"#ffff00\">" + this.sell + "</font>\n";
            if(this.object.type == "tool" || this.object.type == "magic")
            {
               T.htmlText += "使用等级：<font color=\"#ff6600\">" + (this.object.lv + 1) + "</font>\n";
            }
            else if(this.object.type == "equip")
            {
               T.htmlText += "专属职业：<font color=\"#ffcc00\">" + this.object.job + "</font>\n";
               T.htmlText += "装备等级：<font color=\"#ff6600\">" + (this.object.lv + 1) + "</font>\n";
            }
            if(this.object.type == "equip")
            {
               T.htmlText += "位置：<font color=\"#cc9900\">" + _global.item.partcn(this.object.part) + "</font>\n";
            }
            if(this.object.type == "equip")
            {
               for(var _loc4_ in this.bag.value)
               {
                  if(_loc4_ == "miss" || _loc4_ == "thump" || _loc4_ == "speed")
                  {
                     T.htmlText += _global.player.pertycn(_loc4_) + "：<font color=\"#ffff00\">+" + this.bag.value[_loc4_].value + "%</font>\n";
                  }
                  else
                  {
                     T.htmlText += _global.player.pertycn(_loc4_) + "：<font color=\"#ffff00\">+" + this.bag.value[_loc4_].value + (!this.bag.value[_loc4_].pc ? "" : "%") + "</font>\n";
                  }
               }
               false;
               var _loc3_ = "";
               for(_loc4_ in this.bag.valuex)
               {
                  if(_loc4_ == "miss" || _loc4_ == "thump" || _loc4_ == "speed")
                  {
                     _loc3_ += "　" + _global.player.pertycn(_loc4_) + " + " + this.bag.valuex[_loc4_].value + "%\n";
                  }
                  else
                  {
                     _loc3_ += "　" + _global.player.pertycn(_loc4_) + " + " + this.bag.valuex[_loc4_].value + (!this.bag.valuex[_loc4_].pc ? "" : "%") + "\n";
                  }
               }
               false;
               if(_loc3_ != "")
               {
                  T.htmlText += "效果：\n<font color=\"#00cc99\">" + _loc3_ + "</font>";
               }
               false;
            }
            T.htmlText += "介绍：\n　　<font color=\"#99ff99\">" + this.object.text + "</font>";
         };
         _loc3_.onRollOut = function()
         {
            this.gotoAndStop(1);
            T._visible = false;
         };
         _loc3_.onPress = function()
         {
            this.gotoAndStop(1);
            T._visible = false;
            Sell = this.sell;
            openmenu(this.bag);
         };
      }
      _loc4_ = _loc4_ + 1;
   }
}
function func()
{
   goldT.text = _global.gold.max;
}
var This = this;
_X = 50;
_Y = 110;
var canSave = false;
closebtn.onPress = function()
{
   if(canSave)
   {
      _global.gameSave();
   }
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
   T._x = This._xmouse + 20;
   T._y = This._ymouse;
};
var Item = _global.store["get"](this.aid);
var pn = 0;
var Sell = 0;
refresh();
