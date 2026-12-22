class as.skill
{
   var ALLSKILL = [];
   function skill()
   {
      this.soldier();
      this.ranger();
   }
   function add($config)
   {
      this.ALLSKILL[$config.id][$config.name] = {load:$config.load,ico:$config.ico,type:$config.type,name:$config.name,text:$config.text,sell:$config.sell,study:$config.study,mp:$config.mp,mppc:$config.mppc,lv:$config.lv,cd:0,cdmax:$config.cdmax,lvmin:0,lvmax:$config.lvupmax,beishu:$config.beishu};
   }
   function §get§($id)
   {
      return this.ALLSKILL[$id];
   }
   function soldier()
   {
      var _loc2_ = 0;
      this.ALLSKILL[_loc2_] = new Object();
      this.add({id:_loc2_,load:null,ico:"Skill_x5",type:false,name:"连击",text:"让战士可以华丽的使出一套剑法！",sell:30,study:false,mp:0,lv:0,cdmax:0,lvupmax:2,beishu:0});
      this.add({id:_loc2_,load:null,ico:"Skill_x4",type:false,name:"强身健体",text:"锻炼自身体魄让身体变得更加强大，每升一级将提高20点生命力！",sell:50,study:false,mp:0,lv:5,cdmax:0,lvupmax:10,beishu:0});
      this.add({id:_loc2_,load:null,ico:"Skill_x3",type:false,name:"迅捷之术",text:"锻炼脚力，让自己可以像风一样移动，每升一级将提高1%的移动速度！",sell:50,study:false,mp:0,lv:10,cdmax:0,lvupmax:10,beishu:0});
      this.add({id:_loc2_,load:null,ico:"Skill_x2",type:false,name:"剑术大师",text:"深度修行让自己的剑术如仙人一样，每升一级将提高10点攻击力！",sell:50,study:false,mp:0,lv:15,cdmax:0,lvupmax:10,beishu:0});
      this.add({id:_loc2_,load:null,ico:"Skill_x1",type:false,name:"小强之体",text:"让自己的身体和小强一样可以快速恢复，每升一级将提高1点的恢复能力！",sell:100,study:false,mp:0,lv:20,cdmax:0,lvupmax:5,beishu:0});
      this.add({id:_loc2_,load:"Slay_C",ico:"Skill_0",type:true,name:"穿心剑法",text:"将气贯穿进剑内然后朝前方射出，形成一股强大的剑气！每升一级技能都会增加10%的伤害！",sell:50,study:false,mp:10,mppc:0.5,lv:0,cdmax:150,lvupmax:10,beishu:0.05});
      this.add({id:_loc2_,load:"Slay_A",ico:"Skill_5",type:true,name:"无名操剑术",text:"技艺精湛的剑士会用意念将剑气在前方挥砍！每升一级技能都会增加10%的伤害！",sell:100,study:false,mp:15,mppc:0.5,lv:10,cdmax:150,lvupmax:10,beishu:0.05});
      this.add({id:_loc2_,load:"Slay_B",ico:"Skill_2",type:true,name:"力劈山河",text:"双手举剑用力超前砍去，由于力气过大，同时可砍中数名敌人！每升一级技能都会增加10%的伤害！",sell:200,study:false,mp:20,mppc:0.5,lv:20,cdmax:150,lvupmax:10,beishu:0.05});
      this.add({id:_loc2_,load:"Slay_D",ico:"Skill_1",type:true,name:"无影追魂剑",text:"召唤剑之魂从天而降同时击中全屏的敌人！每升一级技能都会增加10%的伤害！",sell:500,study:false,mp:30,mppc:0.5,lv:30,cdmax:300,lvupmax:10,beishu:0.02});
      this.add({id:_loc2_,load:"Slay_E",ico:"Skill_3",type:true,name:"旋风回天",text:"将剑气围绕身体旋转使得敌人无法靠近同时也可以击退身边的敌人！每升一级技能都会增加10%的伤害！",sell:300,study:false,mp:25,mppc:0.5,lv:40,cdmax:300,lvupmax:10,beishu:0.05});
      false;
   }
   function ranger()
   {
      var _loc2_ = 1;
      this.ALLSKILL[_loc2_] = new Object();
      this.add({id:_loc2_,load:null,ico:"Skill_x6",type:false,name:"箭速如风",text:"日积月累的锻炼自己的拉弓能力，使得自己拉弓的速度越来越快，每升一级都可以提升一点拉弓的速度！",sell:30,study:false,mp:0,lv:5,cdmax:0,lvupmax:10,beishu:0});
      this.add({id:_loc2_,load:null,ico:"Skill_x4",type:false,name:"强身健体",text:"锻炼自身体魄让身体变得更加强大，每升一级将提高20点生命力！",sell:50,study:false,mp:0,lv:10,cdmax:0,lvupmax:10,beishu:0});
      this.add({id:_loc2_,load:null,ico:"Skill_x3",type:false,name:"迅捷之术",text:"锻炼脚力，让自己可以像风一样移动，每升一级将提高2%的移动速度！",sell:50,study:false,mp:0,lv:19,cdmax:0,lvupmax:10,beishu:0});
      this.add({id:_loc2_,load:null,ico:"Skill_x2",type:false,name:"箭术大师",text:"深度修行让自己的剑术如仙人一样，每升一级将提高10点攻击力！",sell:50,study:false,mp:0,lv:29,cdmax:0,lvupmax:10,beishu:0});
      this.add({id:_loc2_,load:null,ico:"Skill_x1",type:false,name:"小强之体",text:"让自己的身体和小强一样可以快速恢复，每升一级将提高1点的恢复能力！",sell:100,study:false,mp:0,lv:39,cdmax:0,lvupmax:5,beishu:0});
      this.add({id:_loc2_,load:"Ranger_Slay_0",ico:"Ranger_Slay_0",type:true,name:"近战突刺",text:"抽出一把箭集合全身力气超前刺去，此举可以将近身的敌人击退。",sell:50,study:false,mp:30,mppc:0.5,lv:0,cdmax:150,lvupmax:10,beishu:0.05});
      this.add({id:_loc2_,load:"Ranger_Slay_1",ico:"Ranger_Slay_1",type:true,name:"光能箭",text:"将真气集中在箭身，然后将这支箭射出去！",sell:100,study:false,mp:60,mppc:0.5,lv:10,cdmax:150,lvupmax:10,beishu:0.05});
      this.add({id:_loc2_,load:"Ranger_Slay_2",ico:"Ranger_Slay_2",type:true,name:"爆弹箭",text:"将一颗炸弹绑在箭上射出去，由于炸弹比较重，所以射程不会很远！",sell:300,study:false,mp:70,mppc:0.5,lv:20,cdmax:150,lvupmax:10,beishu:0.05});
      this.add({id:_loc2_,load:"Ranger_Slay_3",ico:"Ranger_Slay_3",type:true,name:"天女散花",text:"朝天上射出无数支箭，这些箭就会像天女散花一样落下击杀地面的敌人。",sell:500,study:false,mp:100,mppc:0.5,lv:30,cdmax:300,lvupmax:10,beishu:0.03});
      this.add({id:_loc2_,load:"Ranger_Slay_4",ico:"Ranger_Slay_4",type:true,name:"大天使炮",text:"将必身绝学使出，将数支光能箭合在一起发射， 就如同射出一门大炮一样！",sell:1000,study:false,mp:400,mppc:0.5,lv:40,cdmax:900,lvupmax:10,beishu:0.05});
      false;
   }
   function func()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.ALLSKILL.length)
      {
         for(var _loc3_ in this.ALLSKILL[_loc2_])
         {
            if(this.ALLSKILL[_loc2_][_loc3_].cd > 0)
            {
               this.ALLSKILL[_loc2_][_loc3_].cd--;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
