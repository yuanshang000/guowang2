function drawImage($target, $width, $height)
{
   var _loc2_ = $target.getRect($target);
   var _loc1_ = Math.ceil;
   var _loc5_ = _loc1_(_loc2_.xMin);
   var _loc4_ = _loc1_(_loc2_.yMin);
   var _loc3_ = new flash.display.BitmapData(_loc1_($width),_loc1_($height),true,0);
   _loc3_.draw($target,new flash.geom.Matrix(1,0,0,1,- _loc5_,- _loc4_));
   var _loc6_ = {bitmapdata:_loc3_,x:_loc5_,y:_loc4_};
   false;
   false;
   return _loc6_;
}
function systemMenu($arrayobject)
{
   var _loc4_ = new ContextMenu();
   _loc4_.hideBuiltInItems();
   var _loc2_ = 0;
   while(_loc2_ < $arrayobject.length)
   {
      _loc4_.customItems.push(new ContextMenuItem($arrayobject[_loc2_].title,$arrayobject[_loc2_].func));
      _loc2_ = _loc2_ + 1;
   }
   _root.menu = _loc4_;
}
function SD_CallBack($ret)
{
   if($ret.indexOf(" ") > -1)
   {
      var _loc1_ = $ret.split(" ")[0].split("-");
      ServerDay = Number(_loc1_[2]);
      ServerDate = Number(_loc1_[1]) + "-" + ServerDay;
   }
}
function dataChange($data, $save)
{
   var _loc4_ = {ā:"name",á:"max",ǎ:"glow",à:"color",ē:"unknow",é:"value",ě:"valuex",è:"true",ī:"false",í:"format",ǐ:"Number",ì:"String",ō:"Boolean",ó:"Array",ǒ:"Object",ò:"atk",ū:"def",ú:"thump",ǔ:"miss",ù:"speed",ê:"hpmax",ń:"mpmax",ň:"speed"};
   var _loc3_ = String("ＡＢＣＤＥＦＧＨＩＪＫＬＭＮＯＰＱＲＳＴＵＶＷＸＹＺ１２３４５６７８９０！＠＃￥％＆…（）—＋｛｝《》：？").split("");
   var _loc5_ = ["_global->imap->ALLLIST->map_","_global->skill->ALLSKILL->","_global->npc->ALLNPC->","_global->player->pet->","->send->open->","_global->","->study->","->lvmin->","->array->","->been->","Boolean:","Object_^","->tno->","->mno->","Number:","String:","Array_^","unknow,","valuex,","format,","pet0->","color,","value,","hpmax,","mpmax,","thump,","speed,","->cd->","name,","false","glow,","miss,","true","max,","atk,","def,","add,","rhp,","rmp,","hp,","mp,","pc,","cd,","^0^","^1^","^2^","^3^","0^:","1^:","2^:","3^:","^_^","->"];
   var _loc2_ = $data;
   var _loc1_ = 0;
   if($save)
   {
      if(isNaN(Version))
      {
         for(var _loc6_ in _loc4_)
         {
            _loc2_ = _loc2_.split(_loc4_[_loc6_]).join(String(_loc6_));
         }
      }
      else
      {
         _loc2_ = _loc2_.split("^_^undefined^_^").join("^_^");
         _loc1_ = 0;
         while(_loc1_ < _loc3_.length)
         {
            if(_loc2_.indexOf(_loc5_[_loc1_]) > -1)
            {
               _loc2_ = _loc2_.split(_loc5_[_loc1_]).join(_loc3_[_loc1_]);
            }
            _loc1_ = _loc1_ + 1;
         }
      }
   }
   else if(_loc2_.indexOf("ǐ") > -1)
   {
      for(_loc6_ in _loc4_)
      {
         _loc2_ = _loc2_.split(String(_loc6_)).join(_loc4_[_loc6_]);
      }
   }
   else if(_loc2_.indexOf("？") > -1)
   {
      _loc1_ = _loc3_.length - 1;
      while(_loc1_ >= 0)
      {
         if(_loc2_.indexOf(_loc3_[_loc1_]) > -1)
         {
            _loc2_ = _loc2_.split(_loc3_[_loc1_]).join(_loc5_[_loc1_]);
         }
         _loc1_ = _loc1_ - 1;
      }
   }
   return _loc2_;
}
function saveData()
{
   reloadDEF();
   if(_global.gold.getvalue() > 50000000000)
   {
      _global.gold.value = 50000000000 - _global.gold.getvalue();
   }
   if(_global.place.getvalue() > 1000)
   {
      _global.place.value = 1000 - _global.place.getvalue();
   }
   var _loc2_ = [];
   _loc2_.push(["_global.Config.unlock",_global.Config.unlock]);
   _loc2_.push(["_global.Config.unegymh",_global.Config.unegymh]);
   for(var _loc4_ in _global.npc.ALLNPC)
   {
      _loc2_.push(["_global.npc.ALLNPC." + _loc4_ + ".mno",_global.npc.ALLNPC[_loc4_].mno]);
      _loc2_.push(["_global.npc.ALLNPC." + _loc4_ + ".tno",_global.npc.ALLNPC[_loc4_].tno]);
   }
   _loc2_.push(["_global.imap.SITE",_global.imap.SITE]);
   for(_loc4_ in _global.imap.ALLLIST)
   {
      if(_global.imap.ALLLIST[_loc4_].send.open != undefined)
      {
         _loc2_.push(["_global.imap.ALLLIST." + _loc4_ + ".send.open",_global.imap.ALLLIST[_loc4_].send.open]);
      }
      if(_global.imap.ALLLIST[_loc4_].been != undefined)
      {
         _loc2_.push(["_global.imap.ALLLIST." + _loc4_ + ".been",_global.imap.ALLLIST[_loc4_].been]);
      }
      if(_global.imap.ALLLIST[_loc4_].cd != undefined)
      {
         _loc2_.push(["_global.imap.ALLLIST." + _loc4_ + ".cd",_global.imap.ALLLIST[_loc4_].cd]);
      }
   }
   _loc2_.push(["_global.mission.FOLD",_global.mission.FOLD]);
   _loc2_.push(["_global.player.name",_global.player.name]);
   _loc2_.push(["_global.player.equip",_global.player.equip]);
   _loc2_.push(["_global.player.equipitem",_global.player.equipitem]);
   _loc2_.push(["_global.player.quick",_global.player.quick]);
   _loc2_.push(["_global.player.value",_global.player.value]);
   _loc2_.push(["_global.player.valuex",_global.player.valuex]);
   _loc2_.push(["_global.player.select",_global.player.select]);
   _loc2_.push(["_global.player.display",_global.player.display]);
   _loc2_.push(["_global.player.pet.select",_global.player.pet.select]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".chang",_global.player.pet["pet" + _global.player.pet.select].chang]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".lno",_global.player.pet["pet" + _global.player.pet.select].lno]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".lv",_global.player.pet["pet" + _global.player.pet.select].lv]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".exp.value",_global.player.pet["pet" + _global.player.pet.select].exp.value]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".expmax",_global.player.pet["pet" + _global.player.pet.select].expmax]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".atk",_global.player.pet["pet" + _global.player.pet.select].atk]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".thump",_global.player.pet["pet" + _global.player.pet.select].thump]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".added",_global.player.pet["pet" + _global.player.pet.select].added]);
   _loc2_.push(["_global.player.pet.pet" + _global.player.pet.select + ".added0",_global.player.pet["pet" + _global.player.pet.select].added0]);
   if(Net)
   {
      dolist = _global.mission.saveaddmission();
      _loc2_.push(["dolist",dolist]);
   }
   else
   {
      _loc2_.push(["_global.item.MYBAG",_global.item.MYBAG]);
      _loc2_.push(["_global.depot",_global.depot]);
   }
   for(_loc4_ in _global.skill.ALLSKILL[_global.player.select])
   {
      _loc2_.push(["_global.skill.ALLSKILL." + _global.player.select + "." + _loc4_ + ".study",_global.skill.ALLSKILL[_global.player.select][_loc4_].study]);
      _loc2_.push(["_global.skill.ALLSKILL." + _global.player.select + "." + _loc4_ + ".lvmin",_global.skill.ALLSKILL[_global.player.select][_loc4_].lvmin]);
   }
   _loc2_.push(["_global.gold.array",_global.gold.array]);
   _loc2_.push(["_global.place.array",_global.place.array]);
   _loc2_.push(["_global.packs.array",_global.packs.array]);
   _loc2_.push(["_global.losepc.array",_global.losepc.array]);
   _loc2_.push(["_global.exppc.array",_global.exppc.array]);
   _loc2_.push(["_global.packslist",_global.packslist]);
   var _loc3_ = 0;
   while(_loc3_ < _global.horselist.length)
   {
      if(_global.horselist[_loc3_] == undefined || _global.item["get"](_global.horselist[_loc3_]) == undefined)
      {
         _global.horselist.splice(_loc3_,1);
      }
      _loc3_ = _loc3_ + 1;
   }
   _loc2_.push(["_global.horselist",_global.horselist]);
   _loc2_.push(["_global.horselv",_global.horselv]);
   _loc2_.push(["_global.oldmapy",_global.oldmapy]);
   _loc2_.push(["_global.daythings",_global.daythings]);
   _loc2_.push(["Formatting",Formatting]);
   _loc2_.push(["Version",Verfily]);
   _loc2_.push(["_global.bossdie",_global.bossdie]);
   return dataChange(as.iso.save(_loc2_),true);
}
function saveBack(ret)
{
   if(ret)
   {
      var _loc2_ = dataChange(as.iso.save([["_global.item.MYBAG",_global.item.MYBAG],["_global.depot",_global.depot]]),true);
      islogFunc({type:"data_save",title:"itembag",data:_loc2_,savecallbackfunc:saveUpdata,ui:false,index:_global.saveid + 3});
   }
}
function saveUpdata(ret)
{
   if(ret)
   {
      Updatas[_global.saveid] = [];
      Updatas[_global.saveid][0] = _global.ddbback;
      Updatas[_global.saveid][1] = _global.dateback;
      if(Key.isDown(17) && Key.isDown(1))
      {
         _global.alert(_global.saveid + " 保存成功！" + Updatas.join(";"));
      }
      // 同步存档桥下避免回调重入：先取出并清空 gameSaveBack 再调用
      var _gcb = gameSaveBack;
      gameSaveBack = null;
      if(_gcb != undefined && _gcb != null)
      {
         _gcb(true);
      }
      islogFunc({type:"data_save",title:"updata",data:as.iso.save([["Updatas",Updatas]]),savecallbackfunc:null,ui:false,index:7});
   }
}
function loadData($data)
{
   as.iso.load(dataChange($data));
   _global.bridge.getData(This,loadBag,false,_global.saveid + 3);
}
function loadUpdata($ret)
{
   if($ret.data)
   {
      as.iso.load($ret.data);
      if(Key.isDown(17) && Key.isDown(1))
      {
         _global.alert(_global.saveid + " 读取成功！" + Updatas.join(";"));
      }
      if(Updatas[_global.saveid][0])
      {
         _global.ddbback = Updatas[_global.saveid][0];
      }
      if(Updatas[_global.saveid][1])
      {
         _global.dateback = Updatas[_global.saveid][1];
      }
   }
   if(_global.ddbback == undefined || String(_global.ddbback).indexOf("undefined") > -1)
   {
      _global.ddbback = [];
   }
   if(_global.dateback == undefined || String(_global.dateback).indexOf("undefined") > -1)
   {
      _global.dateback = [];
   }
   if(This._currentframe == 7)
   {
      nextFrame();
   }
}
function loadBag($ret)
{
   if($ret.data.length < 100 || $ret.data == undefined || $ret.data == null || $ret.data == "")
   {
      This.attachMovie("LoadErrorNote","LoadErrorNote",This.getNextHighestDepth());
   }
   else
   {
      as.iso.load(dataChange($ret.data));
      if(Version > Verfily)
      {
         This.attachMovie("VersionErrorNote","VersionErrorNote",This.getNextHighestDepth());
         return undefined;
      }
      var _loc4_ = false;
      for(var _loc5_ in _global.player.equip)
      {
         if(_global.item.bag[_global.player.equip[_loc5_]] == undefined && _global.player.equipitem == undefined)
         {
            _loc4_ = true;
            break;
         }
         if(_global.item.bag[_global.player.equip[_loc5_]] == undefined && _global.player.equipitem[_loc5_].name != undefined)
         {
            for(var _loc3_ in _global.player.equipitem)
            {
               _global.item.addinbag(_global.player.equipitem[_loc3_]);
            }
            break;
         }
      }
      if(_loc4_)
      {
         for(_loc5_ in _global.player.equip)
         {
            _global.player.equip[_loc5_] = null;
         }
         for(var _loc6_ in _global.player.valuex)
         {
            _global.player.valuex[_loc6_] = 0;
         }
      }
      reloadDEF();
      _global.gold.value = 0;
      _global.place.value = 0;
      if(dolist != undefined && dolist != null && dolist instanceof Object)
      {
         for(_loc5_ in dolist)
         {
            _global.mission.loadaddmission(dolist[_loc5_]);
         }
         dolist = {};
      }
      var _loc2_ = 0;
      while(_loc2_ < _global.horselist.length)
      {
         if(_global.horselist[_loc2_] == undefined || _global.item["get"](_global.horselist[_loc2_]) == undefined)
         {
            _global.horselist.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ + 1;
      }
      _global.player.valuex.speed = 0;
      for(_loc5_ in _global.player.equip)
      {
         if(_global.player.equip[_loc5_] != null && !isNaN(_global.item.bag[_global.player.equip[_loc5_]].value.speed.value))
         {
            _global.player.valuex.speed += Number(_global.item.bag[_global.player.equip[_loc5_]].value.speed.value);
         }
      }
      if(_global.imap.y == 3)
      {
         if(_global.imap.x > 26)
         {
            _global.imap.y = 3;
            _global.imap.x = 13;
         }
      }
      else if(_global.imap.y == 2)
      {
         if(_global.imap.x >= 5)
         {
            _global.imap.y = 3;
            _global.imap.x = 17;
         }
         else
         {
            _global.imap.y = 0;
            _global.imap.x = 8;
         }
      }
      else if(_global.imap.y == 1)
      {
         _global.imap.y = 0;
         _global.imap.x = 0;
      }
      if(This._currentframe < 7)
      {
         This.gotoAndStop(7);
      }
   }
}
function hpMax()
{
   _global.player.hpmax = - _global.player.hpmax;
   _global.player.mpmax = - _global.player.mpmax;
   var _loc2_ = 100 + _global.skill["get"](_global.player.select).强身健体.lvmin * 20;
   var _loc3_ = 100 + _global.player.lv * 10;
   if(_global.player.select == 0)
   {
      _loc2_ += _global.player.lv * 20;
   }
   else if(_global.player.select == 1)
   {
      _loc2_ += _global.player.lv * 10;
   }
   if(_global.player.pet.select == 0)
   {
      _loc2_ += _loc2_ * [5,10,15,20,25][_global.player.pet["pet" + _global.player.pet.select].lno] / 100 >> 0;
   }
   else if(_global.player.pet.select == 2)
   {
      _loc3_ += _loc3_ * [5,10,15,20,25][_global.player.pet["pet" + _global.player.pet.select].lno] / 100 >> 0;
   }
   _global.player.hpmax = _loc2_;
   _global.player.mpmax = _loc3_;
}
function shoplistcallback($obj)
{
   if(_global.item.full)
   {
      _global.Config.root.rootmc.bagisfull();
      return undefined;
   }
   if($obj == null)
   {
      return undefined;
   }
   var _loc2_ = undefined;
   var _loc3_ = undefined;
   var _loc4_ = 0;
   while(_loc4_ < Number($obj.itemNum))
   {
      _loc3_ = new Object();
      _loc2_ = $obj["item" + _loc4_];
      _loc3_.id = _loc2_.title;
      _loc3_.unknow = true;
      _loc3_.color = 1;
      _loc3_.value = new Object();
      _loc3_.valuex = new Object();
      for(var _loc10_ in _loc2_.keys)
      {
         switch(String(_loc10_))
         {
            case "数量":
               _loc3_.max = Number(_loc2_.keys[_loc10_]);
               break;
            case "血量":
               _loc3_.value.hpmax = {value:Number(String(_loc2_.keys[_loc10_]).split("%")[0]),pc:String(_loc2_.keys[_loc10_]).indexOf("%") > -1};
               break;
            case "魔法量":
               _loc3_.value.mpmax = {value:Number(String(_loc2_.keys[_loc10_]).split("%")[0]),pc:String(_loc2_.keys[_loc10_]).indexOf("%") > -1};
               break;
            case "攻击力":
               _loc3_.value.atk = {value:Number(String(_loc2_.keys[_loc10_]).split("%")[0]),pc:String(_loc2_.keys[_loc10_]).indexOf("%") > -1};
               break;
            case "防御力":
               _loc3_.value.def = {value:Number(String(_loc2_.keys[_loc10_]).split("%")[0]),pc:String(_loc2_.keys[_loc10_]).indexOf("%") > -1};
               break;
            case "暴击率":
               _loc3_.value.thump = {value:Number(String(_loc2_.keys[_loc10_]).split("%")[0]),pc:false};
               break;
            case "躲闪率":
               _loc3_.value.miss = {value:Number(String(_loc2_.keys[_loc10_]).split("%")[0]),pc:false};
               break;
            case "速度":
               _loc3_.value.speed = {value:Number(String(_loc2_.keys[_loc10_]).split("%")[0]),pc:false};
         }
      }
      if(_loc3_.max == undefined || isNaN(_loc3_.max))
      {
         _loc3_.max = 1;
      }
      _global.item.addinbag(_loc3_);
      islogFunc({type:"shop_del",id:_loc2_.proId,callbackfunc:null,errorfunc:null});
      _loc4_ = _loc4_ + 1;
   }
}
function shopcallback()
{
   islogFunc({type:"shop_list",max:10,page:0,callbackfunc:shoplistcallback,errorfunc:null});
}
function petChangeFormat()
{
   _global.player.petchange();
   for(var _loc2_ in _global.skill.ALLSKILL[_global.player.select])
   {
      if(!_global.skill.ALLSKILL[_global.player.select][_loc2_].type)
      {
         _global.skill.ALLSKILL[_global.player.select][_loc2_].study = false;
         _global.skill.ALLSKILL[_global.player.select][_loc2_].lvmin = 0;
      }
   }
   if(_global.player.select == 0)
   {
      _global.item.addinbag(as.config.getlose("传说猎魔剑"));
   }
   else if(_global.player.select == 1)
   {
      _global.item.addinbag(as.config.getlose("传说雅典娜弓"));
   }
   hpMax();
   _global.gameSave();
}
function createSend($y, $x, $load)
{
   attachMovie(!!$load ? $load : "Send_ani","Send_ani_mc",786);
   Send_ani_mc.xx = $x;
   Send_ani_mc.yy = $y;
}
function createExcess($x)
{
   if(healthmc.Mofengjie_mc)
   {
      healthmc.attach("Mofengjie_mc");
   }
   if(TalkMc)
   {
      removeMovieClip(TalkMc);
      rootmc.Player.action = false;
   }
   if(Excess_mc == null)
   {
      attachMovie("Excess_mc","Excess_mc",785).mapid = $x;
   }
}
function createQuick($skill, $id)
{
   attachMovie("Quick_set","Quick_set",784);
   Quick_set.skill = $skill;
   Quick_set.name = $id;
}
function sendToHome($y, $x)
{
   if(healthmc.Mofengjie_mc)
   {
      healthmc.attach("Mofengjie_mc");
   }
   if(TalkMc)
   {
      removeMovieClip(TalkMc);
      rootmc.Player.action = false;
   }
   _global.oldmapy = _global.imap.y;
   rootmc.Player.action = false;
   rootmc.Pet.action = false;
   rootmc.Player.sleep = true;
   rootmc.Player.attachMovie("Gohome_mc","Gohome_mc",789);
   rootmc.Pet.attachMovie("Gohome_mc","Gohome_mc",789);
   rootmc.GoHome.act = true;
   rootmc.GoHome.y = $y;
   rootmc.GoHome.x = $x;
}
function changeName()
{
   _global.Config.root.healthmc.attach("Changename_mc");
}
function attachNote($id)
{
   var _loc3_ = typeof $id != "string" ? attachMovie($id,$id,765) : createEmptyMovieClip($id,765);
   if(typeof $id == "string")
   {
      _loc3_.attachBitmap(_global.Image_List[$id],0);
   }
   _loc3_.attachMovie("Effect_mov","Effectmc",766);
   maskmc.act = false;
   return _loc3_;
}
function reloadATK()
{
   _global.player.atk = - _global.player.atk;
   _global.player.atk = 10;
   var _loc3_ = undefined;
   if(_global.player.select == 0)
   {
      _global.player.atk = _global.player.lv * 3;
      _loc3_ = _global.skill.ALLSKILL[_global.player.select].剑术大师.lvmin;
   }
   else
   {
      _global.player.atk = _global.player.lv * 5;
      _loc3_ = _global.skill.ALLSKILL[_global.player.select].箭术大师.lvmin;
   }
   _global.player.atk = _loc3_ * 10;
   if(_global.player.pet["pet" + _global.player.pet.select].chang)
   {
      var _loc2_ = int(_global.player.pet["pet" + _global.player.pet.select].lv / 10);
      _loc2_ = _loc2_ <= 4 ? _loc2_ : 4;
      _global.player.atk = _loc2_ * 50 + 50;
   }
   _global.alert("atk: " + _global.player.pet.select + ";" + _global.player.pet["pet" + _global.player.pet.select].chang + ";" + _loc3_ + ";" + _global.player.pet["pet" + _global.player.pet.select].lv + ";" + _global.player.atk + ";" + _global.player.valuex.atk);
}
function reloadDEF()
{
   _global.player.def = - _global.player.def;
   _global.player.def = _global.player.lv * 2;
   if(_global.player.pet.select == 3)
   {
      var _loc2_ = int(_global.player.pet["pet" + _global.player.pet.select].lv / 10);
      _loc2_ = _loc2_ <= 4 ? _loc2_ : 4;
      _global.player.pet["pet" + _global.player.pet.select].added = [10,60,150,280,430][_loc2_];
      if(!isNaN(_global.player.pet["pet" + _global.player.pet.select].added))
      {
         _global.player.def = _global.player.pet["pet" + _global.player.pet.select].added;
      }
   }
   reloadSPEED();
   hpMax();
   reloadATK();
   _global.player.maxlock();
}
function reloadSPEED()
{
   _global.player.speed = - _global.player.speed;
   var _loc4_ = 100;
   if(_global.player.pet.select == 1)
   {
      var _loc2_ = int(_global.player.pet["pet" + _global.player.pet.select].lv / 10);
      _loc2_ = !(isNaN(_loc2_) || _loc2_ < 0) ? (_loc2_ <= 4 ? _loc2_ : 4) : 0;
      _global.player.pet["pet" + _global.player.pet.select].added = [20,40,60,80,100][_loc2_];
      _loc4_ += [20,40,60,80,100][_loc2_];
   }
   var _loc3_ = _global.skill.ALLSKILL[_global.player.select].迅捷之术.lvmin;
   _loc3_ = !isNaN(_loc3_) ? _loc3_ : 0;
   _loc4_ += _loc3_ * (_global.player.select != 0 ? 2 : 1);
   _global.player.speed = _loc4_;
}
stop();
_global.Config = {music:true,voice:true,quality:2,root:this,width:940,height:600,app:false,lvup:false,depot:false,lock:false,unlock:false,egymh:false,unegymh:false,wcolor:false,bcolor:false};
createEmptyMovieClip("maskmc",789).attachBitmap(new flash.display.BitmapData(_global.Config.width,_global.Config.height),0);
setMask(maskmc);
maskmc.act = true;
maskmc.onEnterFrame = function()
{
   if(this.act)
   {
      for(var _loc3_ in this._parent)
      {
         if(typeof this._parent[_loc3_] == "movieclip" && this._parent[_loc3_].func != undefined)
         {
            this._parent[_loc3_].func();
         }
      }
      false;
   }
   if(Key.isDown(32) && _global.Config.root.CityNote)
   {
      this.act = true;
      removeMovieClip(_global.Config.root.CityNote);
   }
};
_global.Image_List = new Object();
_global.Image_List.empty = new flash.display.BitmapData(50,50,true,0);
_global.Image_List.hpbar = new flash.display.BitmapData(60,4,false,4294953984);
_global.Image_List.hpbarbg = new flash.display.BitmapData(62,6,false,4281545523);
var i = 0;
while(i < ImageLibraryMc.LIST.length)
{
   _global.Image_List[ImageLibraryMc.LIST[i].load] = ImageLibraryMc["get"](ImageLibraryMc.LIST[i].load);
   i++;
}
_global.Voice_List = new Object();
i = 0;
while(i < VoiceLibraryMc.LIST.length)
{
   _global.Voice_List[VoiceLibraryMc.LIST[i].load] = {id:VoiceLibraryMc.getSound(VoiceLibraryMc.LIST[i].load,VoiceLibraryMc.LIST[i].channel),sid:i};
   i++;
}
delete i;
_global.playSound = function($name)
{
   var _loc2_ = VoiceLibraryMc.LIST[_global.Voice_List[$name].sid];
   VoiceLibraryMc.setSound(_global.Voice_List[$name].id,{type:"play",seek:_loc2_.seek,times:_loc2_.times,loop:_loc2_.loop,volume:_loc2_.volume});
   false;
};
_global.stopSound = function($name)
{
   VoiceLibraryMc.setSound(_global.Voice_List[$name].id,{type:"stop"});
};
_global.newVolume = function($id, $volume)
{
   VoiceLibraryMc.newVolume($id,$volume);
};
if(Net)
{
   systemMenu([{title:"传动力工作室版权所有",func:menuFunc},{title:"联系电话：0517-85188898",func:menuFunc}]);
}
_global.bridge.getServerTime(this,SD_CallBack);
var ServerDay = 0;
var ServerDate = "";
var Formatting = true;
_global.Setting = {saveTimer:0};
_global.myso = as.iso.create("_gwdys_2.52nd_");
_global.saveid = 0;
_global.player = new as.player();
_global.npc = new as.npc();
_global.imap = new as.imap();
_global.mission = new as.mission();
var dolist;
_global.icom = new as.icom();
_global.item = new as.item();
_global.depot = {};
_global.store = new as.store(_global.item);
_global.skill = new as.skill();
_global.gold = as.ino.encrypt(0);
_global.place = as.ino.encrypt(0);
_global.packs = as.ino.encrypt(9000);
_global.packslist = null;
_global.losepc = as.ino.encrypt(0);
_global.exppc = as.ino.encrypt(0);
_global.oldmapy = 0;
_global.horselist = [];
_global.horselv = 0;
_global.daythings = [];
_global.bossdie = [0,0,0];
_global.ddbback = [false,false,false,false,false,false,false];
_global.dateback = [];
var Version = 2.62;
var Verfily = 2.62;
var Updatas = [[],[],[]];
var gameSaveBack;
_global.gameSave = function($callbackfunc)
{
   if(Net)
   {
      ifzuobiFunc();
      System.useCodepage = false;
      if($callbackfunc)
      {
         gameSaveBack = $callbackfunc;
      }
      islogFunc({type:"data_save",title:_global.player.name + "_" + _global.player.select + "_" + (_global.player.lv + 1),data:saveData(),savecallbackfunc:saveBack,ui:false,index:_global.saveid});
   }
   else
   {
      _global.myso.data["Id_" + _global.saveid] = {title:_global.player.name + "_" + _global.player.select + "_" + (_global.player.lv + 1),data:saveData()};
      _global.myso.flush();
   }
};
_global.gameLoad = function($func)
{
   if(Net)
   {
      islogFunc({type:"data_load",loadcallbackfunc:($func != undefined ? $func : null),ui:false,index:_global.saveid});
   }
   else
   {
      loadData(_global.myso.data["Id_" + _global.saveid].data);
      This.gotoAndStop(7);
   }
};
