function loadedfunc($ret)
{
   _global.Config.root.loadData($ret.data);
}
function yesfunc()
{
   stopAllSounds();
   _global.playSound("EnterMp3");
   _global.saveid = newsMc.id;
   if(This["P" + _global.saveid]._visible)
   {
      _global.gameLoad(loadedfunc);
   }
   else
   {
      _parent.op();
   }
   newsMc._visible = false;
   gotoAndStop(4);
}
function nofunc()
{
   _global.playSound("BackMp3");
   newsMc._visible = false;
   lightMc._visible = false;
   var _loc2_ = 0;
   while(_loc2_ < 3)
   {
      if(This["P" + _loc2_]._visible)
      {
         This["P" + _loc2_]._alpha = 28;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function delfunc()
{
   _global.Config.root.islogFunc({type:"data_save",title:"Empty",data:"Empty",savecallbackfunc:null,ui:false,index:newsMc.did});
   _global.Config.root.islogFunc({type:"data_save",title:"Empty",data:"Empty",savecallbackfunc:null,ui:false,index:newsMc.did + 3});
   newsMc._visible = false;
   lightMc._visible = false;
   var _di = 0;
   while(_di < 3)
   {
      This["P" + _di]._visible = false;
      This["P" + _di]._alpha = 28;
      This["D" + _di]._visible = false;
      This["T" + _di].htmlText = "
　创建新存档
";
      _di = _di + 1;
   }
   _global.bridge.getListData(This,callbackfunc);
}
function callbackfunc($ret)
{
   var _loc3_ = [true,true,true];
   for(var _loc5_ in $ret)
   {
      _loc3_[$ret[_loc5_].index] = false;
      This["M" + $ret[_loc5_].index].enabled = true;
      if($ret[_loc5_].title.indexOf("_") > -1)
      {
         This["D" + $ret[_loc5_].index]._visible = true;
         This["P" + $ret[_loc5_].index]._visible = true;
         var _loc1_ = $ret[_loc5_].title.split("_");
         This["P" + $ret[_loc5_].index].gotoAndStop(!isNaN(_loc1_[1]) ? Number(_loc1_[1]) + 1 : (_loc1_[1] != "魔法师" ? (_loc1_[1] != "游侠" ? 1 : 2) : 3));
         This["T" + $ret[_loc5_].index].htmlText = "<font color=\"#009900\">" + _loc1_[0] + "</font>\n职业：<font color=\"#000099\">" + (!isNaN(_loc1_[1]) ? ["战士","游侠","魔法师"][_loc1_[1]] : _loc1_[1]) + "</font>\n等级：<font color=\"#990000\">" + _loc1_[2] + "</font>";
      }
      else
      {
         This["T" + $ret[_loc5_].index].htmlText = "\n　创建新存档\n";
      }
   }
   for(var _loc4_ in _loc3_)
   {
      if(_loc3_[_loc4_])
      {
         This["M" + _loc4_].enabled = true;
         This["T" + _loc4_].htmlText = "\n　创建新存档\n";
      }
   }
}
var This = this;
stop();
newsMc.id = 0;
newsMc.did = 0;
newsMc._visible = false;
lightMc._visible = false;
var i = 0;
while(i < 3)
{
   This["P" + i]._alpha = 28;
   This["P" + i]._visible = false;
   This["T" + i].htmlText = "\n　读取中. . .\n";
   This["D" + i]._visible = false;
   This["D" + i].onPress = function()
   {
      newsMc.did = Number(this._name.substr(1));
      newsMc.gotoAndStop(2);
      newsMc._visible = true;
   };
   This["M" + i].id = i;
   This["M" + i].enabled = false;
   This["M" + i].onRollOver = function()
   {
      _global.playSound("SelectMp3");
      This["P" + this.id]._alpha = 100;
      lightMc._visible = true;
      lightMc._x = this._x;
   };
   This["M" + i].onRollOut = function()
   {
      if(newsMc._visible && newsMc.id == this.id)
      {
         return;
      }
      This["P" + this.id]._alpha = 28;
      lightMc._visible = false;
   };
   This["M" + i].onPress = function()
   {
      _global.playSound("EnterMp3_0");
      This["P" + this.id]._alpha = 100;
      lightMc._visible = true;
      lightMc._x = this._x;
      newsMc.id = this.id;
      newsMc.gotoAndStop(1);
      newsMc._visible = true;
   };
   i++;
}
_global.playSound("MenuMp3");
_global.bridge.getListData(This,callbackfunc);
