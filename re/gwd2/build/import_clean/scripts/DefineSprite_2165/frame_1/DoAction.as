function gohomefunc()
{
   if(GoHome.act)
   {
      if(GoHome.tim > 0)
      {
         GoHome.tim--;
      }
      else if(Player.mc._xscale > 0)
      {
         if(Math.abs(Player.mc._xscale) == 10)
         {
            Player.isrelife = true;
            Player.attachMovie("Gohome_ani","Gohome_ani",789);
            Pet.attachMovie("Gohome_ani","Gohome_ani",789);
            _global.imap.y = GoHome.y;
            _global.Config.root.createExcess(GoHome.x);
         }
         Player.mc._xscale -= 10;
         Pet.mc._xscale = Player.mc._xscale;
         Player.shadowmc._alpha = Pet.shadowmc._alpha = Player.mc._xscale;
      }
      else
      {
         removeMovieClip(Player.Gohome_mc);
         removeMovieClip(Pet.Gohome_mc);
         GoHome.tim = 30;
         GoHome.act = false;
      }
   }
}
function CutImage($data, $sx, $sy, $width, $height)
{
   var _loc1_ = new flash.display.BitmapData($width,$height,true,0);
   _loc1_.copyPixels($data,new flash.geom.Rectangle($sx,$sy,$width,$height),new flash.geom.Point(0,0));
   return _loc1_;
}
function ReverseImage($bitmapdata)
{
   var _loc4_ = new flash.display.BitmapData($bitmapdata.width,$bitmapdata.height);
   var _loc1_ = $bitmapdata.width - 1;
   var _loc3_ = 0;
   while(_loc1_ >= 0)
   {
      _loc4_.copyPixels($bitmapdata,new flash.geom.Rectangle(_loc3_++,0,1,$bitmapdata.height),new flash.geom.Point(_loc1_,0));
      _loc1_ = _loc1_ - 1;
   }
   false;
   false;
   return _loc4_;
}
function MergeMap($width, $height, $array)
{
   var _loc5_ = new flash.display.BitmapData($width,$height,true,0);
   var _loc4_ = 0;
   var _loc7_ = 0;
   var _loc3_ = undefined;
   var _loc2_ = 0;
   while(_loc2_ < $array.length)
   {
      _loc3_ = !$array[_loc2_].scale ? _global.Image_List[$array[_loc2_].id] : ReverseImage(_global.Image_List[$array[_loc2_].id]);
      _loc7_ = _loc4_ + _loc3_.width <= _loc5_.width ? _loc3_.width : _loc5_.width - _loc4_;
      _loc5_.copyPixels(_loc3_,new flash.geom.Rectangle(0,0,_loc7_,_loc3_.height),new flash.geom.Point(_loc4_,0));
      _loc4_ += _loc7_;
      if(_loc4_ >= _loc5_.width)
      {
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   false;
   return _loc5_;
}
function FillBar($fill32)
{
   return new flash.display.BitmapData(30,3,false,$fill32);
}
function FormatMap()
{
   bgmc._visible = true;
   while(MapCOM.length > 0)
   {
      removeMovieClip(MapCOM[0]);
      MapCOM.shift();
   }
   while(MapOBJ.length > 0)
   {
      removeMovieClip(MapOBJ[0]);
      MapOBJ.shift();
   }
   MapConfig = _global.imap["get"]("map_" + _global.imap.y + "_" + _global.imap.x);
   MapConfig.cd = !isNaN(MapConfig.cd) ? MapConfig.cd : 0;
   if(MapConfig.send.open != undefined)
   {
      MapConfig.send.open = true;
   }
   MapConfig.been = true;
   if(MapConfig.music != null && MapMusic != MapConfig.music)
   {
      stopAllSounds();
      if(typeof MapConfig.music == "string")
      {
         _global.playSound(MapConfig.music);
      }
      else
      {
         var _loc3_ = 0;
         while(_loc3_ < MapConfig.music.length)
         {
            _global.playSound(MapConfig.music[_loc3_]);
            _loc3_ = _loc3_ + 1;
         }
      }
      MapMusic = MapConfig.music;
   }
   MapComMax = MapConfig.out;
   MapBossLock = false;
   var _loc5_ = undefined;
   var _loc4_ = 0;
   Player.shadowmc._y = MapConfig.rect.up + (MapConfig.rect.down - MapConfig.rect.up) / 2;
   Player._y = Player.shadowmc._y;
   if(MapConfig.map.back.length < 2)
   {
      _loc5_ = _global.imap.copyfill(!MapConfig.map.back[0].scale ? _global.Image_List[MapConfig.map.back[0].id] : ReverseImage(_global.Image_List[MapConfig.map.back[0].id]),_global.Config.width,_global.Config.height);
   }
   else
   {
      _loc5_ = MergeMap(_global.Config.width,_global.Config.height,MapConfig.map.back);
   }
   bgmc.attachBitmap(_loc5_,0);
   if(MapConfig.map.backani != null)
   {
      bgmc.attachMovie(MapConfig.map.backani,"backani",1);
   }
   else if(bgmc.backani)
   {
      removeMovieClip(bgmc.backani);
   }
   if(MapConfig.map.scene.length < 2)
   {
      _loc5_ = !MapConfig.map.scene[0].scale ? _global.Image_List[MapConfig.map.scene[0].id] : ReverseImage(_global.Image_List[MapConfig.map.scene[0].id]);
   }
   else
   {
      _loc4_ = 0;
      _loc3_ = 0;
      while(_loc3_ < MapConfig.map.scene.length)
      {
         _loc4_ += _global.Image_List[MapConfig.map.scene[_loc3_].id].width;
         _loc3_ = _loc3_ + 1;
      }
      false;
      _loc4_ = _loc4_ <= 3000 ? _loc4_ : 3000;
      _loc5_ = MergeMap(_loc4_,_global.Config.height,MapConfig.map.scene);
   }
   bgmc.scene.attachBitmap(_loc5_,0);
   MapWidth = _loc5_.width;
   bgmc.scene.w = MapWidth;
   bgmc.scene._y = MapConfig.map.scene_y;
   if(MapConfig.map.sceneani != null)
   {
      bgmc.scene.attachMovie(MapConfig.map.sceneani,"sceneani",1);
   }
   else if(bgmc.scene.sceneani)
   {
      removeMovieClip(bgmc.scene.sceneani);
   }
   gamemc._y = bgmc.scene._y;
   if(_global.player.lv < MapConfig.lv)
   {
      bgmc.scene.attachMovie("Map_lock_prompt","Map_lock_prompt",2,{_x:MapWidth - 20,_y:MapConfig.rect.up}).T.htmlText = "<font color=\"#ffff00\">" + (MapConfig.lv + 1) + "</font>级区域";
      bgmc.scene.Map_lock_prompt.remove = false;
      bgmc.scene.Map_lock_prompt.lv = MapConfig.lv;
      bgmc.scene.Map_lock_prompt.func = function()
      {
         if(_global.player.lv >= this.lv)
         {
            this.remove = true;
         }
      };
      MapOBJ.push(bgmc.scene.Map_lock_prompt);
   }
   _loc4_ = int(MapWidth * 1.2);
   _loc4_ = _loc4_ <= 3000 ? _loc4_ : 3000;
   if(MapConfig.map.center.length < 2)
   {
      _loc5_ = CutImage(!MapConfig.map.center[0].scale ? _global.Image_List[MapConfig.map.center[0].id] : ReverseImage(_global.Image_List[MapConfig.map.center[0].id]),0,0,_loc4_,_global.Image_List[MapConfig.map.center[0].id].height);
   }
   else
   {
      _loc5_ = MergeMap(_loc4_,_global.Config.height,MapConfig.map.center);
   }
   bgmc.createEmptyMovieClip("center",2).attachBitmap(_loc5_,MapConfig.map.centerani_z != 0 ? 0 : 1);
   bgmc.center._y = MapConfig.map.center_y;
   if(MapConfig.map.centerani != null)
   {
      bgmc.center.attachMovie(MapConfig.map.centerani,"centerani",!isNaN(MapConfig.map.centerani_z) ? MapConfig.map.centerani_z : 1)._y = MapConfig.map.centerani_y;
   }
   else if(bgmc.center.centerani)
   {
      removeMovieClip(bgmc.center.centerani);
   }
   _loc4_ = int(MapWidth * 1.4);
   _loc4_ = _loc4_ <= 3000 ? _loc4_ : 3000;
   if(MapConfig.map.top.length < 2)
   {
      _loc5_ = CutImage(!MapConfig.map.top[0].scale ? _global.Image_List[MapConfig.map.top[0].id] : ReverseImage(_global.Image_List[MapConfig.map.top[0].id]),0,0,_loc4_,_global.Image_List[MapConfig.map.top[0].id].height);
   }
   else
   {
      _loc5_ = MergeMap(_loc4_,_global.Config.height,MapConfig.map.top);
   }
   topmc.createEmptyMovieClip("pp",0)._y = gamemc._y;
   topmc.createEmptyMovieClip("mc",1).attachBitmap(_loc5_,0);
   topmc.mc._alpha = 75;
   topmc.mc._y = _global.Config.height - _loc5_.height + MapConfig.map.top_y;
   if(MapConfig.map.topani != null)
   {
      topmc.attachMovie(MapConfig.map.topani,"topani",2);
   }
   else if(topmc.topani)
   {
      removeMovieClip(topmc.topani);
   }
   false;
   false;
   MapConfig.rect.left = MapConfig.rect.left >= 20 ? MapConfig.rect.left : 20;
   MapConfig.rect.right = MapConfig.rect.right <= MapWidth - 20 ? MapConfig.rect.right : MapWidth - 20;
   CreateNPC();
   CreateCOM();
}
function JumpMap($id)
{
   var _loc2_ = $id < _global.imap.x;
   _global.imap.x = !isNaN($id) ? Number($id) : 0;
   FormatMap();
   Player.shadowmc._x = !_loc2_ ? 20 : MapWidth - 20;
   Player.shadowmc._y = MapConfig.rect.up + (MapConfig.rect.down - MapConfig.rect.up) / 2;
   AlignCenter();
   MoveLock(Player);
   Player._xscale = !_loc2_ ? Math.abs(Player._xscale) : - Math.abs(Player._xscale);
   Player._x = Player.shadowmc._x;
   Player._y = Player.shadowmc._y;
   Player.action = true;
   Player._visible = true;
   Pet._xscale = Player._xscale;
   Pet.shadowmc._x = Player._x + (Player._xscale <= 0 ? 50 : -50);
   Pet.shadowmc._y = Player._y;
   Pet._visible = true;
   Pet._x = Pet.shadowmc._x;
   Pet._y = Pet.shadowmc._y;
   Pet.mc.pet.gotoAndStop(1);
   Pet.action = true;
   Pet.enemy = Player;
   Player.mc._xscale = Pet.mc._xscale = 100;
   false;
   if(_global.Config.root.Draw_Ani_Mc)
   {
      removeMovieClip(_global.Config.root.Draw_Ani_Mc);
   }
   if(Player.isrelife)
   {
      Player._xscale = 100;
      Player.shadowmc._x = 300;
      Player._x = Player.shadowmc._x;
      _global.player.hp = _global.player.getvalue("hpmax") - _global.player.hp;
      Player.act = true;
      Player.sleep = false;
      Player.mc.skin.gotoAndStop(1);
      delete Player.isrelife;
   }
   if(MapConfig.home)
   {
      _global.imap.formatCd();
      _global.gameSave();
   }
}
function SendToMap($y, $x)
{
   _global.imap.y = !isNaN($y) ? Number($y) : 0;
   _global.imap.x = !isNaN($x) ? Number($x) : 0;
   FormatMap();
   Player.shadowmc._x = 300;
   Player.shadowmc._y = MapConfig.rect.up + (MapConfig.rect.down - MapConfig.rect.up) / 2;
   Player._x = Player.shadowmc._x;
   Player._y = Player.shadowmc._y;
   Player._xscale = 100;
   Player.act = true;
   Player.sleep = false;
   Player.action = true;
   Player.mode = "move";
   Player.mc.skin.gotoAndStop(1);
   Pet._visible = true;
   Pet._xscale = 100;
   Pet.action = true;
   Pet.enemy = Player;
   Pet.shadowmc._x = Player._x + (Player._xscale <= 0 ? 50 : -50);
   Pet.shadowmc._y = Player._y;
   Pet._x = Pet.shadowmc._x;
   Pet._y = Pet.shadowmc._y;
   Pet.mc.pet.gotoAndStop(1);
   Player.mc._xscale = Pet.mc._xscale = 100;
   if(_global.Config.root.Draw_Ani_Mc)
   {
      removeMovieClip(_global.Config.root.Draw_Ani_Mc);
   }
   _global.gameSave();
}
function CreateNPC()
{
   var _loc4_ = undefined;
   var _loc5_ = 0;
   while(_loc5_ < MapConfig.npc.length)
   {
      _loc4_ = _global.npc.create(bgmc.scene,topmc.gs++,MapConfig.npc[_loc5_].name);
      _loc4_.attach(_global.Image_List[_loc4_.data.image]);
      _loc4_.createEmptyMovieClip("shadow_mc",0).attachBitmap(_global.Image_List.SHADOW,0);
      _loc4_.shadow_mc._x = (- _loc4_.shadow_mc._width) / 2;
      _loc4_.shadow_mc._y = (- _loc4_.shadow_mc._height) / 2;
      _loc4_._x = MapConfig.npc[_loc5_].x;
      _loc4_._y = MapConfig.npc[_loc5_].y;
      _loc4_.aid = MapConfig.npc[_loc5_].aid;
      _loc4_.activity = true;
      _loc4_.onPress = function()
      {
         if(this.activity && Player.mode == "move" && Math.abs(this._x - Player._x) < 100 && Math.abs(this._y - Player._y) < 30)
         {
            _parent.attachMovie("Talk_mc","TalkMc",71).target = this;
            this.activity = false;
            Player.action = false;
            Player.mc.skin.gotoAndStop(1);
         }
      };
      _loc4_.casefunc = function()
      {
         var _loc3_ = _global.mission.paymission(this);
         if(_loc3_ != null)
         {
            this.attachMovie("Wenhao_mc","fuhaomc",123,{_x:0,_y:this.namemc._y});
         }
         else if(this.data.type == "MISSION" && this.data.mno >= 0)
         {
            this.attachMovie("Tanhao_mc","fuhaomc",123,{_x:0,_y:this.namemc._y});
         }
         else
         {
            removeMovieClip(this.fuhaomc);
         }
      };
      _loc4_.casefunc();
      MapOBJ.push(_loc4_);
      _loc5_ = _loc5_ + 1;
   }
   false;
   false;
}
function CreateBOSS($config, $no)
{
   var _loc1_ = newMonster($config);
   _loc1_._alpha = 100;
   _loc1_.isboss = true;
   _loc1_.harden = true;
   MapCOM.push(_loc1_);
   var _loc2_ = topmc.attachMovie("Bosshpbar_mc","bar_" + topmc.gs,topmc.gs++,{_x:180,_y:80 + $no * 52});
   _loc2_.target = _loc1_;
   MapOBJ.push(_loc2_);
   MapComMax--;
   MapBossLock = true;
}
function CreateCOM()
{
   var _loc2_ = undefined;
   var _loc3_ = undefined;
   var _loc1_ = 0;
   if(MapComMax > 0)
   {
      if(MapConfig.boss.length > 0 && MapConfig.cd < 1)
      {
         _loc1_ = 0;
         while(_loc1_ < MapConfig.boss.length)
         {
            CreateBOSS(MapConfig.boss[_loc1_],_loc1_);
            _loc1_ = _loc1_ + 1;
         }
      }
      while(MapCOM.length < MapConfig.max && MapComMax > 0 && MapConfig.com.length > 0)
      {
         _loc1_ = random(MapConfig.com.length);
         _loc2_ = newMonster(MapConfig.com[_loc1_]);
         MapCOM.push(_loc2_);
         MapComMax--;
      }
   }
   false;
   false;
   false;
}
function CreateName($target, $depth, $name)
{
   var _loc1_ = $target.createEmptyMovieClip("nameT",$depth);
   _loc1_.createTextField("T",0,0,0,0,0);
   _loc1_.T.autoSize = "left";
   _loc1_.T.html = true;
   _loc1_.T.htmlText = $target._parent.team <= 0 ? $name : "<font color=\"#ccccff\">Lv." + ($target._parent.lv + 1) + "</font> " + $name;
   _loc1_.T.filters = [new flash.filters.GlowFilter(0,100,3,3,3,1,false,false)];
   var _loc2_ = new flash.display.BitmapData(Math.ceil(_loc1_.T._width),Math.ceil(_loc1_.T._height),true,0);
   _loc2_.draw(_loc1_);
   _loc1_.T.filters = null;
   _loc1_.T.removeTextField();
   _loc1_.attachBitmap(_loc2_,0);
   return _loc1_;
}
function CreateEffect($target, $load)
{
   var _loc1_ = bgmc.scene.attachMovie($load,"effect_" + topmc.gs,topmc.gs++);
   _loc1_._xscale = $target._xscale;
   _loc1_._x = $target._x;
   _loc1_._y = $target._y;
   _loc1_.remove = false;
   MapOBJ.push(_loc1_);
   return _loc1_;
}
function CreateShadow($target)
{
   $target.shadowmc = bgmc.scene.createEmptyMovieClip("shadow_" + topmc.gs,topmc.gs++);
   $target.shadowmc.createEmptyMovieClip("img",0).attachBitmap(_global.Image_List.SHADOW,0);
   $target.shadowmc.img._x = (- $target.shadowmc.img._width) / 2;
   $target.shadowmc.img._y = (- $target.shadowmc.img._height) / 2;
   $target.shadowmc._x = $target._x;
   $target.shadowmc._y = $target._y;
   return $target.shadowmc;
}
function CreateHPbar($target)
{
   var _loc3_ = $target.createEmptyMovieClip("hpbarmc",11);
   _loc3_.attachBitmap(_global.Image_List.hpbarbg,0);
   _loc3_.createEmptyMovieClip("mc",1);
   _loc3_.mc._x = 1;
   _loc3_.mc._y = 1;
   _loc3_.mc.attachBitmap(_global.Image_List.hpbar,0);
   _loc3_.xx = - int(_global.Image_List.hpbarbg.width / 2);
   _loc3_._x = _loc3_.xx;
   _loc3_._y = - $target._height - 5;
   _loc3_.func = function()
   {
      this.mc._xscale = this._parent.value.hp / this._parent.value.hpmax * 100;
      this._xscale = this._parent._xscale;
      this._x = this._xscale <= 0 ? - this.xx : this.xx;
   };
}
function CreateText($target, $bitmapdata)
{
   var _loc2_ = topmc.pp.createEmptyMovieClip("txt_" + topmc.gs,topmc.gs++);
   _loc2_.createEmptyMovieClip("mc",0).attachBitmap($bitmapdata,0);
   _loc2_.mc._x = (- $bitmapdata.width) / 2;
   _loc2_._x = $target._x;
   _loc2_._y = int($target._y - $target._width / 1.5);
   _loc2_._y = _loc2_._y >= $target._y - 150 ? _loc2_._y : $target._y - 150;
   _loc2_.tim = 45;
   _loc2_._xscale = _loc2_._yscale = 0;
   _loc2_.remove = false;
   _loc2_.func = function()
   {
      if(this._xscale < 100)
      {
         this._xscale += 24;
         this._yscale = this._xscale;
      }
      else
      {
         this._xscale = this._yscale = 100;
      }
      if(this.tim > 0)
      {
         this.tim = this.tim - 1;
         if(this.tim < 33)
         {
            this._y -= 2;
            this._alpha -= 3;
         }
      }
      else
      {
         this.remove = true;
      }
   };
   MapOBJ.push(_loc2_);
   false;
}
function CreateExptext($max)
{
   _global.player.exp = $max;
   _global.player.pet["pet" + _global.player.pet.select].exp.value = int($max / 4);
   CreateText(Player,getNumber($max,"exp_"));
}
function CreateLight($target)
{
   if($target.lv > _global.player.lv - 20)
   {
      var _loc7_ = (!$target.isboss ? $target.light.hp : $target.light.hp * 10) + random($target.light.hpmax - $target.light.hp);
      var _loc6_ = (!$target.isboss ? $target.light.mp : $target.light.mp * 10) + random($target.light.mpmax - $target.light.mp);
      var _loc5_ = !$target.isboss ? $target.light.pp : $target.light.pp;
      var _loc2_ = undefined;
      var _loc3_ = 0;
      while(_loc3_ < _loc7_)
      {
         _loc2_ = topmc.pp.createEmptyMovieClip("hp_" + topmc.gs,topmc.gs++);
         _loc2_._x = $target._x + random(50) * (random(9) % 2 != 0 ? 1 : -1);
         _loc2_._y = $target._y - random(20);
         _loc2_.attachBitmap(_global.Image_List.light_0,0);
         _loc2_.effect = function()
         {
            _global.player.addvalue(1,0);
         };
         _global.icom.light(_loc2_,Player,_loc2_.effect);
         MapOBJ.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = 0;
      while(_loc3_ < _loc6_)
      {
         _loc2_ = topmc.pp.createEmptyMovieClip("mp_" + topmc.gs,topmc.gs++);
         _loc2_._x = $target._x + random(50) * (random(9) % 2 != 0 ? 1 : -1);
         _loc2_._y = $target._y - random(20);
         _loc2_.attachBitmap(_global.Image_List.light_3,0);
         _loc2_.effect = function()
         {
            _global.player.addvalue(0,1);
         };
         _global.icom.light(_loc2_,Player,_loc2_.effect);
         MapOBJ.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      if($target.lv > _global.player.lv - 10)
      {
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            _loc2_ = topmc.pp.createEmptyMovieClip("pp_" + topmc.gs,topmc.gs++);
            _loc2_._x = $target._x + random(50) * (random(9) % 2 != 0 ? 1 : -1);
            _loc2_._y = $target._y - random(20);
            _loc2_.attachBitmap(_global.Image_List.light_1,0);
            _loc2_.effect = function()
            {
               _global.place.value = 1;
            };
            _global.icom.light(_loc2_,Player,_loc2_.effect);
            MapOBJ.push(_loc2_);
            _loc3_ = _loc3_ + 1;
         }
      }
   }
}
function CreateGetNote($data)
{
   var _loc2_ = topmc.pp.createEmptyMovieClip("note_" + topmc.gs,topmc.gs++);
   _loc2_._x = Player._x;
   _loc2_._y = Player._y - 128;
   _loc2_.createTextField("txt",0,0,0,0,0);
   _loc2_.txt.autoSize = "left";
   _loc2_.txt.textColor = 16777215;
   _loc2_.txt.html = true;
   _loc2_.txt.htmlText = "<font size=\"13\"><b>" + $data + "</b></font>";
   _loc2_.txt.selectable = false;
   _loc2_.txt.filters = [new flash.filters.GlowFilter(0,100,5,5,10,1,false,false)];
   _loc2_.tim = 45;
   _loc2_.remove = false;
   _loc2_.func = function()
   {
      if(this.tim > 0)
      {
         this.tim = this.tim - 1;
         if(this.tim < 30)
         {
            this._y = this._y - 1;
            this._alpha -= 3;
         }
      }
      else
      {
         this.remove = true;
      }
   };
   MapOBJ.push(_loc2_);
}
function CreateLose($target)
{
   var _loc3_ = undefined;
   var _loc4_ = 0;
   while(_loc4_ < $target.lose.length)
   {
      if($target.lose[_loc4_].id != undefined)
      {
         _loc3_ = gamemc.createEmptyMovieClip("tool_" + topmc.gs,topmc.gs++);
         _loc3_.createEmptyMovieClip("mc",0).attachBitmap(_global.Image_List[_global.item["get"]($target.lose[_loc4_].id).load],0);
         _loc3_.mc._x = (- _loc3_.mc._width) / 2;
         _loc3_.mc._y = (- _loc3_.mc._height) / 2;
         _loc3_.createTextField("txt",1,0,0,0,0);
         _loc3_.txt.autoSize = "left";
         _loc3_.txt.selectable = false;
         if($target.lose[_loc4_].id == "钱袋")
         {
            $target.lose[_loc4_].max += random($target.lose[_loc4_].add);
            _loc3_.txt.text = "金钱x" + $target.lose[_loc4_].max;
         }
         else
         {
            _loc3_.txt.text = $target.lose[_loc4_].id;
         }
         _loc3_.txt._x = (- _loc3_.txt._width) / 2;
         _loc3_.txt._y = - _loc3_.mc._height;
         _loc3_.txt.textColor = 16777215;
         _loc3_.txt.filters = [new flash.filters.GlowFilter(0,100,5,5,10,1,false,false)];
         _loc3_.bmd = new flash.display.BitmapData(_loc3_.txt._width,_loc3_.txt._height,true,0);
         _loc3_.bmd.draw(_loc3_.txt);
         _loc3_.nx = _loc3_.txt._x;
         _loc3_.ny = _loc3_.txt._y;
         _loc3_.createEmptyMovieClip("nameT",1).attachBitmap(_loc3_.bmd,0);
         _loc3_.nameT._x = _loc3_.nx;
         _loc3_.nameT._y = _loc3_.ny;
         _loc3_.shadowmc = _loc3_;
         _loc3_._x = $target._x;
         _loc3_._y = $target._y;
         _loc3_.lose = $target.lose[_loc4_];
         _loc3_.tim = 5 + random(15);
         _loc3_.sp = _global.icom.anglespeed(random(36) * 10,0);
         _loc3_.remove = false;
         _loc3_.sec = 1800;
         _loc3_.cdfunc = function()
         {
            if(this.sec > 0)
            {
               this.sec = this.sec - 1;
            }
            else if(this._alpha > 0)
            {
               this._alpha -= 10;
            }
            else
            {
               this.remove = true;
            }
         };
         _loc3_.ani_y = -30;
         _loc3_.anifunc = function()
         {
            if(this.ani_y < 30)
            {
               this.mc._y += this.ani_y / 100;
               this.ani_y = this.ani_y + 1;
            }
            else
            {
               this.ani_y = -30;
               this.mc._y = (- this.mc._height) / 2;
            }
         };
         _loc3_.func = function()
         {
            if(Math.abs(this._x - Player.shadowmc._x) < 30 && Math.abs(this._y - Player.shadowmc._y) < 15)
            {
               if(this.lose.id == "钱袋")
               {
                  _global.playSound("GoldMp3");
                  _global.gold.value = !isNaN(this.lose.max) ? Number(this.lose.max) : 0;
                  this.remove = true;
               }
               else if(_global.item.full)
               {
                  if(_global.Config.root.healthmc.Bagfull_mc == null)
                  {
                     bagisfull();
                  }
               }
               else
               {
                  _global.playSound("SelectMp3");
                  CreateGetNote("拾取【<font color=\"#ffff00\">" + this.lose.id + (!isNaN(this.lose.max) ? "x" + this.lose.max : "") + "</font>】");
                  _global.item.addinbag(this.lose);
                  this.remove = true;
               }
            }
            else if(this.tim > 0)
            {
               this.tim = this.tim - 1;
               this._x += this.sp[0] * 2;
               this._y += this.sp[1] * 2;
               this._x = this._x >= MapConfig.rect.left ? (this._x <= MapConfig.rect.right ? this._x : MapConfig.rect.right) : MapConfig.rect.left;
               this._y = this._y >= MapConfig.rect.up ? (this._y <= MapConfig.rect.down ? this._y : MapConfig.rect.down) : MapConfig.rect.up;
            }
            else
            {
               this.anifunc();
               this.cdfunc();
            }
         };
         MapOBJ.push(_loc3_);
      }
      _loc4_ = _loc4_ + 1;
   }
   false;
   false;
}
function CreateSlay($attach, $target)
{
   var _loc2_ = gamemc.attachMovie($attach,"slay_" + topmc.gs,topmc.gs++,{_x:$target._x,_y:$target._y + 1});
   _loc2_._xscale = $target._xscale;
   _loc2_.shadowmc = _loc2_;
   _loc2_.remove = false;
   _loc2_.act = true;
   _loc2_.target = $target;
   _loc2_.team = $target.team;
   _loc2_.data = {atk:$target.data.getvalue("atk"),thump:$target.data.getvalue("thump")};
   _loc2_.data.getvalue = function($perty)
   {
      return this[$perty];
   };
   MapOBJ.push(_loc2_);
   return _loc2_;
}
function CreateMubei($target)
{
   var _loc2_ = gamemc.createEmptyMovieClip("Mubei_mc_" + $target._name,topmc.gs++);
   _loc2_.shadowmc = _loc2_;
   _loc2_._x = $target._x - 1;
   _loc2_._y = $target._y;
   _loc2_.createEmptyMovieClip("mc",0).attachBitmap(_global.Image_List.墓碑,0);
   _loc2_.mc._x = -40;
   _loc2_.mc._y = -110;
   $target.Mubei = _loc2_;
   MapOBJ.push(_loc2_);
   return _loc2_;
}
function CreateRelife($target)
{
   var _loc1_ = gamemc.attachMovie("Relife_mc","Relife_mc" + topmc.gs,topmc.gs++,{_x:$target._x + 1,_y:$target._y});
   _loc1_.shadowmc = _loc1_;
   _loc1_.target = $target;
   _loc1_.remove = false;
   MapOBJ.push(_loc1_);
   return _loc1_;
}
function CreateShot($config)
{
   var _loc3_ = gamemc.createEmptyMovieClip("shot_" + topmc.gs,topmc.gs++);
   _loc3_._xscale = - $config.target._xscale;
   _loc3_._x = $config.target._x;
   _loc3_._y = $config.target._y + 1;
   if(typeof $config.load == "string")
   {
      _loc3_.attachMovie($config.load,"mc",2);
   }
   else
   {
      _loc3_.createEmptyMovieClip("mc",0).attachBitmap($config.load,0);
      _loc3_.mc._x = (- _loc3_.mc._width) / 2;
   }
   _loc3_.mc._y = $config.yy;
   _loc3_.shadowmc = bgmc.scene.createEmptyMovieClip("shadow_" + topmc.gs,topmc.gs++);
   _loc3_.shadowmc._y = $config.target._y + 1;
   _loc3_.spx = $config.speed;
   _loc3_.tim = 60;
   _loc3_.window = $config.window;
   _loc3_.team = $config.target.team;
   _loc3_.value = $config.target.value;
   _loc3_.data = $config.target.data;
   _loc3_.act = true;
   _loc3_.remove = false;
   _loc3_.hitconfig = $config;
   _loc3_.hitconfig.target = _loc3_;
   _loc3_.func = function()
   {
      if(!this.remove)
      {
         if(this.tim > 0)
         {
            this.tim = this.tim - 1;
            this._x += this.spx;
            if(_global.Config.root.rootmc.hitFunc(this.hitconfig) || this.window && (this._x < Math.abs(this._parent._x) || this._x > Math.abs(this._parent._x) + _global.Config.width))
            {
               removeMovieClip(this.shadowmc);
               this.remove = true;
            }
         }
         else
         {
            removeMovieClip(this.shadowmc);
            this.remove = true;
         }
      }
   };
   MapOBJ.push(_loc3_);
   return _loc3_;
}
function hitPixel($this, $com)
{
   var _loc4_ = $this.getBounds(_root);
   var _loc5_ = $com.getBounds(_root);
   if(_loc4_.xMax < _loc5_.xMin || _loc5_.xMax < _loc4_.xMin || (_loc4_.yMax < _loc5_.yMin || _loc5_.yMax < _loc4_.yMin))
   {
      false;
      false;
      return null;
   }
   var _loc2_ = {};
   _loc2_.xMin = Math.max(_loc4_.xMin,_loc5_.xMin);
   _loc2_.xMax = Math.min(_loc4_.xMax,_loc5_.xMax);
   _loc2_.yMin = Math.max(_loc4_.yMin,_loc5_.yMin);
   _loc2_.yMax = Math.min(_loc4_.yMax,_loc5_.yMax);
   false;
   false;
   var _loc8_ = int(_loc2_.xMax - _loc2_.xMin);
   var _loc9_ = int(_loc2_.yMax - _loc2_.yMin);
   if(_loc8_ < 1 || _loc9_ < 1)
   {
      false;
      false;
      false;
      return null;
   }
   var _loc7_ = new flash.display.BitmapData(_loc8_,_loc9_,false);
   false;
   false;
   var _loc6_ = $this.transform.concatenatedMatrix;
   _loc6_.tx -= _loc2_.xMin;
   _loc6_.ty -= _loc2_.yMin;
   _loc7_.draw($this,_loc6_,new flash.geom.ColorTransform(1,1,1,1,255,-255,-255,255));
   _loc6_ = $com.transform.concatenatedMatrix;
   _loc6_.tx -= _loc2_.xMin;
   _loc6_.ty -= _loc2_.yMin;
   _loc7_.draw($com,_loc6_,new flash.geom.ColorTransform(1,1,1,1,255,255,255,255),"difference");
   false;
   false;
   var _loc3_ = _loc7_.getColorBoundsRect(4294967295,4278255615);
   _loc7_.dispose();
   false;
   if(_loc3_.width == 0)
   {
      false;
      return null;
   }
   _loc3_.x = int(_loc3_.x + _loc2_.xMin);
   _loc3_.y = int(_loc3_.y + _loc2_.yMin);
   _loc3_.width = int(_loc3_.width);
   _loc3_.height = int(_loc3_.height);
   return _loc3_;
}
function hitFunc($config)
{
   var _loc4_ = false;
   var _loc3_ = 0;
   var _loc11_ = undefined;
   var _loc12_ = undefined;
   var _loc10_ = 0;
   var _loc8_ = false;
   for(var _loc9_ in gamemc)
   {
      _loc4_ = typeof gamemc[_loc9_] == "movieclip" && gamemc[_loc9_].act && !gamemc[_loc9_].sleep && !gamemc[_loc9_].supper;
      if(_loc4_)
      {
         _loc4_ = (gamemc[_loc9_].combomax == 0 || gamemc[_loc9_].combo < gamemc[_loc9_].combomax) && (!$config.same && gamemc[_loc9_].team != $config.target.team || $config.same && gamemc[_loc9_].team == $config.target.team);
         if(_loc4_)
         {
            _loc4_ = $config.target._y - gamemc[_loc9_]._y < $config.target._height && Math.abs(gamemc[_loc9_]._x - $config.target._x) < $config.width && Math.abs(gamemc[_loc9_].shadowmc._y - $config.target.shadowmc._y) < $config.height;
            if(_loc4_)
            {
               _loc4_ = !$config.hittest || $config.hittest && hitPixel($config.target,gamemc[_loc9_]);
               if(_loc4_ && ($config.both || $config.target._xscale > 0 && $config.target._x <= gamemc[_loc9_]._x || $config.target._xscale < 0 && $config.target._x >= gamemc[_loc9_]._x))
               {
                  if(Math.random() * 100 < gamemc[_loc9_].data.getvalue("miss"))
                  {
                     CreateText(gamemc[_loc9_],_global.Image_List.MISS);
                  }
                  else
                  {
                     if($config.target.team == 0)
                     {
                        Pet.enemy = gamemc[_loc9_];
                        combomc.max = combomc.max + 1;
                     }
                     else if(gamemc[_loc9_].team == 0)
                     {
                        Pet.enemy = $config.target;
                     }
                     if(!isNaN($config.movex) && $config.movex != 0 || !isNaN($config.movey) && $config.movey != 0)
                     {
                        gamemc[_loc9_].moveFunc(!isNaN($config.movex) ? Number($config.movex) : 0,!isNaN($config.movey) ? Number($config.movey) : 0);
                     }
                     if(!gamemc[_loc9_].harden && !gamemc[_loc9_].horse && ($config.fly || gamemc[_loc9_].isfly || gamemc[_loc9_].mode == "fly" || gamemc[_loc9_].mode == "jump") || gamemc[_loc9_].data.hp < 1)
                     {
                        if(gamemc[_loc9_].horse)
                        {
                           gamemc[_loc9_].horsefunc();
                        }
                        gamemc[_loc9_].setfly($config.high,$config.spx,$config.hit);
                     }
                     else if(gamemc[_loc9_].combo > gamemc[_loc9_].hitcombo)
                     {
                        if(gamemc[_loc9_].harden)
                        {
                           gamemc[_loc9_].harden = false;
                           gamemc[_loc9_].combo = 0;
                        }
                        else if(!gamemc[_loc9_].horse || gamemc[_loc9_].data.hp < 1)
                        {
                           if(gamemc[_loc9_].horse)
                           {
                              gamemc[_loc9_].horsefunc();
                           }
                           gamemc[_loc9_].setfly(6,$config.target._x >= gamemc[_loc9_]._x ? -3 : 3,false);
                        }
                     }
                     else if(!gamemc[_loc9_].harden && !gamemc[_loc9_].horse)
                     {
                        gamemc[_loc9_].mc.skin.gotoAndStop(random(9) % 2 != 0 ? "hitb" : "hita");
                        gamemc[_loc9_].mc.skin.mc.gotoAndPlay(1);
                     }
                     if(gamemc[_loc9_].mode != "fly")
                     {
                        gamemc[_loc9_].mode = "";
                     }
                     if(Math.random() * 100 < $config.target.data.getvalue("thump"))
                     {
                        if(gamemc[_loc9_].horse)
                        {
                           gamemc[_loc9_].horsefunc();
                        }
                        _global.playSound("ThumpHitMp3");
                        _loc3_ = int(($config.target.data.getvalue("atk") - gamemc[_loc9_].data.getvalue("def")) * 2 * (Math.random() * 11 / 100 * (random(9) % 2 != 0 ? 1 : -1) + 1));
                        _loc3_ = _loc3_ >= 1 ? _loc3_ : 1;
                        if($config.pc != undefined)
                        {
                           _loc3_ = gamemc[_loc9_].data.getvalue("hpmax") * $config.pc / 100 * 2;
                        }
                        CreateText(gamemc[_loc9_],getNumber(_loc3_,"thump_"));
                     }
                     else
                     {
                        _loc3_ = int(($config.target.data.getvalue("atk") - gamemc[_loc9_].data.getvalue("def")) * (Math.random() * 11 / 100 * (random(9) % 2 != 0 ? 1 : -1) + 1));
                        _loc3_ = _loc3_ >= 1 ? _loc3_ : 1;
                        if($config.pc != undefined)
                        {
                           _loc3_ = gamemc[_loc9_].data.getvalue("hpmax") * $config.pc / 100;
                        }
                        CreateText(gamemc[_loc9_],getNumber(_loc3_,"hit_"));
                     }
                     gamemc[_loc9_].combotimer = 90;
                     gamemc[_loc9_].combo = !$config.uncombo ? gamemc[_loc9_].combo + 1 : 0;
                     gamemc[_loc9_].data.hp = - _loc3_;
                     if(gamemc[_loc9_].data.hp < 1)
                     {
                        if(gamemc[_loc9_].horse)
                        {
                           gamemc[_loc9_].horsefunc();
                        }
                        gamemc[_loc9_].act = false;
                        gamemc[_loc9_].setfly(6,$config.target._x >= gamemc[_loc9_]._x ? -3 : 3,false);
                     }
                     _global.playSound($config.audio);
                     if($config.ani != undefined && gamemc[_loc9_][$config.ani] == undefined)
                     {
                        gamemc[_loc9_].attachMovie($config.ani,$config.ani,gamemc[_loc9_].getNextHighestDepth());
                     }
                     var _loc5_ = gamemc[_loc9_].getNextHighestDepth();
                     gamemc[_loc9_].attachMovie($config.effect,"hit_" + _loc5_,_loc5_,{_x:random(50) * (random(9) % 2 != 0 ? 1 : -1),_y:- random(60)}).target = $config.target;
                     false;
                     if($config.once)
                     {
                        return true;
                     }
                     _loc8_ = true;
                  }
               }
            }
         }
      }
   }
   false;
   false;
   false;
   false;
   false;
   false;
   return _loc8_;
}
function AlignCenter()
{
   while(_global.Config.width - gamemc._x - Player._x > int(_global.Config.width / 3 * 2) && gamemc._x < 0)
   {
      gamemc._x = gamemc._x + 1;
   }
   while(_global.Config.width - gamemc._x - Player._x < int(_global.Config.width / 3) && gamemc._x > - (MapWidth - _global.Config.width))
   {
      gamemc._x--;
   }
   bgmc.scene._x = gamemc._x;
   bgmc.center._x = gamemc._x * 0.7;
   topmc.mc._x = gamemc._x * 1.3;
   topmc.pp._x = gamemc._x;
}
function MapEnemyClear()
{
   if(MapConfig.lock)
   {
      return false;
   }
   if(MapCOM.length == 0 && !MapBossLock || !MapConfig.empty && !MapBossLock)
   {
      return true;
   }
   var _loc1_ = 0;
   while(_loc1_ < MapCOM.length)
   {
      if(!isNaN(MapCOM[_loc1_].data.hp) && MapCOM[_loc1_].data.hp > 0)
      {
         false;
         return false;
      }
      _loc1_ = _loc1_ + 1;
   }
   false;
   return true;
}
function MoveLock($target)
{
   if($target == Player && (MapEnemyClear() && _global.imap.y % 3 == 0 || Player.horse && !MapConfig.lock && MapConfig.boss.length == 0))
   {
      if(_global.imap.x > 0 && $target._x <= -40 && _global.Config.root.Excess_mc == undefined)
      {
         _global.Config.root.createExcess(_global.imap.x - 1);
         Player.action = false;
      }
      else if(_global.imap["get"]("map_" + _global.imap.y + "_" + (_global.imap.x + 1)) && _global.player.lv >= MapConfig.lv && $target._x >= MapWidth + 40 && _global.Config.root.Excess_mc == undefined)
      {
         _global.Config.root.createExcess(_global.imap.x + 1);
         Player.action = false;
      }
      else if(_global.imap.x == 0)
      {
         $target.shadowmc._x = $target.shadowmc._x >= MapConfig.rect.left ? $target.shadowmc._x : MapConfig.rect.left;
      }
      else if(_global.player.lv < MapConfig.lv || _global.imap["get"]("map_" + _global.imap.y + "_" + (_global.imap.x + 1)) == undefined)
      {
         $target.shadowmc._x = $target.shadowmc._x <= MapConfig.rect.right ? $target.shadowmc._x : MapConfig.rect.right;
      }
   }
   else
   {
      $target.shadowmc._x = $target.shadowmc._x >= MapConfig.rect.left ? ($target.shadowmc._x <= MapConfig.rect.right ? $target.shadowmc._x : MapConfig.rect.right) : MapConfig.rect.left;
   }
   $target.shadowmc._y = $target.shadowmc._y >= MapConfig.rect.up ? ($target.shadowmc._y <= MapConfig.rect.down ? $target.shadowmc._y : MapConfig.rect.down) : MapConfig.rect.up;
}
function getNumber($value, $link)
{
   var _loc3_ = _global.Image_List[$link + "0"].width;
   var _loc5_ = _global.Image_List[$link + "0"].height;
   var _loc4_ = int($value).toString().split("");
   var _loc6_ = new flash.display.BitmapData(_loc3_ * _loc4_.length,_loc5_,true,0);
   var _loc2_ = 0;
   while(_loc2_ < _loc4_.length)
   {
      _loc6_.copyPixels(_global.Image_List[$link + _loc4_[_loc2_]],new flash.geom.Rectangle(0,0,_loc3_,_loc5_),new flash.geom.Point(_loc3_ * _loc2_,0));
      _loc2_ = _loc2_ + 1;
   }
   false;
   false;
   false;
   false;
   return _loc6_;
}
function getcolor($target)
{
   var _loc3_ = ["999999","ffffff","ccff00","ffcc00","ff0000","9900ff"];
   var _loc1_ = 1;
   var _loc2_ = int((Player.data.getvalue("atk") - $target.data.getvalue("def")) / $target.value.hpmax * 100);
   if(_loc2_ < 5)
   {
      _loc1_ = 5;
   }
   else if(_loc2_ < 10)
   {
      _loc1_ = 4;
   }
   else if(_loc2_ < 15)
   {
      _loc1_ = 3;
   }
   else if(_loc2_ < 20)
   {
      _loc1_ = 2;
   }
   else if(_loc2_ < 25)
   {
      _loc1_ = 1;
   }
   else
   {
      _loc1_ = 0;
   }
   var _loc4_ = _loc3_[_loc1_];
   false;
   false;
   false;
   return _loc4_;
}
function bagisfull()
{
   _global.playSound("FailureMp3");
   _global.Config.root.healthmc.attach("Bagfull_mc");
}
function func()
{
   if(MapConfig.home || MapConfig.boss.length > 0 || MapCOM.length + MapComMax == 0)
   {
      _global.Config.root.healthmc.outT.text = "";
   }
   else
   {
      _global.Config.root.healthmc.outT.text = "当前地图剩余怪数量：" + (MapCOM.length + MapComMax);
   }
   _global.Config.root.healthmc.mapT.text = MapConfig.name;
   var _loc2_ = 0;
   while(_loc2_ < MapCOM.length)
   {
      if(MapCOM[_loc2_].remove)
      {
         removeMovieClip(MapCOM[_loc2_]);
         MapCOM.splice(_loc2_,1);
         _loc2_ = _loc2_ - 1;
      }
      else if(MapCOM[_loc2_].func != undefined)
      {
         MapCOM[_loc2_].func();
      }
      if(MapCOM[_loc2_].shadowmc != undefined)
      {
         MapCOM[_loc2_].swapDepths(int(MapCOM[_loc2_].shadowmc._y * MapWidth + MapCOM[_loc2_].shadowmc._x));
      }
      _loc2_ = _loc2_ + 1;
   }
   _loc2_ = 0;
   while(_loc2_ < MapOBJ.length)
   {
      if(MapOBJ[_loc2_].remove)
      {
         removeMovieClip(MapOBJ[_loc2_]);
         MapOBJ.splice(_loc2_,1);
         _loc2_ = _loc2_ - 1;
      }
      else if(MapOBJ[_loc2_].func != undefined)
      {
         MapOBJ[_loc2_].func();
      }
      if(MapOBJ[_loc2_].shadowmc != undefined)
      {
         MapOBJ[_loc2_].swapDepths(int(MapOBJ[_loc2_].shadowmc._y * MapWidth + MapOBJ[_loc2_].shadowmc._x));
      }
      _loc2_ = _loc2_ + 1;
   }
   if(MapComMax > 0 && MapCOM.length < MapConfig.max || MapConfig.loop && MapCOM.length < MapConfig.max)
   {
      _loc2_ = random(MapConfig.com.length);
      MapCOM.push(newMonster(MapConfig.com[_loc2_]));
      MapComMax--;
   }
   Pet.func();
   Pet.swapDepths(int(Pet.shadowmc._y * MapWidth + Pet.shadowmc._x));
   Player.func();
   Player.swapDepths(int(Player.shadowmc._y * MapWidth + Player.shadowmc._x));
   combomc.func();
   bgmc.backani.func();
   bgmc.scene.sceneani.func();
   bgmc.center.centerani.func();
   topmc.topani.func();
   AlignCenter();
   gohomefunc();
   if(!_global.netoff && (_global.imap.x == 8 && _global.imap.y == 0 || _global.imap.x == 13 && _global.imap.y == 3))
   {
      fmsai();
   }
   else
   {
      fmsdel();
   }
   false;
}
var This = this;
createEmptyMovieClip("bgmc",0);
bgmc.createEmptyMovieClip("scene",3);
createEmptyMovieClip("gamemc",1);
createEmptyMovieClip("topmc",2);
topmc.gs = 10;
attachMovie("Combo_mc","combomc",4);
var Ikey = new as.ikey(null,null,null,null);
var Keys = _global.player.keys;
var Pet = null;
var Player = null;
var MapCOM = new Array();
var MapOBJ = new Array();
var MapConfig = new Object();
var MapWidth = 0;
var MapComMax = 0;
var MapMusic = null;
var MapBossLock = false;
var GoHome = {act:false,y:0,x:0,tim:30};
