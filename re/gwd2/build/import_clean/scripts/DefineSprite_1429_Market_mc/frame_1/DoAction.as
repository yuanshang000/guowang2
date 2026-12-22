function ddbget(ret)
{
   if(isbuy)
   {
      _global.item.addinbag(buyitem);
      if(This._parent.Bag_mc != null)
      {
         This._parent.Bag_mc.refresh();
      }
      buyNote.gotoAndPlay(2);
      gettingmc._visible = false;
      refresh(Item);
      _global.gameSave();
   }
   buyitem = null;
   isbuy = false;
   ddb[0] = random(ret.balance);
   ddb[1] = ret.balance - ddb[0];
   ddbT.text = ddb[0] + ddb[1];
   ddbT.text = !isNaN(Number(ddbT.text)) ? ddbT.text : 0;
}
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
   var _loc5_ = menumc.btn("购 买");
   if(ddb[0] + ddb[1] > 0 && ddb[0] + ddb[1] >= parseInt(String(menumc.bag.ddb),8))
   {
      _loc5_.onRelease = function()
      {
         if(_global.item.full)
         {
            _global.Config.root.rootmc.bagisfull();
         }
         else if(!isNaN(ddb[0] + ddb[1]) && ddb[0] + ddb[1] > 0 && ddb[0] + ddb[1] >= parseInt(String(menumc.bag.ddb),8))
         {
            _global.playSound("GoldMp3");
            buyitem = this.bag;
            isbuy = true;
            ddb = [0,ddb[0] + ddb[1]];
            ddbT.text = ddb[0] + ddb[1];
            gettingmc._visible = true;
            _global.Config.root.islogFunc({type:"money_dec",max:parseInt(String(this.bag.ddb),8),callbackfunc:ddbget,errorfunc:null});
            removeMovieClip(this._parent);
         }
      };
   }
   else
   {
      _loc5_.onRelease = function()
      {
         ddbaddmc._visible = true;
         removeMovieClip(this._parent);
      };
   }
   if(menumc.object.type == "equip")
   {
      menumc.btn("试 穿").onRelease = function()
      {
         samplemc.sample(this.bag.id);
         removeMovieClip(this._parent);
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
function refresh($list)
{
   Item = $list;
   pageT.text = pn + 1 + "/" + Math.ceil(Item.length / 21);
   prevbtn.enabled = pn > 0;
   prevbtn.gotoAndStop(!prevbtn.enabled ? 3 : 1);
   nextbtn.enabled = pn + 1 < Math.ceil(Item.length / 21);
   nextbtn.gotoAndStop(!nextbtn.enabled ? 3 : 1);
   var _loc3_ = undefined;
   var _loc6_ = 0;
   var _loc4_ = 0;
   while(_loc4_ < 21)
   {
      if(This["mc_" + _loc4_] != null)
      {
         removeMovieClip(This["mc_" + _loc4_]);
      }
      _loc6_ = pn * 21 + _loc4_;
      if(_loc6_ < Item.length)
      {
         _loc3_ = This.attachMovie("Empty","mc_" + _loc4_,_loc4_);
         _loc3_._x = 210 + _loc4_ % 7 * 63;
         _loc3_._y = 160 + int(_loc4_ / 7) * 80;
         _loc3_.bag = Item[_loc6_];
         _loc3_.object = _global.item["get"](_loc3_.bag.id);
         _global.item.newitemas(_loc3_,_global.Image_List[_loc3_.object.ico],_loc3_.object.cd);
         if(_loc3_.bag.hot)
         {
            _loc3_.attachMovie("HOT","HOT",51,{_x:-10,_y:48});
            _loc3_.HOT._xscale = _loc3_.HOT._yscale = 70;
         }
         if(_loc3_.bag.xin)
         {
            _loc3_.attachMovie("NEW","NEW",51,{_x:-10,_y:48});
            _loc3_.NEW._xscale = _loc3_.NEW._yscale = 70;
         }
         if(_loc3_.bag.zhe)
         {
            _loc3_.attachMovie("ZHE","ZHE",52).gotoAndStop(_loc3_.bag.zhe);
         }
         if(!isNaN(_loc3_.bag.max) && _loc3_.bag.max > 1)
         {
            _loc3_.attachMovie("MAX","MAX",53).T.text = "x" + _loc3_.bag.max;
         }
         _loc3_.attachMovie("SELL","SELL",54).T.text = "售价:" + parseInt(String(_loc3_.bag.ddb),8);
         _loc3_.mask._visible = false;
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
            T.htmlText += "售卖价格：<font color=\"#00ffff\"><b>" + parseInt(String(this.bag.ddb),8) + "</b>　哒哒币</font>\n";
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
            openmenu(this.bag);
         };
      }
      _loc4_ = _loc4_ + 1;
   }
}
function func()
{
   if(samplemc._visible)
   {
      trace("money_get");
      _global.Config.root.islogFunc({type:"money_get",callbackfunc:ddbget,errorfunc:closebtn.onPress});
      func = null;
      delete func;
   }
}
var This = this;
_X = 100;
_Y = 100;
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
var ddb = [0,0];
var isbuy = false;
var buyitem = null;
buyNote.swapDepths(70);
ddbaddmc.swapDepths(71);
gettingmc.swapDepths(72);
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
   pn--;
   refresh(Item);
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
   pn++;
   refresh(Item);
};
ddbaddmc._visible = false;
gettingmc._visible = false;
var Market = new as.market();
var Item = Market["get"](4);
var pn = 0;
var id = 0;
This.createEmptyMovieClip("samplemc",100);
samplemc._x = 95;
samplemc._y = 325;
samplemc._visible = false;
_global.Config.root.swfloader(_global.Folder + _global.player.getswf,samplemc);
var i = 0;
while(i < 5)
{
   This["B" + i].id = i;
   This["B" + i].gotoAndStop(1);
   This["B" + i].yy = This["B" + i]._y;
   This["B" + i].onRollOver = function()
   {
      this._y = this.yy - 1;
   };
   This["B" + i].onRollOut = function()
   {
      this._y = this.yy;
   };
   This["B" + i].onPress = function()
   {
      This["B" + id].gotoAndStop(1);
      This["B" + id].enabled = true;
      id = this.id;
      this.enabled = false;
      this.gotoAndStop(2);
      pn = 0;
      refresh(Market["get"](this.id));
   };
   i++;
}
B4.gotoAndStop(2);
refresh(Item);
