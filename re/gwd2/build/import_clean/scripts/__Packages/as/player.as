class as.player extends as.perty
{
   var sec = 0;
   var select = 0;
   var name = "玩家";
   var equip = {title:null,fashion:null,acca:null,accb:null,ling:null,head:null,ribbon:null,back:null,gloves:null,coat:null,ring:null,weapon:null,shoes:null};
   var equipitem = {title:null,fashion:null,acca:null,accb:null,ling:null,head:null,ribbon:null,back:null,gloves:null,coat:null,ring:null,weapon:null,shoes:null};
   var display = {back:false,ling:false};
   var quick = {tool0:null,tool1:null,tool2:null,tool3:null,tool4:null,skill0:null,skill1:null,skill2:null,skill3:null,skill4:null,horse:null};
   var keys = {up:87,down:83,left:65,right:68,attack:74,jump:75,tool0:49,tool1:50,tool2:51,tool3:52,tool4:53,skill0:72,skill1:85,skill2:73,skill3:79,skill4:76,horse:81};
   var pet = {select:0,chang:false,pet0:{name:["传传","传传","传传","传传","传传"],ico:["Pet_A_Ico_Lv0","Pet_A_Ico_Lv1","Pet_A_Ico_Lv2","Pet_A_Ico_Lv3","Pet_A_Ico_Lv4"],load:["Pet_A_0_Mc","Pet_A_1_Mc","Pet_A_2_Mc","Pet_A_3_Mc","Pet_A_4_Mc"],text:"额外增加角色%s%的生命值！",text0:"额外增加角色%s的攻击力！",chang:0,lno:0,lv:0,exp:{},expmax:50,atk:0,thump:1,added:5,added0:50},pet1:{name:["动动","动动","动动","动动","动动"],ico:["Pet_B_Ico_Lv0","Pet_B_Ico_Lv1","Pet_B_Ico_Lv2","Pet_B_Ico_Lv3","Pet_B_Ico_Lv4"],load:["Pet_B_0_Mc","Pet_B_1_Mc","Pet_B_2_Mc","Pet_B_3_Mc","Pet_B_4_Mc"],text:"额外增加角色%s%的移动速度！",text0:"额外增加角色%s的攻击力！",chang:0,lno:0,lv:0,exp:{},expmax:50,atk:0,thump:1,added:20,added0:50},pet2:{name:["力力","力力","力力","力力","力力"],ico:["Pet_C_Ico_Lv0","Pet_C_Ico_Lv1","Pet_C_Ico_Lv2","Pet_C_Ico_Lv3","Pet_C_Ico_Lv4"],load:["Pet_C_0_Mc","Pet_C_1_Mc","Pet_C_2_Mc","Pet_C_3_Mc","Pet_C_4_Mc"],text:"额外增加角色%s%的魔法值！",text0:"额外增加角色%s的攻击力！",chang:0,lno:0,lv:0,exp:{},expmax:50,atk:0,thump:1,added:5,added0:50},pet3:{name:["真真","真真","真真","真真","真真"],ico:["Pet_D_Ico_Lv0","Pet_D_Ico_Lv1","Pet_D_Ico_Lv2","Pet_D_Ico_Lv3","Pet_D_Ico_Lv4"],load:["Pet_D_0_Mc","Pet_d_1_Mc","Pet_D_2_Mc","Pet_D_3_Mc","Pet_D_4_Mc"],text:"额外增加角色%s的防御力！",text0:"额外增加角色%s的攻击力！",chang:0,lno:0,lv:0,exp:{},expmax:50,atk:0,thump:1,added:5,added0:50}};
   function player()
   {
      super();
      this.sec = new Date().getSeconds();
      var _loc3_ = 0;
      while(this.pet["pet" + _loc3_] != undefined)
      {
         this.pet["pet" + _loc3_].exp = as.ino.create(0);
         _loc3_ = _loc3_ + 1;
      }
      this.expmax = this.lvexp(this.getexp(),this.lv + 1);
      this.hp = 100;
      this.mp = 100;
      this.hpmax = this.hp;
      this.mpmax = this.mp;
      this.rhp = 1;
      this.rmp = 0.5;
      this.atk = 10;
      this.def = 0;
      this.thump = 1;
      this.miss = 1;
      this.spx = 5;
      this.spy = 3;
      if(this.pet.select == 0 || this.pet.select == 3)
      {
         this.pet["pet" + this.pet.select].atk = int(this.getvalue("atk") / 3) + (this.pet["pet" + this.pet.select].lv + 1) * 10;
         this.pet["pet" + this.pet.select].thump = int(this.getvalue("thump") / 2);
      }
      else
      {
         this.pet["pet" + this.pet.select].atk = int(this.getvalue("atk") / 8) + (this.pet["pet" + this.pet.select].lv + 1) * 5;
         this.pet["pet" + this.pet.select].thump = int(this.getvalue("thump") / 2);
      }
   }
   function petchange()
   {
      this.pet["pet" + this.pet.select].lno = 0;
      this.pet["pet" + this.pet.select].lv = 0;
      this.pet["pet" + this.pet.select].chang = this.pet["pet" + this.pet.select].chang + 1;
      this.pet["pet" + this.pet.select].exp.value = - this.pet["pet" + this.pet.select].exp.value;
      this.pet.chang = true;
      this.lv = - this.lv;
      this.exp = - this.exp;
      this.expmax = - this.expmax;
      this.expmax = 100;
      this.hp = - this.hp;
      this.mp = - this.mp;
      this.hpmax = - this.hpmax;
      this.mpmax = - this.mpmax;
      this.rhp = - this.rhp;
      this.rmp = - this.rmp;
      this.atk = - this.atk;
      this.def = - this.def;
      this.thump = - this.thump;
      this.miss = - this.miss;
      this.speed = - this.speed;
      this.hp = 100;
      this.mp = 100;
      this.hpmax = this.hp;
      this.mpmax = this.mp;
      this.rhp = 1;
      this.rmp = 0.5;
      this.atk = 10;
      this.def = 0;
      this.thump = 1;
      this.miss = 1;
      this.speed = 100;
      this.valuex.hpmax = 0;
      this.valuex.mpmax = 0;
      this.valuex.rhp = 0;
      this.valuex.rmp = 0;
      this.valuex.atk = 0;
      this.valuex.def = 0;
      this.valuex.thump = 0;
      this.valuex.miss = 0;
      this.valuex.speed = 0;
      this.equip = {title:null,fashion:null,acca:null,accb:null,ling:null,head:null,ribbon:null,back:null,gloves:null,coat:null,ring:null,weapon:null,shoes:null};
      this.equipitem = {title:null,fashion:null,acca:null,accb:null,ling:null,head:null,ribbon:null,back:null,gloves:null,coat:null,ring:null,weapon:null,shoes:null};
      if(this.pet.select == 0 || this.pet.select == 3)
      {
         this.pet["pet" + this.pet.select].atk = int(this.getvalue("atk") / 3) + (this.pet["pet" + this.pet.select].lv + 1) * 10;
         this.pet["pet" + this.pet.select].thump = int(this.getvalue("thump") / 2);
      }
      else
      {
         this.pet["pet" + this.pet.select].atk = int(this.getvalue("atk") / 8) + (this.pet["pet" + this.pet.select].lv + 1) * 5;
         this.pet["pet" + this.pet.select].thump = int(this.getvalue("thump") / 2);
      }
      var _loc3_ = _global.Config.root.getNextHighestDepth();
      _global.Config.root.attachMovie("Pet_Change_Fin","Pet_Change_Fin_Mc",_loc3_);
      _global.Config.root.maskmc.act = true;
      _global.newVolume(1,100);
      this.petadded();
   }
   function petadded()
   {
      var _loc2_ = this.pet["pet" + this.pet.select].lno;
      if(this.pet["pet" + this.pet.select].chang)
      {
         this.atk = - this.pet["pet" + this.pet.select].added0;
         this.pet["pet" + this.pet.select].added0 = 50 * (_loc2_ + 1);
         this.atk = this.pet["pet" + this.pet.select].added0;
      }
   }
   function petlvup()
   {
      if(this.pet["pet" + this.pet.select].lv < 109)
      {
         this.pet["pet" + this.pet.select].lv = this.pet["pet" + this.pet.select].lv + 1;
         this.pet["pet" + this.pet.select].exp.value = - this.pet["pet" + this.pet.select].expmax;
         this.pet["pet" + this.pet.select].expmax = this.lvexp(50,this.pet["pet" + this.pet.select].lv);
         if(this.pet["pet" + this.pet.select].lno < this.pet["pet" + this.pet.select].load.length - 1)
         {
            var _loc3_ = int(this.pet["pet" + this.pet.select].lv / 10);
            if(this.pet["pet" + this.pet.select].lno != _loc3_)
            {
               this.pet.chang = true;
               if(this.pet["pet" + this.pet.select].chang > 0)
               {
                  this.atk = 50;
               }
               this.pet["pet" + this.pet.select].lno = _loc3_;
            }
         }
         this.petadded();
         _global.Config.root.reloadDEF();
      }
   }
   function petlvupfunc()
   {
      if(this.pet.select == 0 || this.pet.select == 3)
      {
         this.pet["pet" + this.pet.select].atk = int(this.getvalue("atk") / 3) + (this.pet["pet" + this.pet.select].lv + 1) * 10;
         this.pet["pet" + this.pet.select].thump = int(this.getvalue("thump") / 2);
      }
      else
      {
         this.pet["pet" + this.pet.select].atk = int(this.getvalue("atk") / 8) + (this.pet["pet" + this.pet.select].lv + 1) * 5;
         this.pet["pet" + this.pet.select].thump = int(this.getvalue("thump") / 2);
      }
      if(this.pet["pet" + this.pet.select].exp.value >= this.pet["pet" + this.pet.select].expmax)
      {
         this.petlvup();
         return true;
      }
      return false;
   }
   function maxlock()
   {
      this.lv = this.lv <= 119 ? 0 : 119 - this.lv;
      if(this.lv >= 119)
      {
         this.exp = - this.exp;
         this.expmax = - this.expmax;
         this.expmax = 34778;
      }
      if(this.lv < 0)
      {
         this.lv = - this.lv;
      }
      if(this.hpmax < 0)
      {
         this.hpmax = - this.hpmax;
         this.hpmax = 200;
      }
      if(this.mpmax < 0)
      {
         this.mpmax = - this.mpmax;
         this.mpmax = 100;
      }
      if(this.rhp < 0)
      {
         this.rhp = - this.rhp;
         this.rhp = 11;
      }
      if(this.rmp < 0)
      {
         this.rmp = - this.rmp;
         this.rmp = 6;
      }
      if(this.atk < 0)
      {
         this.atk = - this.atk;
         this.atk = 110;
      }
      if(this.def < 0)
      {
         this.def = - this.def;
      }
      if(this.thump < 0)
      {
         this.thump = - this.thump;
         this.thump = 1;
      }
      if(this.miss < 0)
      {
         this.miss = - this.miss;
         this.miss = 1;
      }
      if(this.speed < 0)
      {
         this.speed = - this.speed;
         this.speed = 200;
      }
      this.hpmax = this.hpmax <= 5200 ? 0 : 5200 - this.hpmax;
      this.mpmax = this.mpmax <= 4000 ? 0 : 4000 - this.mpmax;
      this.rhp = this.rhp <= 100 ? (this.rhp >= 1 ? 0 : 1 - this.rhp) : 100 - this.rhp;
      this.rmp = this.rmp <= 100 ? (this.rmp >= 0.5 ? 0 : 0.5 - this.rmp) : 100 - this.rmp;
      if(this.select == 0)
      {
         this.atk = this.atk <= 1800 ? 0 : 1800 - this.atk;
      }
      else if(this.select == 1)
      {
         this.atk = this.atk <= 2500 ? 0 : 2500 - this.atk;
      }
      this.def = this.def <= 650 ? 0 : 650 - this.def;
      this.thump = this.thump <= 78 ? 0 : 78 - this.thump;
      this.miss = this.miss <= 50 ? 0 : 50 - this.miss;
      this.speed = this.speed <= 220 ? 0 : 220 - this.speed;
      this.valuex.hpmax = this.valuex.hpmax <= 85000 ? (!(isNaN(this.valuex.hpmax) || this.valuex.hpmax < 0) ? this.valuex.hpmax : 0) : 85000;
      this.valuex.mpmax = this.valuex.mpmax <= 7500 ? (!(isNaN(this.valuex.mpmax) || this.valuex.mpmax < 0) ? this.valuex.mpmax : 0) : 7500;
      this.valuex.rhp = this.valuex.rhp <= 300 ? (!(isNaN(this.valuex.rhp) || this.valuex.rhp < 0) ? this.valuex.rhp : 0) : 300;
      this.valuex.rmp = this.valuex.rmp <= 300 ? (!(isNaN(this.valuex.rmp) || this.valuex.rmp < 0) ? this.valuex.rmp : 0) : 300;
      if(this.select == 0)
      {
         this.valuex.atk = this.valuex.atk <= 8000 ? (!(isNaN(this.valuex.atk) || this.valuex.atk < 0) ? this.valuex.atk : 0) : 8000;
      }
      else if(this.select == 1)
      {
         this.valuex.atk = this.valuex.atk <= 9000 ? (!(isNaN(this.valuex.atk) || this.valuex.atk < 0) ? this.valuex.atk : 0) : 9000;
      }
      this.valuex.def = this.valuex.def <= 2500 ? (!(isNaN(this.valuex.def) || this.valuex.def < 0) ? this.valuex.def : 0) : 2500;
      this.valuex.thump = this.valuex.thump <= 78 ? (!(isNaN(this.valuex.thump) || this.valuex.thump < 0) ? this.valuex.thump : 0) : 78;
      this.valuex.miss = this.valuex.miss <= 50 ? (!(isNaN(this.valuex.miss) || this.valuex.miss < 0) ? this.valuex.miss : 0) : 50;
      this.valuex.speed = this.valuex.speed <= 400 ? (!(isNaN(this.valuex.speed) || this.valuex.speed < 0) ? this.valuex.speed : 0) : 400;
   }
   function lvup()
   {
      switch(this.select)
      {
         case 0:
            this.hp = 20;
            this.mp = 10;
            this.hpmax = 20;
            this.mpmax = 10;
            this.atk = 3;
            this.def = 2;
            break;
         case 1:
            this.hp = 10;
            this.mp = 10;
            this.hpmax = 10;
            this.mpmax = 10;
            this.atk = 5;
            this.def = 2;
            break;
         case 2:
            this.hp = 5;
            this.mp = 20;
            this.hpmax = 5;
            this.mpmax = 20;
            this.atk = 5;
            this.def = 1;
      }
      this.petadded();
      this.lv = 1;
      this.exp = - this.expmax;
      this.value.expmax = [0,0,0];
      if(this.lv > 99)
      {
         var _loc3_ = [101000,105800,110700,115800,120900,126100,131500,137000,142500,148200,154000,159900,165900,172000,494400,574700,614300,650200,682200,710200];
         this.expmax = _loc3_[this.lv - 100];
      }
      else
      {
         this.expmax = this.lvexp(this.getexp(),this.lv + 1);
      }
      this.hp = this.getvalue("hpmax") - this.hp;
      this.mp = this.getvalue("mpmax") - this.mp;
      if(this.pet.select == 0 || this.pet.select == 3)
      {
         this.pet["pet" + this.pet.select].atk = int(this.getvalue("atk") / 3) + (this.pet["pet" + this.pet.select].lv + 1) * 10;
         this.pet["pet" + this.pet.select].thump = int(this.getvalue("thump") / 2);
      }
      else
      {
         this.pet["pet" + this.pet.select].atk = int(this.getvalue("atk") / 8) + (this.pet["pet" + this.pet.select].lv + 1) * 5;
         this.pet["pet" + this.pet.select].thump = int(this.getvalue("thump") / 2);
      }
      _global.Config.root.reloadDEF();
   }
   function addvalue($hp, $mp)
   {
      this.hp = $hp;
      if(this.hp > this.getvalue("hpmax"))
      {
         this.hp = this.getvalue("hpmax") - this.hp;
      }
      this.mp = $mp;
      if(this.mp > this.getvalue("mpmax"))
      {
         this.mp = this.getvalue("mpmax") - this.mp;
      }
   }
   function getexp()
   {
      return [80,100,100][this.select];
   }
   function get getjobcn()
   {
      return ["战士","游侠","魔法师"][this.select];
   }
   function get getico()
   {
      return ["战士头像","游侠头像","魔法师头像"][this.select];
   }
   function get getswf()
   {
      return ["soldier.swf","ranger.swf","magicer.swf"][this.select];
   }
   function pertycn($perty)
   {
      return {hp:"生命值",mp:"魔法值",hpmax:"生命值上限",mpmax:"魔法值上限",rhp:"生命回复",rmp:"魔法回复",atk:"攻击力",def:"防御力",thump:"暴击率",miss:"躲闪率",spx:"平移速度",spy:"竖移速度",speed:"移动速度"}[$perty];
   }
   function partcn($part)
   {
      return {title:"称号",fashion:"时装",acca:"护身符",accb:"肩膀",ling:"灵",head:"头部",ribbon:"项链",back:"背部",gloves:"手套",coat:"衣服",ring:"戒指",weapon:"武器",shoes:"鞋子"}[$part];
   }
   function lvexp($exp, $lv)
   {
      var _loc2_ = $exp;
      var _loc1_ = 0;
      while(_loc1_ <= $lv)
      {
         _loc2_ = _loc2_ * _loc1_ / ($lv * 1.2468) + _loc1_ * $exp;
         _loc1_ = _loc1_ + 1;
      }
      false;
      return !isNaN(_loc2_) ? Math.ceil(_loc2_) : 0;
   }
   static function logs($func)
   {
      $func();
   }
   function lvupfunc()
   {
      if(this.exp >= this.expmax)
      {
         this.lvup();
         return true;
      }
      if(this.hp > 0 && this.sec != new Date().getSeconds())
      {
         var _loc3_ = this.getvalue("rhp");
         var _loc2_ = this.getvalue("rmp");
         if(isNaN(_loc3_) || _loc3_ < 1)
         {
            this.value.rhp = [0,1,0];
         }
         if(isNaN(_loc2_) || _loc2_ < 1)
         {
            this.value.rmp = [0,0.5,0];
         }
         this.addvalue(_loc3_,_loc2_);
         this.sec = new Date().getSeconds();
      }
      return false;
   }
}
