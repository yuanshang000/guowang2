function newMonsterData($target)
{
   $target.data = new Object();
   $target.data.target = $target;
   $target.data.hpmax = $target.value.hpmax;
   $target.getHP = function()
   {
      return this.target.value.hp;
   };
   $target.setHP = function($hp)
   {
      this.target.value.hp += int($hp);
      if(this.target.value.hp > this.target.value.hpmax)
      {
         this.target.value.hp = this.target.value.hpmax;
      }
      else if(this.target.value.hp < 0)
      {
         this.target.value.hp = 0;
      }
   };
   $target.data.addProperty("hp",$target.getHP,$target.setHP);
   $target.getMP = function()
   {
      return this.target.value.mp;
   };
   $target.setMP = function($mp)
   {
      this.target.value.mp += $mp;
      if(this.target.value.mp > this.target.value.mpmax)
      {
         this.target.value.mp = this.target.value.mpmax;
      }
      else if(this.target.value.mp < 0)
      {
         this.target.value.mp = 0;
      }
   };
   $target.data.addProperty("mp",$target.getMP,$target.setMP);
   $target.getATK = function()
   {
      return this.target.value.atk;
   };
   $target.setATK = function($atk)
   {
      this.target.value.atk += $atk;
   };
   $target.data.addProperty("atk",$target.getATK,$target.setATK);
   $target.getDEF = function()
   {
      return this.target.value.def;
   };
   $target.setDEF = function($def)
   {
      this.target.value.def += $def;
   };
   $target.data.addProperty("def",$target.getDEF,$target.setDEF);
   $target.getTHUMP = function()
   {
      return this.target.value.thump;
   };
   $target.setTHUMP = function($thump)
   {
      this.target.value.thump += $thump;
   };
   $target.data.addProperty("thump",$target.getTHUMP,$target.setTHUMP);
   $target.getMISS = function()
   {
      return this.target.value.miss;
   };
   $target.setMISS = function($miss)
   {
      this.target.value.miss += $miss;
   };
   $target.data.addProperty("miss",$target.getMISS,$target.setMISS);
   $target.data.getvalue = function($perty)
   {
      return this[$perty];
   };
}
function newMonster($config)
{
   var _loc6_ = _global.icom.copy($config.name,Number($config.lv));
   var _loc3_ = gamemc.createEmptyMovieClip("com_" + topmc.gs,topmc.gs++);
   _loc3_._x = MapConfig.rect.left + random(MapConfig.rect.right - MapConfig.rect.left);
   _loc3_._y = MapConfig.rect.up + random(MapConfig.rect.down - MapConfig.rect.up);
   _loc3_.lv = !isNaN($config.lv) ? Number($config.lv) : 0;
   _loc3_.exp = !isNaN($config.exp) ? Number($config.exp) : 0;
   _loc3_.ico = _loc6_.ico;
   _loc3_.name = _loc6_.name;
   _loc3_.text = _loc6_.text;
   _loc3_.color = _loc6_.color;
   _loc3_.spx = _loc6_.spx;
   _loc3_.spy = _loc6_.spy;
   _loc3_.w = _loc6_.w;
   _loc3_.hitcombo = !isNaN(_loc6_.hit) ? _loc6_.hit : 10;
   _loc3_.value = new Object();
   for(var _loc12_ in _loc6_.value)
   {
      _loc3_.value[_loc12_] = _loc6_.value[_loc12_];
   }
   newMonsterData(_loc3_);
   _loc3_.load = _loc6_.load;
   _loc3_.action = false;
   _loc3_._visible = false;
   _global.Config.root.swfloader(_global.Folder + "enemy.swf",_loc3_.createEmptyMovieClip("mc",0));
   for(_loc12_ in $config.value)
   {
      if($config.value[_loc12_].pc)
      {
         if(_loc12_ == "hp" || _loc12_ == "mp")
         {
            _loc3_.value[_loc12_ + "max"] *= $config.value[_loc12_].value;
            _loc3_.value[_loc12_] = _loc3_.value[_loc12_ + "max"];
         }
         else
         {
            _loc3_.value[_loc12_] *= $config.value[_loc12_].value;
         }
      }
      else if(_loc12_ == "hp" || _loc12_ == "mp")
      {
         _loc3_.value[_loc12_ + "max"] += $config.value[_loc12_].value;
         _loc3_.value[_loc12_] = _loc3_.value[_loc12_ + "max"];
      }
      else
      {
         _loc3_.value[_loc12_] += $config.value[_loc12_].value;
      }
   }
   MapOBJ.push(CreateShadow(_loc3_));
   _loc3_._xscale += $config.scale;
   _loc3_._yscale = _loc3_._xscale;
   _loc3_.light = $config.light;
   _loc3_.lose = new Array();
   var _loc5_ = 0;
   while(_loc5_ < $config.lose.length)
   {
      var _loc7_ = _global.losepc.getvalue() <= 0 ? $config.lose[_loc5_].pc : $config.lose[_loc5_].pc * 2;
      if(random(1001) / 10 <= _loc7_)
      {
         _loc3_.lose.push(as.config.getlose($config.lose[_loc5_].name));
      }
      _loc5_ = _loc5_ + 1;
   }
   _loc3_._alpha = 0;
   _loc3_.shadowmc._alpha = 0;
   _loc3_.enemy = null;
   当前追击敌人;
   _loc3_.mode = "move";
   _loc3_.team = 1;
   _loc3_.act = true;
   _loc3_.sleep = false;
   _loc3_.supper = false;
   _loc3_.remove = false;
   _loc3_.isdiv = false;
   _loc3_.harden = false;
   _loc3_.combo = 0;
   _loc3_.combomax = 0;
   _loc3_.combotimer = 0;
   _loc3_.moveFunc = function($spx, $spy)
   {
      var _loc2_ = this.shadowmc._y;
      this.shadowmc._x += $spx;
      this.shadowmc._y += $spy;
      MoveLock(this);
      this._x = this.shadowmc._x;
      this._y += this.shadowmc._y - _loc2_;
      false;
   };
   _loc3_.isfly = false;
   _loc3_.flyspx = 0;
   _loc3_.flyspy = 0;
   _loc3_.flyhigh = 0;
   _loc3_.flyhit = false;
   _loc3_.flyagain = 2;
   _loc3_.setfly = function($high, $spx, $hit)
   {
      this.flyhigh = $high;
      this.flyspy = - this.flyhigh;
      this.flyspx = $spx;
      this.flyhit = $hit;
      this.flyagain = 2;
      this.mode = "fly";
      if(this.combomax == 0)
      {
         this.combomax = !this.isboss ? 99 : this.hitcombo * 3;
      }
      this.mc.skin.gotoAndStop("hitc");
      this.mc.skin.mc.gotoAndPlay(1);
   };
   _loc3_.flyMode = function()
   {
      if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else if(this.flyagain > 0)
      {
         this.moveFunc(this.flyspx,0);
         this._y += this.flyspy;
         if(this.flyspy < 12)
         {
            this.flyspy = this.flyspy + 1;
         }
         if(this.flyagain == 2)
         {
            this.mc.skin.mc.gotoAndStop(5 - int(Math.abs(this.flyhigh - this.flyspy) / (this.flyhigh * 2) * 4));
         }
         else if(this.flyagain == 1)
         {
            this.mc.skin.mc.gotoAndStop(this._y >= this.shadowmc._y ? 7 : 6);
         }
         if(this._y >= this.shadowmc._y)
         {
            if(this.flyagain == 2)
            {
               this.flyhigh = Math.ceil(this.flyhigh / 2);
               this.flyspx = Math.ceil(this.flyspx / 2);
               this.flyspy = - this.flyhigh;
               this.mc.skin.mc._y = 0;
            }
            else
            {
               this.combo = 0;
               this.combomax = 0;
               this.sleep = true;
               this.flyspx = 0;
               this.flyspy = 0;
               this.mc.skin.mc.play();
               if(this.value.hp < 1)
               {
                  this.act = false;
                  this.mc.skin.gotoAndStop("die");
               }
               else if(this.isboss)
               {
                  this.harden = true;
               }
            }
            this.flyagain = this.flyagain - 1;
         }
         else if(this.flyagain == 2 && this.flyhit)
         {
            hitFunc({target:this,same:true,width:this._width,height:20,both:true,movex:(this.flyspx <= 0 ? -10 : 10),fly:false,high:6,spx:this.flyspx,hit:false,audio:"HitMp3_" + random(3),effect:"Hit_mc_1"});
         }
      }
   };
   _loc3_.wait = 30;
   _loc3_.move = 0;
   _loc3_.follow = false;
   _loc3_.moveMode = function()
   {
      if(this.follow)
      {
         if(Math.abs(this._x - this.enemy._x) > this._width / 2)
         {
            if(this._x < this.enemy._x)
            {
               this._xscale = Math.abs(this._xscale);
               this.moveFunc(this.spx,0);
               this.mc.skin.gotoAndStop("walk");
            }
            else
            {
               this._xscale = - Math.abs(this._xscale);
               this.moveFunc(- this.spx,0);
               this.mc.skin.gotoAndStop("walk");
            }
         }
         if(Math.abs(this.shadowmc._y - this.enemy.shadowmc._y) > this.spy * 2)
         {
            if(this.shadowmc._y < this.enemy.shadowmc._y)
            {
               this.moveFunc(0,this.spy);
               this.mc.skin.gotoAndStop("walk");
            }
            else
            {
               this.moveFunc(0,- this.spy);
               this.mc.skin.gotoAndStop("walk");
            }
         }
      }
      else
      {
         switch(this.move)
         {
            case 1:
               this._xscale = - Math.abs(this._xscale);
               this.moveFunc(- this.spx,0);
               this.mc.skin.gotoAndStop("walk");
               break;
            case 3:
               this._xscale = Math.abs(this._xscale);
               this.moveFunc(this.spx,0);
               this.mc.skin.gotoAndStop("walk");
               break;
            case 5:
               this._xscale = - Math.abs(this._xscale);
               this.moveFunc(- this.spx,this.spy);
               this.mc.skin.gotoAndStop("walk");
               break;
            case 7:
               this._xscale = Math.abs(this._xscale);
               this.moveFunc(this.spx,this.spy);
               this.mc.skin.gotoAndStop("walk");
               break;
            case 9:
               this.moveFunc(0,- this.spy);
               this.mc.skin.gotoAndStop("walk");
               break;
            case 11:
               this.moveFunc(0,this.spy);
               this.mc.skin.gotoAndStop("walk");
               break;
            case 13:
               this._xscale = - Math.abs(this._xscale);
               this.moveFunc(- this.spx,- this.spy);
               this.mc.skin.gotoAndStop("walk");
               break;
            case 15:
               this._xscale = Math.abs(this._xscale);
               this.moveFunc(this.spx,- this.spy);
               this.mc.skin.gotoAndStop("walk");
               break;
            default:
               this.mc.skin.gotoAndStop(1);
         }
      }
      if(this.wait > 0)
      {
         this.wait = this.wait - 1;
      }
      else
      {
         this.move = random(18);
         this.wait = random(110 - this.lv);
         this.follow = (!this.isboss ? random(5 * (this.lv + 1)) < this.lv + 1 : true) && this.enemy.act;
         this.enemy = this.getenemy();
      }
      if((this.wait % 10 == 0 && !this.isboss || this.wait % 5 == 0 && this.isboss) && this.enemy.act)
      {
         this.setfire();
      }
   };
   _loc3_.getenemy = function()
   {
      var _loc5_ = new Array();
      var _loc2_ = 0;
      while(this._parent["p_" + _loc2_] != undefined)
      {
         _loc5_.push({target:this._parent["p_" + _loc2_],distance:Math.abs(this._parent["p_" + _loc2_]._x - this._x)});
         _loc2_ = _loc2_ + 1;
      }
      _loc5_.sortOn("distance");
      return _loc5_[0].target;
   };
   _loc3_.fire = 1;
   _loc3_.setfire = function()
   {
      var _loc3_ = random(this.lv + 1);
      var _loc2_ = !this.isboss ? this.lv + 1 : (this.lv + 1) / 2;
      if(_loc3_ < _loc2_ && Math.abs(this.enemy._x - this._x) < (this.w != null ? this.w : this._width / 2) && Math.abs(this.enemy.shadowmc._y - this.shadowmc._y) <= this.spy * 2)
      {
         if(this._x < this.enemy._x)
         {
            this._xscale = Math.abs(this._xscale);
         }
         else
         {
            this._xscale = - Math.abs(this._xscale);
         }
         this.mc.skin.gotoAndStop("fire" + random(this.fire));
         this.mc.skin._xwidth = Math.abs(this.enemy._x - this._x);
         this.mode = "";
      }
      false;
      false;
   };
   _loc3_.divfunc = function()
   {
      if(this.isboss && this.value.hp < int(this.value.hpmax / 2))
      {
         this.mc.skin.filters = [new flash.filters.GlowFilter(16711680,100,6,6,3,1,false,false)];
         for(var _loc2_ in this.value)
         {
            if(_loc2_ != "hp")
            {
               this.value[_loc2_] *= 2;
            }
         }
         false;
         this.spx *= 2;
         this.spy *= 2;
         this.isdiv = true;
         this.divfunc = null;
      }
   };
   _loc3_.func = function()
   {
      if(this.action)
      {
         if(this.mc.skin == undefined)
         {
            CreateHPbar(this);
            this.mc.attach(this.load);
            var _loc5_ = this.hpbarmc._width;
            this.hpbarmc._y = - this._height - 5;
            this.fire = this.mc.skin._totalframes - 6;
            if(this.isboss)
            {
               this.hpbarmc._y += 20;
               removeMovieClip(this.hpbarmc.mc);
               this.hpbarmc.attachBitmap(new BitmapData(1,1,true,15728640),0);
            }
            var _loc4_ = !this.isboss ? "<font color=\"#" + getcolor(this) + "\">" + this.name + "</font>" : "<font color=\"#9900ff\">BOSS - " + this.name + "</font>";
            var _loc3_ = CreateName(this.hpbarmc,!this.isboss ? 2 : 0,_loc4_);
            _loc3_._x = (_loc5_ - _loc3_._width) / 2;
            _loc3_._y = - _loc3_._height;
            false;
            false;
            if(_global.imap.y == 3 && _global.imap.x == 33)
            {
               while(this.lose.length > 12)
               {
                  this.lose.splice(random(this.lose.length),1);
               }
            }
            else
            {
               while(this.lose.length > 12)
               {
                  this.lose.splice(random(this.lose.length),1);
               }
            }
         }
         if(this.value.hp > 0 && this._alpha < 100)
         {
            this._alpha += 5;
            this.shadowmc._alpha = this._alpha;
         }
         else
         {
            if(this.mode == "fly")
            {
               this.flyMode();
            }
            else if(this.act)
            {
               if(this.mode == "move")
               {
                  this.moveMode();
               }
               else if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes || this.mc.skin.mc == undefined)
               {
                  if(this.value.hp < 1 || this._y < this.shadowmc._y)
                  {
                     this.setfly(10,this._x <= this.enemy._x ? -3 : 3,false);
                  }
                  else
                  {
                     if(this.mc.skin.mc != undefined)
                     {
                        this.combo = 0;
                     }
                     this.sleep = false;
                     this.mode = "move";
                     this.mc.skin.gotoAndStop(1);
                  }
               }
               else
               {
                  if(this.isdiv)
                  {
                     this.mc.skin.mc.nextFrame();
                  }
                  this.mc.skin.mc.nextFrame();
                  if(this.mc.skin.mc.func != undefined)
                  {
                     this.mc.skin.mc.func();
                  }
               }
               if(this.combo > 0)
               {
                  if(this.combotimer > 0)
                  {
                     this.combotimer = this.combotimer - 1;
                  }
                  else
                  {
                     this.combo = 0;
                  }
               }
            }
            else if(this.wait >= 0)
            {
               this.wait = this.wait - 1;
            }
            else if(this._alpha > 0)
            {
               this._alpha -= 10;
            }
            else
            {
               CreateLight(this);
               CreateLose(this);
               if(this.lv > _global.player.lv - 10)
               {
                  CreateExptext(_global.exppc.getvalue() <= 0 ? this.exp : int(this.exp * 2));
               }
               if(this.isboss)
               {
                  MapConfig.cd = !isNaN(MapConfig.cdmax) ? (MapConfig.cdmax >= 1800 ? MapConfig.cdmax : 1800) : 324000;
                  _global.gameSave();
               }
               _global.mission.addneed(this.name);
               removeMovieClip(this.shadowmc);
               this.remove = true;
            }
            if(this.value.hp > 0)
            {
               this.hpbarmc.func();
            }
            else if(this.hpbarmc != null)
            {
               removeMovieClip(this.hpbarmc);
            }
            this.divfunc();
            this.bossfunc();
         }
      }
      this.shadowmc._alpha = this._alpha;
      this.shadowmc._visible = this._visible;
   };
   return _loc3_;
}
