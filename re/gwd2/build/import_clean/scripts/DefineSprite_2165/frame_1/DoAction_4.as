function createPet()
{
   var _loc3_ = gamemc.createEmptyMovieClip("pet",topmc.gs++);
   _loc3_.value = _global.player.pet["pet" + _global.player.pet.select];
   _loc3_.data = new Object();
   _loc3_.data.atk = _loc3_.value.atk;
   _loc3_.data.thump = _loc3_.value.thump;
   _loc3_.data.getvalue = function($perty)
   {
      return this[$perty];
   };
   _loc3_.action = false;
   _loc3_._visible = false;
   _loc3_.isloaded = true;
   _global.Config.root.swfloader(_global.Folder + "pet.swf",_loc3_.createEmptyMovieClip("mc",0));
   CreateShadow(_loc3_);
   _loc3_.tim = 0;
   _loc3_.team = 0;
   _loc3_.enemy = Player;
   _loc3_.sleep = true;
   _loc3_.remove = false;
   _loc3_.mode = "follow";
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
   _loc3_.chang = false;
   _loc3_.narrow = true;
   _loc3_.changfunc = function()
   {
      if(this.chang && this.value.lv < 42)
      {
         if(this.narrow)
         {
            if(this._xscale > 0)
            {
               this._xscale -= 10;
               this._yscale = this._xscale;
               this.mc._y -= 5;
            }
            else
            {
               this.mc.attach(this.value.load[this.value.lno]);
               this.narrow = false;
            }
         }
         else if(this._xscale < 100)
         {
            this._xscale += 10;
            this._yscale = this._xscale;
            this.mc._y += 5;
         }
         else
         {
            this.narrow = true;
            this.chang = false;
         }
         this._yscale = Math.abs(this._yscale);
      }
      else
      {
         this.mc._y = 0;
      }
   };
   _loc3_.func = function()
   {
      if(this.action)
      {
         if(this.isloaded)
         {
            this.mc.attach(this.value.load[this.value.lno]);
            this.mc.Btn.onPress = function()
            {
               if(_global.Config.root.healthmc.Pet_mc == null)
               {
                  _global.Config.root.healthmc.attach("Pet_mc").target = this._parent._parent;
               }
            };
            delete this.isloaded;
         }
         if(this.mode == "follow")
         {
            this._xscale = this.enemy._x <= this._x ? - Math.abs(this._xscale) : Math.abs(this._xscale);
            this.moveFunc((this.enemy._x - this._x + (this.enemy._xscale <= 0 ? 50 : -50)) / 10,(this.enemy.shadowmc._y - this.shadowmc._y) / 10);
            if(this.enemy.data.hp > 0)
            {
               if(this.tim > 0)
               {
                  this.tim = this.tim - 1;
               }
               else if(this.enemy.team != this.team && Math.abs(this.enemy._x - this._x) < 68 && Math.abs(this.enemy._y - this._y) < 18)
               {
                  this.mc.pet.gotoAndStop(random(this.mc.pet._totalframes - 1) + 2);
                  this.tim = 30;
                  this.mode = "";
               }
            }
            else
            {
               this.enemy = Player;
            }
         }
         else if(this.mc.pet.mc._currentframe >= this.mc.pet.mc._totalframes)
         {
            this.mc.pet.gotoAndStop(1);
            this.mode = "follow";
            this.enemy = Player;
         }
         this.data.atk = this.value.atk;
         this.data.thump = this.value.thump;
         this.mc.pet.mc.func();
      }
      if(_global.player.pet.chang)
      {
         this.chang = true;
         _global.player.pet.chang = false;
      }
      this.changfunc();
      this.mc.pet._y = this.mc.pet.yy;
      this.mc.pet.skin._y = 0;
      this.shadowmc._alpha = this._alpha;
      this.shadowmc._visible = this._visible;
      this.shadowmc._xscale = this.shadowmc._yscale = int(this.value.lv / 10) + 50;
   };
   return _loc3_;
}
function createSoldier()
{
   var _loc3_ = 0;
   while(gamemc["p_" + _loc3_] != undefined)
   {
      _loc3_ = _loc3_ + 1;
   }
   var _mc = gamemc.createEmptyMovieClip("p_" + _loc3_,topmc.gs++);
   _mc._x = 200;
   _mc._y = 510;
   _mc.createEmptyMovieClip("horsemc",0);
   _mc.action = false;
   _mc._visible = false;
   _mc.loadfile = _global.Folder + _global.player.getswf;
   _global.Config.root.swfloader(_mc.loadfile,_mc.createEmptyMovieClip("mc",1));
   _mc.data = _global.player;
   CreateShadow(_mc);
   _mc.shadowmc.isshadow = false;
   _mc.combo = 0;
   _mc.combomax = 0;
   _mc.combotimer = 0;
   _mc.mode = "move";
   _mc.keyPush = true;
   _mc.runfire = false;
   _mc.fireNo = 0;
   _mc.team = 0;
   _mc.act = true;
   _mc.sleep = false;
   _mc.supper = false;
   _mc.remove = false;
   _mc.turned = false;
   _mc.turnedcd = 0;
   _mc.turnedcdmax = 0;
   _mc.turnedattch = null;
   _mc.nameMc = CreateName(_mc,19,"<font color=\"#ffcc00\">" + _global.player.name + "</font>");
   _mc.nameMc._y = -128;
   _mc.nameMc.xx = _mc.nameMc._width / 2;
   _mc.nameMc.target = _mc;
   _mc.nameMc.func = function()
   {
      this._xscale = this.target._xscale;
      this._x = this.target._xscale <= 0 ? this.xx : - this.xx;
   };
   _mc.changeName = function()
   {
      this.nameMc = CreateName(this,19,"<font color=\"#ffcc00\">" + _global.player.name + "</font>");
      this.nameMc._y = -128;
      this.nameMc.xx = this.nameMc._width / 2;
      this.nameMc.target = _mc;
      this.nameMc.func = function()
      {
         this._xscale = this.target._xscale;
         this._x = this.target._xscale <= 0 ? this.xx : - this.xx;
      };
   };
   _mc.isfly = false;
   _mc.flyatk = 0;
   _mc.flyspx = 0;
   _mc.flyspy = 0;
   _mc.flyhigh = 0;
   _mc.flyhit = false;
   _mc.flyagain = 2;
   _mc.setfly = function($high, $spx, $hit)
   {
      this.flyhigh = $high;
      this.flyspy = - this.flyhigh;
      this.flyspx = $spx;
      this.flyhit = $hit;
      this.flyagain = 2;
      this.mode = "fly";
      if(this.combomax == 0)
      {
         this.combomax = 20 + random(31);
      }
      this.mc.skin.gotoAndStop("hitc");
      return this;
   };
   _mc.flyMode = function()
   {
      if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.supper_tim = 0;
         this.supper = true;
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
               if(this.data.hp < 1)
               {
                  this.act = false;
                  this.mc.skin.gotoAndStop("die");
               }
            }
            this.flyagain = this.flyagain - 1;
         }
         else if(this.flyagain == 2 && this.flyhit)
         {
            hitFunc({target:this,same:false,width:this._width,height:20,both:true,movex:(this.flyspx <= 0 ? -10 : 10),fly:false,high:6,spx:this.flyspx,hit:false,audio:"HitMp3_" + random(3),effect:"Hit_mc_1"});
         }
      }
   };
   _mc.jumpHigh = 12;
   _mc.jumpY = - _mc.jumpHigh;
   _mc.jumpMode = function()
   {
      if(Ikey.isDoubleDown(Keys.left))
      {
         this.moveFunc((- _global.player.spx) * 2,0);
      }
      else if(Ikey.isDoubleDown(Keys.right))
      {
         this.moveFunc(_global.player.spx * 2,0);
      }
      else if(Ikey.isDown(Keys.left))
      {
         this.moveFunc(- _global.player.spx,0);
      }
      else if(Ikey.isDown(Keys.right))
      {
         this.moveFunc(_global.player.spx,0);
      }
      if(Ikey.isDown(Keys.up))
      {
         this.moveFunc(0,- _global.player.spy);
      }
      else if(Ikey.isDown(Keys.down))
      {
         this.moveFunc(0,_global.player.spy);
      }
      if(Ikey.isDown(Keys.attack))
      {
         this.mc.skin.gotoAndStop("jumpfire");
      }
      this._y += this.jumpY;
      this.mc.skin.mc.gotoAndStop(Math.abs(this.jumpY) >= this.jumpHigh / 2 ? (this.jumpY >= 0 ? 3 : 1) : 2);
      if(this.jumpY < this.jumpHigh)
      {
         this.jumpY = this.jumpY + 1;
      }
      else
      {
         this.jumpY = - this.jumpHigh;
         this.sleep = false;
         this.mode = "move";
      }
   };
   _mc.attach = function($id)
   {
      return this.attachMovie($id,"Light_mc",55);
   };
   _mc.moveFunc = function($spx, $spy)
   {
      var _loc2_ = this.shadowmc._y;
      this.shadowmc._x += $spx;
      this.shadowmc._y += $spy;
      MoveLock(this);
      this._x = this.shadowmc._x;
      this._y += this.shadowmc._y - _loc2_;
      false;
   };
   _mc.comMoveMode = function()
   {
      if(!Ikey.isDown(Keys.up) && !Ikey.isDown(Keys.down) && !Ikey.isDown(Keys.left) && !Ikey.isDown(Keys.right))
      {
         this.mc.skin.gotoAndStop(1);
      }
      else
      {
         if(Ikey.isDown(Keys.left))
         {
            this._xscale = - Math.abs(this._xscale);
            this.moveFunc(- _global.player.spx,0);
            this.mc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.right))
         {
            this._xscale = Math.abs(this._xscale);
            this.moveFunc(_global.player.spx,0);
            this.mc.skin.gotoAndStop("walk");
         }
         if(Ikey.isDown(Keys.up))
         {
            this.moveFunc(0,- _global.player.spy);
            this.mc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.down))
         {
            this.moveFunc(0,_global.player.spy);
            this.mc.skin.gotoAndStop("walk");
         }
         this._y = this.shadowmc._y;
      }
      if(Ikey.isDown(Keys.attack) && this.keyPush)
      {
         this.mode = "attack";
         this.mc.skin.gotoAndStop("fire" + random(this.mc.skin._totalframes - 6));
         this.keyPush = false;
      }
      else if(!Ikey.isDown(Keys.attack))
      {
         this.keyPush = true;
      }
   };
   _mc.moveMode = function()
   {
      if(!Ikey.isDown(Keys.up) && !Ikey.isDown(Keys.down) && !Ikey.isDown(Keys.left) && !Ikey.isDown(Keys.right))
      {
         this.mc.skin.gotoAndStop(1);
      }
      else
      {
         if(Ikey.isDoubleDown(Keys.left))
         {
            this._xscale = - Math.abs(this._xscale);
            this.moveFunc((- _global.player.spx) * 2,0);
            this.mc.skin.gotoAndStop("run");
         }
         else if(Ikey.isDoubleDown(Keys.right))
         {
            this._xscale = Math.abs(this._xscale);
            this.moveFunc(_global.player.spx * 2,0);
            this.mc.skin.gotoAndStop("run");
         }
         else if(Ikey.isDown(Keys.left))
         {
            this._xscale = - Math.abs(this._xscale);
            this.moveFunc(- _global.player.spx,0);
            this.mc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.right))
         {
            this._xscale = Math.abs(this._xscale);
            this.moveFunc(_global.player.spx,0);
            this.mc.skin.gotoAndStop("walk");
         }
         if(Ikey.isDown(Keys.up))
         {
            this.moveFunc(0,- _global.player.spy);
            if(!Ikey.isDoubleDown(Keys.left) && !Ikey.isDoubleDown(Keys.right))
            {
               this.mc.skin.gotoAndStop("walk");
            }
         }
         else if(Ikey.isDown(Keys.down))
         {
            this.moveFunc(0,_global.player.spy);
            if(!Ikey.isDoubleDown(Keys.left) && !Ikey.isDoubleDown(Keys.right))
            {
               this.mc.skin.gotoAndStop("walk");
            }
         }
         this._y = this.shadowmc._y;
      }
      if(Ikey.isDown(Keys.jump) && this.keyPush)
      {
         this.mode = "jump";
         this.jumpY = - this.jumpHigh;
         this.mc.skin.gotoAndStop("jump");
         CreateEffect(this,"Jumpchen_mc");
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.skill1) && this.keyPush)
      {
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
         _global.Config.root.healthmc.skill1.onPress();
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.skill2) && this.keyPush)
      {
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
         _global.Config.root.healthmc.skill2.onPress();
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.skill4) && this.keyPush)
      {
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
         _global.Config.root.healthmc.skill4.onPress();
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.skill3) && this.keyPush)
      {
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
         _global.Config.root.healthmc.skill3.onPress();
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.attack) && this.keyPush)
      {
         this.mode = "attack";
         this.fireNo = !(!Ikey.isDoubleDown(Keys.left) && !Ikey.isDoubleDown(Keys.right) || !this.comboskill.study) ? 2 : 0;
         this.runfire = this.fireNo == 2;
         this.mc.skin.gotoAndStop("fire" + this.fireNo);
         this.keyPush = false;
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
      }
      else if(!Ikey.isDown(Keys.skill1) && !Ikey.isDown(Keys.skill2) && !Ikey.isDown(Keys.skill3) && !Ikey.isDown(Keys.skill4) && !Ikey.isDown(Keys.jump) && !Ikey.isDown(Keys.attack))
      {
         this.keyPush = true;
      }
   };
   _mc.horseMoveMode = function()
   {
      if(!Ikey.isDown(Keys.up) && !Ikey.isDown(Keys.down) && !Ikey.isDown(Keys.left) && !Ikey.isDown(Keys.right))
      {
         this.horsemc.skin.gotoAndStop(1);
      }
      else
      {
         if(Ikey.isDown(Keys.left))
         {
            this._xscale = - Math.abs(this._xscale);
            this.moveFunc(- _global.player.spx,0);
            this.horsemc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.right))
         {
            this._xscale = Math.abs(this._xscale);
            this.moveFunc(_global.player.spx,0);
            this.horsemc.skin.gotoAndStop("walk");
         }
         if(Ikey.isDown(Keys.up))
         {
            this.moveFunc(0,- _global.player.spy);
            this.horsemc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.down))
         {
            this.moveFunc(0,_global.player.spy);
            this.horsemc.skin.gotoAndStop("walk");
         }
         this._y = this.shadowmc._y;
      }
   };
   _mc.attackSlay = function($skill)
   {
      if(!this.horse)
      {
         switch($skill.load)
         {
            case "Slay_A":
               this.mc.skin.gotoAndStop("slay0");
               this.mc.skin.mc.attach = "Slay_A";
               this.mc.skin.mc.skill = $skill;
               break;
            case "Slay_B":
               this.mc.skin.gotoAndStop("slay1");
               this.mc.skin.mc.attach = "Slay_B";
               this.mc.skin.mc.skill = $skill;
               break;
            case "Slay_C":
               this.mc.skin.gotoAndStop("fire2");
               CreateSlay("Slay_C",this).skill = $skill;
               break;
            case "Slay_D":
               this.mc.skin.gotoAndStop("slay0");
               this.mc.skin.mc.attach = "Slay_D0";
               this.mc.skin.mc.skill = $skill;
               break;
            case "Slay_E":
               this.mc.skin.gotoAndStop("slay0");
               this.mc.skin.mc.attach = "Slay_E";
               this.mc.skin.mc.skill = $skill;
         }
         this.mc.skin.mc.gotoAndPlay(1);
         this.mode = "";
      }
   };
   _mc.comboskill = _global.skill["get"](_global.player.select).连击;
   _mc.attackMode = function()
   {
      if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else if(this.mc.skin.mc._currentframe > this.mc.skin.mc._totalframes / 2)
      {
         if(Ikey.isDown(Keys.attack) && this.keyPush && this.fireNo < 3)
         {
            if(this.fireNo < 1 && this.comboskill.study || this.fireNo < 2 && this.comboskill.lvmin > 0 || this.fireNo == 2 && this.comboskill.lvmin > 1)
            {
               this.fireNo = this.fireNo + 1;
               this.mc.skin.gotoAndStop("fire" + this.fireNo);
            }
            this.keyPush = false;
         }
         if(!Ikey.isDown(Keys.attack))
         {
            this.keyPush = true;
         }
      }
   };
   _mc.relife = function()
   {
      Pet.action = true;
      this.Mubei.remove = true;
      this.supper = true;
      this.supper_tim = 0;
      this._alpha = 100;
      this.data.hp = this.data.getvalue("hpmax") - this.data.hp;
      this.data.mp = this.data.getvalue("mpmax") - this.data.mp;
      this.mc.skin.gotoAndStop(1);
      this.mode = "move";
      this.act = true;
      this.sleep = false;
   };
   _mc.dieLose = function()
   {
      var _loc4_ = new Array();
      for(var _loc6_ in _global.item.bag)
      {
         _loc4_.push({id:_loc6_,item:_global.item.bag[_loc6_]});
      }
      if(_loc4_.length > 0)
      {
         var _loc7_ = random(_loc4_.length);
         this.lose = _global.item.copyObject(_loc4_[_loc7_].item);
         this.lose.max = random(this.lose.max) + 1;
         this.lose.max = this.lose.max <= 10 ? this.lose.max : 10;
         this.lose.id = this.lose.name;
         delete this.lose.name;
         CreateLose(this);
         _global.item.delinbag(this.lose);
         false;
         false;
         delete this.lose;
      }
   };
   _mc.supper_tim = 0;
   _mc.supperFunc = function()
   {
      if(this.supper)
      {
         if(this.supper_tim < 90)
         {
            this.supper_tim = this.supper_tim + 1;
            if(this.supper_tim % 5 == 0)
            {
               this.mc._alpha = this.mc._alpha != 80 ? 80 : 100;
            }
         }
         else
         {
            this.mc._alpha = 100;
            this.supper_tim = 0;
            this.supper = false;
         }
      }
   };
   _mc.playercontrol = function()
   {
      if(this.mode == "attack")
      {
         this.attackMode();
      }
      else if(this.mode == "jump")
      {
         this.jumpMode();
      }
      else if(this.mode == "move")
      {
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
         this.moveMode();
      }
      else if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else
      {
         this.mc.skin.mc.nextFrame();
      }
      if(this.mc.skin.mc.func != undefined)
      {
         this.mc.skin.mc.func();
      }
   };
   _mc.comcontrol = function()
   {
      if(this.mode == "move")
      {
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
         this.comMoveMode();
      }
      else if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else
      {
         this.mc.skin.mc.nextFrame();
      }
      if(this.mc.skin.mc.func != undefined)
      {
         this.mc.skin.mc.func();
      }
   };
   _mc.horsecontrol = function()
   {
      if(this.mode == "move")
      {
         this.horseMoveMode();
      }
      else if(this.horsemc.skin.mc._currentframe >= this.horsemc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else
      {
         this.horsemc.skin.mc.nextFrame();
      }
      if(this.horsemc.skin.mc.func != undefined)
      {
         this.horsemc.skin.mc.func();
      }
   };
   _mc.turnedfunc = function($turned, $name, $cd)
   {
      this.attachMovie("Yanwu_mc","Yanwumc",69);
      this._visible = false;
      this.action = false;
      this.turnedcd = $cd;
      this.turnedcdmax = this.turnedcd;
      this.turnedattch = _global.icom["get"]($name).load;
      this.turned = $turned;
      if(this.turned)
      {
         _global.Config.root.swfloader(_global.Folder + "enemy.swf",this.mc);
      }
      else
      {
         _global.Config.root.swfloader(this.loadfile,this.mc);
         _global.Config.root.healthmc.icorefresh();
      }
   };
   _mc.horsespeed = 0;
   _mc.horsefunc = function()
   {
      this.attachMovie("Yanwu_mc","Yanwumc",69);
      this.turnedattch = _global.item["get"](_global.player.quick.horse).load;
      if(this.horse)
      {
         this.horsemc.unloadMovie();
         this.act = true;
         this.action = true;
         this.mc.back._alpha = this.mc.front.weapon._alpha = this.mc.front.effect._alpha = 100;
         this.mc.skin.gotoAndStop(1);
         this.mc._x = 0;
         this.mc._y = 0;
         this.horse = false;
         this.data.valuex.speed -= this.horsespeed;
         this.horsespeed = 0;
         this.nameMc._y = -128;
      }
      else
      {
         this.horsespeed = _global.item["get"](_global.player.quick.horse).speed;
         this.data.valuex.speed += this.horsespeed;
         this.action = false;
         _global.Config.root.swfloader(_global.Folder + "horse.swf",this.horsemc);
         this.mc.skin.gotoAndStop("horse");
         this.mc.back._alpha = this.mc.front.weapon._alpha = this.mc.front.effect._alpha = 0;
         this.horse = true;
      }
      this.mode = "move";
   };
   _mc.func = function()
   {
      if(this.action && !GoHome.act)
      {
         if(this.horse)
         {
            if(this.turnedattch != null)
            {
               this.horsemc.attach(this.turnedattch);
               this.nameMc._y -= this.horsemc._height / 2;
               this.turnedattch = null;
            }
            this.supperFunc();
            this.horsecontrol();
         }
         else if(this.mode == "fly")
         {
            this.flyMode();
         }
         else if(this.act)
         {
            if(this.turned)
            {
               if(this.turnedattch != null)
               {
                  this.mc.attach(this.turnedattch);
                  this.turnedattch = null;
               }
               this.comcontrol();
               if(this.turnedcd > 0)
               {
                  this.turnedcd = this.turnedcd - 1;
               }
               else
               {
                  this.turnedfunc(false,null);
               }
            }
            else
            {
               this.playercontrol();
            }
            this.supperFunc();
         }
         else if(this._alpha > 0)
         {
            this._alpha -= 10;
         }
         else if(gamemc["Mubei_mc_" + this._name] == null)
         {
            this.dieLose();
            Pet._visible = false;
            CreateMubei(this);
            This.attachMovie("Death_mc","Death_mc",5);
         }
      }
      if(this.horse)
      {
         if(this.mc.skin._currentframe == 1)
         {
            this.mc.skin.gotoAndStop("horse");
         }
         this.mc.front.weapon._alpha = this.mc.front.effect._alpha = 0;
      }
      this.shadowmc._alpha = this._alpha;
      this.shadowmc._visible = this._visible;
      this.nameMc.func();
   };
   _mc.equipFormat();
   return _mc;
}
function createRanger()
{
   var _loc3_ = 0;
   while(gamemc["p_" + _loc3_] != undefined)
   {
      _loc3_ = _loc3_ + 1;
   }
   var _mc = gamemc.createEmptyMovieClip("p_" + _loc3_,topmc.gs++);
   _mc._x = 200;
   _mc._y = 510;
   _mc.createEmptyMovieClip("horsemc",0);
   _mc.action = false;
   _mc._visible = false;
   _mc.loadfile = _global.Folder + _global.player.getswf;
   _global.Config.root.swfloader(_mc.loadfile,_mc.createEmptyMovieClip("mc",1));
   _mc.data = _global.player;
   CreateShadow(_mc);
   _mc.shadowmc.isshadow = false;
   _mc.combo = 0;
   _mc.combomax = 0;
   _mc.combotimer = 0;
   _mc.mode = "move";
   _mc.keyPush = true;
   _mc.runfire = false;
   _mc.fireNo = 0;
   _mc.team = 0;
   _mc.act = true;
   _mc.sleep = false;
   _mc.supper = false;
   _mc.remove = false;
   _mc.turned = false;
   _mc.turnedcd = 0;
   _mc.turnedcdmax = 0;
   _mc.turnedattch = null;
   _mc.nameMc = CreateName(_mc,19,"<font color=\"#ffcc00\">" + _global.player.name + "</font>");
   _mc.nameMc._y = -128;
   _mc.nameMc.xx = _mc.nameMc._width / 2;
   _mc.nameMc.target = _mc;
   _mc.nameMc.func = function()
   {
      this._xscale = this.target._xscale;
      this._x = this.target._xscale <= 0 ? this.xx : - this.xx;
   };
   _mc.changeName = function()
   {
      this.nameMc = CreateName(this,19,"<font color=\"#ffcc00\">" + _global.player.name + "</font>");
      this.nameMc._y = -128;
      this.nameMc.xx = this.nameMc._width / 2;
      this.nameMc.target = _mc;
      this.nameMc.func = function()
      {
         this._xscale = this.target._xscale;
         this._x = this.target._xscale <= 0 ? this.xx : - this.xx;
      };
   };
   _mc.isfly = false;
   _mc.flyatk = 0;
   _mc.flyspx = 0;
   _mc.flyspy = 0;
   _mc.flyhigh = 0;
   _mc.flyhit = false;
   _mc.flyagain = 2;
   _mc.setfly = function($high, $spx, $hit)
   {
      this.flyhigh = $high;
      this.flyspy = - this.flyhigh;
      this.flyspx = $spx;
      this.flyhit = $hit;
      this.flyagain = 2;
      this.mode = "fly";
      if(this.combomax == 0)
      {
         this.combomax = 20 + random(31);
      }
      this.mc.skin.gotoAndStop("hitc");
      return this;
   };
   _mc.flyMode = function()
   {
      if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.supper_tim = 0;
         this.supper = true;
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
               if(this.data.hp < 1)
               {
                  this.act = false;
                  this.mc.skin.gotoAndStop("die");
               }
            }
            this.flyagain = this.flyagain - 1;
         }
         else if(this.flyagain == 2 && this.flyhit)
         {
            hitFunc({target:this,same:false,width:this._width,height:20,both:true,movex:(this.flyspx <= 0 ? -10 : 10),fly:false,high:6,spx:this.flyspx,hit:false,audio:"HitMp3_" + random(3),effect:"Hit_mc_1"});
         }
      }
   };
   _mc.jumpHigh = 12;
   _mc.jumpY = - _mc.jumpHigh;
   _mc.jumpMode = function()
   {
      if(Ikey.isDoubleDown(Keys.left))
      {
         this.moveFunc((- _global.player.spx) * 2,0);
      }
      else if(Ikey.isDoubleDown(Keys.right))
      {
         this.moveFunc(_global.player.spx * 2,0);
      }
      else if(Ikey.isDown(Keys.left))
      {
         this.moveFunc(- _global.player.spx,0);
      }
      else if(Ikey.isDown(Keys.right))
      {
         this.moveFunc(_global.player.spx,0);
      }
      if(Ikey.isDown(Keys.up))
      {
         this.moveFunc(0,- _global.player.spy);
      }
      else if(Ikey.isDown(Keys.down))
      {
         this.moveFunc(0,_global.player.spy);
      }
      if(Ikey.isDown(Keys.attack))
      {
         this.mc.skin.gotoAndStop("jumpfire");
      }
      this._y += this.jumpY;
      this.mc.skin.mc.gotoAndStop(Math.abs(this.jumpY) >= this.jumpHigh / 2 ? (this.jumpY >= 0 ? 3 : 1) : 2);
      if(this.jumpY < this.jumpHigh)
      {
         this.jumpY = this.jumpY + 1;
      }
      else
      {
         this.jumpY = - this.jumpHigh;
         this.sleep = false;
         this.mode = "move";
      }
   };
   _mc.attach = function($id)
   {
      return this.attachMovie($id,"Light_mc",55);
   };
   _mc.moveFunc = function($spx, $spy)
   {
      var _loc2_ = this.shadowmc._y;
      this.shadowmc._x += $spx;
      this.shadowmc._y += $spy;
      MoveLock(this);
      this._x = this.shadowmc._x;
      this._y += this.shadowmc._y - _loc2_;
      false;
   };
   _mc.moveMode = function()
   {
      if(!Ikey.isDown(Keys.up) && !Ikey.isDown(Keys.down) && !Ikey.isDown(Keys.left) && !Ikey.isDown(Keys.right))
      {
         this.mc.skin.gotoAndStop(1);
      }
      else
      {
         if(Ikey.isDoubleDown(Keys.left))
         {
            this._xscale = - Math.abs(this._xscale);
            this.moveFunc((- _global.player.spx) * 2,0);
            this.mc.skin.gotoAndStop("run");
         }
         else if(Ikey.isDoubleDown(Keys.right))
         {
            this._xscale = Math.abs(this._xscale);
            this.moveFunc(_global.player.spx * 2,0);
            this.mc.skin.gotoAndStop("run");
         }
         else if(Ikey.isDown(Keys.left))
         {
            this._xscale = - Math.abs(this._xscale);
            this.moveFunc(- _global.player.spx,0);
            this.mc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.right))
         {
            this._xscale = Math.abs(this._xscale);
            this.moveFunc(_global.player.spx,0);
            this.mc.skin.gotoAndStop("walk");
         }
         if(Ikey.isDown(Keys.up))
         {
            this.moveFunc(0,- _global.player.spy);
            if(!Ikey.isDoubleDown(Keys.left) && !Ikey.isDoubleDown(Keys.right))
            {
               this.mc.skin.gotoAndStop("walk");
            }
         }
         else if(Ikey.isDown(Keys.down))
         {
            this.moveFunc(0,_global.player.spy);
            if(!Ikey.isDoubleDown(Keys.left) && !Ikey.isDoubleDown(Keys.right))
            {
               this.mc.skin.gotoAndStop("walk");
            }
         }
         this._y = this.shadowmc._y;
      }
      if(Ikey.isDown(Keys.jump) && this.keyPush)
      {
         this.mode = "jump";
         this.jumpY = - this.jumpHigh;
         this.mc.skin.gotoAndStop("jump");
         CreateEffect(this,"Jumpchen_mc");
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.skill1) && this.keyPush)
      {
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
         _global.Config.root.healthmc.skill1.onPress();
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.skill2) && this.keyPush)
      {
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
         _global.Config.root.healthmc.skill2.onPress();
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.skill4) && this.keyPush)
      {
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
         _global.Config.root.healthmc.skill4.onPress();
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.skill3) && this.keyPush)
      {
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
         _global.Config.root.healthmc.skill3.onPress();
         this.keyPush = false;
      }
      else if(Ikey.isDown(Keys.attack) && this.keyPush)
      {
         this.mode = "attack";
         this.fireNo = 0;
         this.mc.skin.gotoAndStop("fire" + this.fireNo);
         this.keyPush = false;
         Ikey.unDoubleDown(Keys.left);
         Ikey.unDoubleDown(Keys.right);
      }
      else if(!Ikey.isDown(Keys.skill1) && !Ikey.isDown(Keys.skill2) && !Ikey.isDown(Keys.skill3) && !Ikey.isDown(Keys.skill4) && !Ikey.isDown(Keys.jump) && !Ikey.isDown(Keys.attack))
      {
         this.keyPush = true;
      }
   };
   _mc.comMoveMode = function()
   {
      if(!Ikey.isDown(Keys.up) && !Ikey.isDown(Keys.down) && !Ikey.isDown(Keys.left) && !Ikey.isDown(Keys.right))
      {
         this.mc.skin.gotoAndStop(1);
      }
      else
      {
         if(Ikey.isDown(Keys.left))
         {
            this._xscale = - Math.abs(this._xscale);
            this.moveFunc(- _global.player.spx,0);
            this.mc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.right))
         {
            this._xscale = Math.abs(this._xscale);
            this.moveFunc(_global.player.spx,0);
            this.mc.skin.gotoAndStop("walk");
         }
         if(Ikey.isDown(Keys.up))
         {
            this.moveFunc(0,- _global.player.spy);
            this.mc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.down))
         {
            this.moveFunc(0,_global.player.spy);
            this.mc.skin.gotoAndStop("walk");
         }
         this._y = this.shadowmc._y;
      }
      if(Ikey.isDown(Keys.attack) && this.keyPush)
      {
         this.mode = "attack";
         this.mc.skin.gotoAndStop("fire" + random(this.mc.skin._totalframes - 6));
         this.keyPush = false;
      }
      else if(!Ikey.isDown(Keys.attack))
      {
         this.keyPush = true;
      }
   };
   _mc.horseMoveMode = function()
   {
      if(!Ikey.isDown(Keys.up) && !Ikey.isDown(Keys.down) && !Ikey.isDown(Keys.left) && !Ikey.isDown(Keys.right))
      {
         this.horsemc.skin.gotoAndStop(1);
      }
      else
      {
         if(Ikey.isDown(Keys.left))
         {
            this._xscale = - Math.abs(this._xscale);
            this.moveFunc(- _global.player.spx,0);
            this.horsemc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.right))
         {
            this._xscale = Math.abs(this._xscale);
            this.moveFunc(_global.player.spx,0);
            this.horsemc.skin.gotoAndStop("walk");
         }
         if(Ikey.isDown(Keys.up))
         {
            this.moveFunc(0,- _global.player.spy);
            this.horsemc.skin.gotoAndStop("walk");
         }
         else if(Ikey.isDown(Keys.down))
         {
            this.moveFunc(0,_global.player.spy);
            this.horsemc.skin.gotoAndStop("walk");
         }
         this._y = this.shadowmc._y;
      }
   };
   _mc.attackSlay = function($skill)
   {
      if(!this.horse)
      {
         this.mc.skin.gotoAndStop($skill.load);
         this.mc.skin.mc.attach = $skill.load;
         this.mc.skin.mc.skill = $skill;
         this.mc.skin.mc.gotoAndPlay(1);
         this.mode = "";
      }
   };
   _mc.attackMode = function()
   {
      if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else if(this.mc.skin.mc._currentframe > this.mc.skin.mc._totalframes / 2)
      {
      }
   };
   _mc.relife = function()
   {
      Pet.action = true;
      this.Mubei.remove = true;
      this.supper = true;
      this.supper_tim = 0;
      this._alpha = 100;
      this.data.hp = this.data.getvalue("hpmax") - this.data.hp;
      this.data.mp = this.data.getvalue("mpmax") - this.data.mp;
      this.mc.skin.gotoAndStop(1);
      this.mode = "move";
      this.act = true;
      this.sleep = false;
   };
   _mc.dieLose = function()
   {
      var _loc4_ = new Array();
      for(var _loc6_ in _global.item.bag)
      {
         _loc4_.push({id:_loc6_,item:_global.item.bag[_loc6_]});
      }
      if(_loc4_.length > 0)
      {
         var _loc7_ = random(_loc4_.length);
         this.lose = _global.item.copyObject(_loc4_[_loc7_].item);
         this.lose.max = random(this.lose.max) + 1;
         this.lose.max = this.lose.max <= 10 ? this.lose.max : 10;
         this.lose.id = this.lose.name;
         delete this.lose.name;
         CreateLose(this);
         _global.item.delinbag(this.lose);
         false;
         false;
         delete this.lose;
      }
   };
   _mc.supper_tim = 0;
   _mc.supperFunc = function()
   {
      if(this.supper)
      {
         if(this.supper_tim < 90)
         {
            this.supper_tim = this.supper_tim + 1;
            if(this.supper_tim % 5 == 0)
            {
               this.mc._alpha = this.mc._alpha != 80 ? 80 : 100;
            }
         }
         else
         {
            this.mc._alpha = 100;
            this.supper_tim = 0;
            this.supper = false;
         }
      }
   };
   _mc.playercontrol = function()
   {
      if(this.mode == "attack")
      {
         this.attackMode();
      }
      else if(this.mode == "jump")
      {
         this.jumpMode();
      }
      else if(this.mode == "move")
      {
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
         this.moveMode();
      }
      else if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else
      {
         this.mc.skin.mc.nextFrame();
      }
      if(this.mc.skin.mc.func != undefined)
      {
         this.mc.skin.mc.func();
      }
   };
   _mc.comcontrol = function()
   {
      if(this.mode == "move")
      {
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
         this.comMoveMode();
      }
      else if(this.mc.skin.mc._currentframe >= this.mc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else
      {
         this.mc.skin.mc.nextFrame();
      }
      if(this.mc.skin.mc.func != undefined)
      {
         this.mc.skin.mc.func();
      }
   };
   _mc.horsecontrol = function()
   {
      if(this.mode == "move")
      {
         this.horseMoveMode();
      }
      else if(this.horsemc.skin.mc._currentframe >= this.horsemc.skin.mc._totalframes)
      {
         this.sleep = false;
         this.mode = "move";
      }
      else
      {
         this.horsemc.skin.mc.nextFrame();
      }
      if(this.horsemc.skin.mc.func != undefined)
      {
         this.horsemc.skin.mc.func();
      }
   };
   _mc.turnedfunc = function($turned, $name, $cd)
   {
      this.attachMovie("Yanwu_mc","Yanwumc",69);
      this._visible = false;
      this.action = false;
      this.turnedcd = $cd;
      this.turnedcdmax = this.turnedcd;
      this.turnedattch = _global.icom["get"]($name).load;
      this.turned = $turned;
      if(this.turned)
      {
         _global.Config.root.swfloader(_global.Folder + "enemy.swf",this.mc);
      }
      else
      {
         _global.Config.root.swfloader(this.loadfile,this.mc);
         _global.Config.root.healthmc.icorefresh();
      }
   };
   _mc.horsespeed = 0;
   _mc.horsefunc = function()
   {
      this.attachMovie("Yanwu_mc","Yanwumc",69);
      this.turnedattch = _global.item["get"](_global.player.quick.horse).load;
      if(this.horse)
      {
         this.horsemc.unloadMovie();
         this.act = true;
         this.action = true;
         this.mc.back._alpha = this.mc.front.weapon._alpha = this.mc.front.effect._alpha = 100;
         this.mc.skin.gotoAndStop(1);
         this.mc._x = 0;
         this.mc._y = 0;
         this.horse = false;
         this.data.valuex.speed -= this.horsespeed;
         this.horsespeed = 0;
         this.nameMc._y = -128;
      }
      else
      {
         this.horsespeed = _global.item["get"](_global.player.quick.horse).speed;
         this.data.valuex.speed += this.horsespeed;
         this.action = false;
         _global.Config.root.swfloader(_global.Folder + "horse.swf",this.horsemc);
         this.mc.skin.gotoAndStop("horse");
         this.mc.back._alpha = this.mc.front.weapon._alpha = this.mc.front.effect._alpha = 0;
         this.horse = true;
      }
      this.mode = "move";
   };
   _mc.func = function()
   {
      if(this.action && !GoHome.act)
      {
         if(this.horse)
         {
            if(this.turnedattch != null)
            {
               this.horsemc.attach(this.turnedattch);
               this.nameMc._y -= this.horsemc._height / 2;
               this.turnedattch = null;
            }
            this.supperFunc();
            this.horsecontrol();
         }
         else if(this.mode == "fly")
         {
            this.flyMode();
         }
         else if(this.act)
         {
            if(this.turned)
            {
               if(this.turnedattch != null)
               {
                  this.mc.attach(this.turnedattch);
                  this.turnedattch = null;
               }
               this.comcontrol();
               if(this.turnedcd > 0)
               {
                  this.turnedcd = this.turnedcd - 1;
               }
               else
               {
                  this.turnedfunc(false,null);
               }
            }
            else
            {
               this.playercontrol();
            }
            this.supperFunc();
         }
         else if(this._alpha > 0)
         {
            this._alpha -= 10;
         }
         else if(gamemc["Mubei_mc_" + this._name] == null)
         {
            this.dieLose();
            Pet._visible = false;
            CreateMubei(this);
            This.attachMovie("Death_mc","Death_mc",5);
         }
      }
      if(this.horse)
      {
         if(this.mc.skin._currentframe == 1)
         {
            this.mc.skin.gotoAndStop("horse");
         }
         this.mc.front.weapon._alpha = this.mc.front.effect._alpha = 0;
      }
      this.shadowmc._alpha = this._alpha;
      this.shadowmc._visible = this._visible;
      this.nameMc.func();
   };
   _mc.equipFormat();
   return _mc;
}
function createMagicer()
{
   return null;
}
Player = _global.player.select != 0 ? (_global.player.select != 1 ? createMagicer() : createRanger()) : createSoldier();
Player.drawAni = function($load)
{
   if(this.horse)
   {
      this.horsefunc();
      removeMovieClip(this.Yanwumc);
   }
   var _loc4_ = _root.createEmptyMovieClip("Draw_Ani_Mc",567);
   _loc4_.createEmptyMovieClip("bgmc",0).useHandCursor = false;
   _loc4_.bgmc.beginFill(0,100);
   _loc4_.bgmc.moveTo(-20,0);
   _loc4_.bgmc.lineTo(940,0);
   _loc4_.bgmc.lineTo(940,600);
   _loc4_.bgmc.lineTo(-20,600);
   _loc4_.bgmc.lineTo(-20,0);
   _loc4_.bgmc.endFill();
   _loc4_.bgmc.onPress = function()
   {
   };
   _global.Config.root.maskmc.act = false;
   while(MapCOM.length > 0)
   {
      MapComMax++;
      removeMovieClip(MapCOM[0].shadowmc);
      removeMovieClip(MapCOM[0]);
      MapCOM.shift();
   }
   _loc4_.bmd = [[],[],[]];
   _loc4_.arr = [[],[],[]];
   _loc4_.arr[0] = _global.player.select != 0 ? (_global.player.select != 1 ? [] : [1,16]) : [1,6,11,16,21];
   _loc4_.arr[1] = [1,5,9,13,17,21,25,29];
   _loc4_.arr[2] = [1];
   _loc4_.createTextField("T",2,0,290,940,20);
   _loc4_.T.autoSize = "center";
   _loc4_.html = true;
   _loc4_.createEmptyMovieClip("lmc",1);
   _loc4_.lmc.loadMovie(_global.Folder + "pame.swf");
   _loc4_.createEmptyMovieClip("mmc",3);
   _loc4_.attachMovie("Pet_Change_Ani","Pet_Change_Ani",5).gotoAndStop(1);
   _loc4_.f = false;
   _loc4_.g = false;
   _loc4_.i = 0;
   _loc4_.w = 0;
   _loc4_.si = -1;
   _loc4_.wmc = this;
   _loc4_.write = false;
   _loc4_.read = function()
   {
      var _loc3_ = this.lmc.getBytesLoaded() / this.lmc.getBytesTotal() * 100 >> 0;
      this.T.htmlText = "正在加载中. . .    <font color=\"#ffff00\">" + _loc3_ + "%</font>";
      if(_loc3_ >= 100 && this.T)
      {
         this.T.removeTextField();
         if(this.f)
         {
            this.g = true;
         }
         else
         {
            this.f = true;
         }
      }
      if(this.write)
      {
         this.bmd[this.i].push(_global.Config.root.drawImage(this.wmc,Math.ceil(this.wmc._width),Math.ceil(this.wmc._height)));
         this.arr[this.i].shift();
         this.write = false;
         if(this.arr[this.i].length == 0)
         {
            this.i = this.i + 1;
            this.w = 0;
            if(this.i == this.arr.length)
            {
               this.wmc.mc.skin.gotoAndStop(1);
               if(this.f)
               {
                  this.g = true;
               }
               else
               {
                  this.f = true;
               }
            }
         }
      }
      else
      {
         if(this.si != this.i)
         {
            this.si = this.i;
            switch(this.si)
            {
               case 0:
                  this.wmc.mc.skin.gotoAndStop("stand");
                  break;
               case 1:
                  this.wmc.mc.skin.gotoAndStop("walk");
                  break;
               case 2:
                  this.wmc.mc.skin.gotoAndStop("hitc");
            }
         }
         this.wmc.mc.skin.mc.gotoAndStop(this.arr[this.i][0]);
         this.write = true;
      }
   };
   _loc4_.onEnterFrame = function()
   {
      if(this.g)
      {
         this._x = 20;
         this.Pet_Change_Ani._x = -20;
         this.Pet_Change_Ani.play();
         _global.newVolume(1,0);
         this.mmc.beginFill(0,1);
         this.mmc.moveTo(0,0);
         this.mmc.lineTo(900,0);
         this.mmc.lineTo(900,600);
         this.mmc.lineTo(0,600);
         this.mmc.lineTo(0,0);
         this.mmc.endFill();
         this.lmc.setMask(this.mmc);
         this.lmc.init(this.bmd);
         delete this.arr;
         delete this.onEnterFrame;
      }
      else
      {
         this.read();
      }
   };
};
Pet = createPet();
Pet._x = Pet.shadowmc._x = Player._x - 50;
Pet._y = Pet.shadowmc._y = Player._y;
FormatMap();
