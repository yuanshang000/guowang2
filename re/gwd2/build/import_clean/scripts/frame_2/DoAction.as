function swfloader($file, $clip)
{
   var _loc2_ = new Object();
   _loc2_.level = $clip._parent == This ? $clip : $clip._parent;
   _loc2_.clip = $clip;
   _loc2_.file = $file;
   _loc2_.onLoadError = function($target, $error)
   {
      if($error == "URLNotFound")
      {
         attachMovie("Error_mc","Error_mc",222)._object = this;
      }
      else if($error == "LoadNeverCompleted")
      {
         this.loader.loadClip(this.file,this.clip);
      }
   };
   _loc2_.onLoadComplete = function()
   {
      this.level._visible = true;
      this.level.action = true;
      this.loader.removeListener(this);
      this.loader = null;
      for(var _loc2_ in this)
      {
         delete this[_loc2_];
      }
      false;
   };
   var _loc4_ = new MovieClipLoader();
   _loc2_.loader = _loc4_;
   _loc4_.addListener(_loc2_);
   _loc4_.loadClip($file,$clip);
   return _loc2_;
}
function imgloader($file, $clip)
{
   var _loc3_ = new Object();
   _loc3_.level = $clip._parent == This ? $clip : $clip._parent;
   _loc3_.clip = $clip;
   _loc3_.file = $file;
   _loc3_.onLoadError = function($target, $error)
   {
      if($error == "URLNotFound")
      {
         _global.netoff = true;
         _global.Config.root.rootmc.fmsnote("无法连接网络，请检查网络是否正常！");
      }
      else if($error == "LoadNeverCompleted")
      {
         this.loader.loadClip(this.file,this.clip);
      }
   };
   _loc3_.onLoadComplete = function()
   {
      this.level._visible = true;
      this.level.action = true;
      this.loader.removeListener(this);
      this.loader = null;
      for(var _loc3_ in this)
      {
         delete this[_loc3_];
      }
      _global.netoff = false;
      false;
   };
   var _loc5_ = new MovieClipLoader();
   _loc3_.loader = _loc5_;
   _loc5_.addListener(_loc3_);
   _loc5_.loadClip($file,$clip);
   return _loc3_;
}
function fashionHaveValue($bagitem)
{
   if($bagitem.name == "恶魔的护身符" || $bagitem.name == "天使的护身符")
   {
      _global.alert("特殊物品！" + $bagitem.name);
      return true;
   }
   return false;
}
function paifunc($str)
{
   var _loc2_ = $str;
   for(var _loc4_ in _global.item.bag)
   {
      if(_loc2_.indexOf("," + _global.item.bag[_loc4_].name + ",") > -1)
      {
         _global.alert("背包封号D！");
         zuobilock();
         return undefined;
      }
   }
   for(var _loc5_ in _global.depot)
   {
      if(_loc2_.indexOf("," + _global.depot[_loc5_].name + ",") > -1)
      {
         _global.alert("仓库封号D！");
         zuobilock();
         return undefined;
      }
   }
   for(var _loc3_ in horselist)
   {
      if(_loc2_.indexOf("," + horselist[_loc3_] + ",") > -1)
      {
         _global.alert("坐骑封号D！");
         zuobilock();
         return undefined;
      }
   }
}
function paiback(ret)
{
   if(!isNaN(ret.balance))
   {
      if(ret.balance < 20)
      {
         paifunc(",改名卷,宠物经验之书,魔石,");
      }
      if(ret.balance < 50)
      {
         if(_global.exppc.getvalue() > 30 || _global.losepc.getvalue() > 30)
         {
            _global.alert("不知道什么原因封号D！");
            zuobilock();
         }
         paifunc(",虚化一护,路飞,乌索普,索罗,香吉士,布鲁克,乔巴,罗宾,双倍经验,娜美,弗兰克,火蛟头盔,火蛟手套,火蛟鞋子,火蛟盔甲,火蛟肩膀,火龙头盔,火龙手套,火龙鞋子,火龙盔甲,火龙肩膀,");
      }
      if(ret.balance < 80)
      {
         paifunc(",寒霜手套,寒霜鞋子,寒霜头盔,寒霜肩膀,寒霜盔甲,巫妖头盔,巫妖肩膀,巫妖盔甲,巫妖鞋子,巫妖手套,火龙戒指,火龙项链,");
      }
      if(ret.balance < 90)
      {
         paifunc(",灵魂药剂,天锁斩月,钱袋,恶鬼手套,恶鬼鞋子,恶鬼头盔,恶鬼肩膀,恶鬼盔甲,炎魔手套,炎魔鞋子,炎魔头盔,炎魔肩膀,炎魔盔甲,");
      }
      if(ret.balance < 150)
      {
         paifunc(",紫晶之翼,地狱神兽坐骑,烈焰卡鲁鸭坐骑,可爱卡鲁鸭坐骑,陆行鸟坐骑,");
      }
      if(ret.balance < 200)
      {
         paifunc(",魔界神兽坐骑,火龙之翼,");
      }
      if(ret.balance < 250)
      {
         paifunc(",火蛟弓,火龙剑,");
      }
      if(ret.balance < 300)
      {
         paifunc(",地狱三头犬坐骑,寒霜之翼,寒霜哀伤,巫妖弓,地狱三头犬坐骑,");
      }
      if(ret.balance < 350)
      {
         paifunc(",怒火之翼,");
      }
      if(ret.balance < 400)
      {
         paifunc(",恶鬼巨剑,炎魔之弓,");
      }
      if(ret.balance < 1000)
      {
         paifunc(",大富翁称号,");
      }
      if(ret.balance < 5000)
      {
         paifunc(",小勇士称号,");
      }
      if(ret.balance < 10000)
      {
         paifunc(",铁杆粉丝称号,");
      }
   }
   if(_global.losepc.getvalue() > 1080000 || _global.player.pet["pet" + _global.player.pet.select].atk > 6000 || _global.player.pet["pet" + _global.player.pet.select].lv > 110 || _global.item.fashionperty)
   {
      _global.alert("属性封号！");
      zuobilock();
   }
   else if(_global.item.maxinbag({id:"十字架"}) > 300 || _global.item.maxinbag({id:"幸运石"}) > 249 || _global.item.maxinbag({id:"灵魂药剂"}) > 50 || _global.item.maxinbag({id:"钱袋"}) > 30)
   {
      _global.alert("背包封号A！");
      zuobilock();
   }
   else if(_global.item.maxinbag({id:"飞艇票"}) > 200 || _global.item.maxinbag({id:"月饼"}) > 600 || _global.item.maxinbag({id:"改名卷"}) > 30 || _global.item.maxinbag({id:"宠物经验之书"}) > 300 || _global.item.maxinbag({id:"双倍掉宝"}) > 100)
   {
      _global.alert("背包封号B！");
      zuobilock();
   }
   else if(_global.item.maxindepot({id:"十字架"}) > 300 || _global.item.maxindepot({id:"幸运石"}) > 278 || _global.item.maxindepot({id:"灵魂药剂"}) > 50 || _global.item.maxindepot({id:"钱袋"}) > 30)
   {
      _global.alert("仓库封号A！");
      zuobilock();
   }
   else if(_global.item.maxindepot({id:"飞艇票"}) > 200 || _global.item.maxindepot({id:"月饼"}) > 600 || _global.item.maxindepot({id:"改名卷"}) > 30 || _global.item.maxindepot({id:"宠物经验之书"}) > 300 || _global.item.maxindepot({id:"双倍掉宝"}) > 100)
   {
      _global.alert("仓库封号B！");
      zuobilock();
   }
   else
   {
      for(var _loc4_ in _global.item.bag)
      {
         if((_global.item.bag[_loc4_].name == "明星玩家" || _global.item.bag[_loc4_].name == "盖楼大王") && as.config.getname() || fashionHaveValue(_global.item.bag[_loc4_]))
         {
            _global.alert("背包封号C！");
            zuobilock();
         }
      }
      for(var _loc3_ in _global.depot)
      {
         if((_global.depot[_loc3_].name == "明星玩家" || _global.depot[_loc3_].name == "盖楼大王") && as.config.getname() || fashionHaveValue(_global.depot[_loc3_]))
         {
            _global.alert("仓库封号C！");
            zuobilock();
         }
      }
   }
   if(fireboss2nd())
   {
      _global.alert("打BOSS次数！");
      zuobilock();
   }
   if(This.lock_back && This.lock_zuobi_mc)
   {
      removeMovieClip(This.lock_zuobi_mc);
      This.lock_back = false;
   }
}
function fireboss2nd()
{
   if(_global.bossdie[1] == 0)
   {
      var _loc2_ = ",恶灵肩膀,恶灵鞋子,恶灵手套,恶灵盔甲,恶灵头盔,恶灵之翼,恶灵巨剑,炎鬼肩膀,炎鬼手套,炎鬼盔甲,炎鬼头盔,炎鬼鞋子,炎鬼之弓,寒铁头盔,寒铁盔甲,寒铁手套,寒铁鞋子,寒铁肩膀,寒铁哀伤,火热哀伤,坚甲哀伤,神秘哀伤,黑妖头盔,黑妖盔甲,黑妖手套,黑妖鞋子,黑妖肩膀,黑妖弓,火热妖弓,坚甲妖弓,神秘妖弓,防御宝石,恢复宝石,魔法宝石,神气宝石,生命宝石,寒铁之翼,火热之翼,坚甲之翼,神秘之翼,";
      for(var _loc3_ in _global.item.bag)
      {
         if(_loc2_.indexOf("," + _global.item.bag[_loc3_].name + ",") > -1)
         {
            return true;
         }
      }
      for(var _loc4_ in _global.depot)
      {
         if(_loc2_.indexOf("," + _global.depot[_loc4_].name + ",") > -1)
         {
            return true;
         }
      }
   }
   return false;
}
function zuobilock()
{
}
function ifzuobiFunc()
{
   _global.bridge.getTotalPaiedFun(This,paiback,zuobilock);
}
if(This == undefined)
{
   This = this;
}
_global.Folder = furl != undefined ? furl : "";
_global.netoff = false;
_global.alertdata = "";
swfloader(_global.Folder + "image.swf",This.createEmptyMovieClip("ImageLibraryMc",787));
swfloader(_global.Folder + "voice.swf",This.createEmptyMovieClip("VoiceLibraryMc",788));
swfloader(_global.Folder + "menu.swf",This.createEmptyMovieClip("MenuLibraryMc",790));
var sec = 90;
This.onEnterFrame = function()
{
   var _loc6_ = _root.getBytesLoaded() / _root.getBytesTotal() * 30;
   var _loc5_ = ImageLibraryMc.getBytesLoaded() / ImageLibraryMc.getBytesTotal() * 25;
   var _loc4_ = VoiceLibraryMc.getBytesLoaded() / VoiceLibraryMc.getBytesTotal() * 25;
   var _loc3_ = MenuLibraryMc.getBytesLoaded() / MenuLibraryMc.getBytesTotal() * 20;
   var _loc2_ = int((_loc6_ + _loc5_ + _loc4_ + _loc3_) * 100) / 100;
   loadMc.mc.gotoAndStop(int(_loc2_) + 1);
   loadMc.pcT.text = _loc2_ + "%";
   if(_loc2_ >= 100)
   {
      if(sec > 0)
      {
         sec--;
      }
      else
      {
         delete This.onEnterFrame;
         delete sec;
         nextFrame();
      }
   }
};
stop();
_global.alert = function($text, $lock)
{
   _global.alertdata += $text + "\n";
   if(Key.isDown(17))
   {
      var _loc4_ = _root.createEmptyMovieClip("alertMc",_root.getNextHighestDepth());
      _loc4_.createEmptyMovieClip("mc",0);
      _loc4_.mc.beginFill(0,50);
      _loc4_.mc.moveTo(0,0);
      _loc4_.mc.lineTo(Stage.width,0);
      _loc4_.mc.lineTo(Stage.width,Stage.height);
      _loc4_.mc.lineTo(0,Stage.height);
      _loc4_.mc.lineTo(0,0);
      _loc4_.mc.endFill();
      _loc4_.createTextField("txt",1,0,0,0,0);
      _loc4_.txt.textColor = 10027008;
      _loc4_.txt.autoSize = "center";
      _loc4_.txt.background = true;
      _loc4_.txt.border = true;
      _loc4_.txt.html = true;
      _loc4_.txt.multiline = true;
      _loc4_.txt.selectable = false;
      _loc4_.txt.htmlText = " \n　　" + $text + "　　\n ";
      _loc4_.txt._x = (Stage.width - _loc4_.txt._width) / 2;
      _loc4_.txt._y = (Stage.height - _loc4_.txt._height) / 2;
      _loc4_.mc.useHandCursor = false;
      if($lock)
      {
         _loc4_.mc.onPress = function()
         {
         };
      }
      else
      {
         _loc4_.mc.t = getTimer();
         _loc4_.mc.onPress = function()
         {
            if(getTimer() - this.t < 250)
            {
               this._parent.txt.removeTextField();
               this.clear();
               for(var _loc2_ in this._parent)
               {
                  delete this._parent[_loc2_];
               }
               false;
               removeMovieClip(this._parent);
            }
            this.t = getTimer();
         };
      }
   }
};
