class as.icom
{
   var _alpha;
   var uptime;
   var _y;
   var ex;
   var wmc;
   var ey;
   var long;
   var _x;
   var sp;
   var run;
   var remove;
   var spx;
   var spy;
   var COMLIST = new Object();
   function icom()
   {
      this.add({ico:"Sanjiaolong_ico",load:"Sanjiaolong_mc",name:"三角龙",text:"三角龙介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Dajiaolong_ico",load:"Dajiaolong_mc",name:"大角龙",text:"大角龙介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Fuhou_ico",load:"Fuhou_mc",name:"蝠猴",text:"蝠猴介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Feiyueshou_ico",load:"Feiyueshou_mc",name:"飞跃兽",text:"飞跃兽介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Leitoushou_ico",load:"Leitoushou_mc",name:"雷头兽",text:"雷头兽介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Yikalan_ico",load:"Yikalan_mc",name:"伊卡兰",text:"伊卡兰介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Shanleishou_ico",load:"Shanleishou_mc",name:"闪雷兽",text:"闪雷兽介绍！！！",color:0,spx:3,spy:2,w:null,hit:6,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Lvgebulin_ico",load:"Lvgebulin_mc",name:"哥布林",text:"哥布林介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:7,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Langebulin_ico",load:"Langebulin_mc",name:"铁甲哥布林",text:"铁甲哥布林介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:7,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Zigebulin_ico",load:"Zigebulin_mc",name:"哥布林酋长",text:"哥布林酋长介绍！！！",color:0,spx:3,spy:2,w:null,hit:6,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Shanyangren_ico",load:"Shanyangren_mc",name:"山羊人",text:"山羊人介绍！！！",color:0,spx:3,spy:2,w:300,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:8,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Tieyangren_ico",load:"Tieyangren_mc",name:"铁羊人",text:"铁羊人介绍！！！",color:0,spx:3,spy:2,w:300,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:8,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Zhanyangren_ico",load:"Zhanyangren_mc",name:"战羊人",text:"战羊人介绍！！！",color:0,spx:3,spy:2,w:300,hit:6,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:8,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Huilangren_ico",load:"Huilangren_mc",name:"狼人",text:"狼人介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:9,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Lanlangren_ico",load:"Lanlangren_mc",name:"变异狼人",text:"变异狼人介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:9,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Bailangren_ico",load:"Bailangren_mc",name:"狼人战士",text:"狼人战士介绍！！！",color:0,spx:3,spy:2,w:null,hit:6,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:9,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Najiafu_ico",load:"Najiafu_mc",name:"海妖卫士",text:"海妖卫士介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Najiagong_ico",load:"Najiagong_mc",name:"海妖猎手",text:"海妖猎手介绍！！！",color:0,spx:3,spy:2,w:800,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Najiacha_ico",load:"Najiacha_mc",name:"海妖女王",text:"海妖女王介绍！！！",color:0,spx:3,spy:2,w:null,hit:6,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Yinbairenma_ico",load:"Yinbairenma_mc",name:"银白人马",text:"银白人马介绍！！！",color:0,spx:3,spy:2,w:600,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:11,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Hongyanrenma_ico",load:"Hongyanrenma_mc",name:"红岩人马",text:"红岩人马介绍！！！",color:0,spx:3,spy:2,w:600,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:11,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Heianrenma_ico",load:"Heianrenma_mc",name:"黑暗人马",text:"黑暗人马介绍！！！",color:0,spx:3,spy:2,w:600,hit:6,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:4,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Niutourenboss_ico",load:"Niutourenboss_mc",name:"牛巨怪",text:"牛巨怪介绍！！！",color:0,spx:4,spy:3,w:600,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:6,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Kongbuyurenboss_ico",load:"Kongbuyurenboss_mc",name:"火焰鱼人",text:"火焰鱼人介绍！！！",color:0,spx:4,spy:3,w:350,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Langrenboss_ico",load:"Langrenboss_mc",name:"狼人统领",text:"狼人统领介绍！！！",color:0,spx:4,spy:3,w:600,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Xueren_ico",load:"Xueren_mc",name:"雪人",text:"雪人介绍！！！",color:0,spx:4,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:12,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Xueguai_ico",load:"Xueguai_mc",name:"雪怪",text:"雪怪介绍！！！",color:0,spx:4,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:12,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Xuejushou_ico",load:"Xuejushou_mc",name:"雪巨兽",text:"雪巨兽介绍！！！",color:0,spx:4,spy:3,w:null,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Mofengjie_ico",load:"Mofengjie_mc",name:"魔封解",text:"魔封解介绍！！！",color:0,spx:0,spy:0,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Juyanmowang_ico",load:"Juyanmowang_mc",name:"巨岩魔王",text:"巨岩魔王介绍！！！",color:0,spx:0,spy:0,w:null,hit:99,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Bawangjiaolong_ico",load:"Bawangjiaolong_mc",name:"霸王角龙",text:"霸王角龙介绍！！！",color:0,spx:4,spy:3,w:300,hit:10,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Haiyaowuhou_ico",load:"Haiyaowuhou_mc",name:"海妖巫后",text:"海妖巫后介绍！！！",color:0,spx:4,spy:3,w:300,hit:12,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Huolangren_ico",load:"Huolangren_mc",name:"火狼",text:"火狼介绍！！！",color:0,spx:4,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Binglangren_ico",load:"Binglangren_mc",name:"冰狼",text:"冰狼介绍！！！",color:0,spx:4,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Jinganglang_ico",load:"Jinganglang_mc",name:"金刚狼",text:"金刚狼介绍！！！",color:0,spx:4,spy:3,w:600,hit:15,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Goblinboss_ico",load:"Goblinboss_mc",name:"哥布林法师",text:"哥布林法师介绍！！！",color:0,spx:4,spy:3,w:400,hit:15,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Snowboss_ico",load:"Snowboss_mc",name:"霸王雪魔",text:"霸王雪魔介绍！！！",color:0,spx:4,spy:3,w:500,hit:15,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Bawangjiaolong_ico",load:"Bawangjiaolongx_mc",name:"魔鬼霸王角龙",text:"魔鬼霸王角龙介绍！！！",color:0,spx:4,spy:3,w:300,hit:10,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Haiyaowuhou_ico",load:"Haiyaowuhoux_mc",name:"魔鬼海妖巫后",text:"魔鬼海妖巫后介绍！！！",color:0,spx:4,spy:3,w:300,hit:12,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Huolangren_ico",load:"Huolangrenx_mc",name:"火狼X",text:"火狼X介绍！！！",color:0,spx:4,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Binglangren_ico",load:"Binglangrenx_mc",name:"冰狼X",text:"冰狼X介绍！！！",color:0,spx:4,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Jinganglang_ico",load:"Jinganglangx_mc",name:"魔鬼金刚狼",text:"魔鬼金刚狼介绍！！！",color:0,spx:4,spy:3,w:600,hit:15,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Goblinboss_ico",load:"Goblinbossx_mc",name:"魔鬼哥布林法师",text:"魔鬼哥布林法师介绍！！！",color:0,spx:4,spy:3,w:400,hit:15,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Snowboss_ico",load:"Snowbossx_mc",name:"魔鬼霸王雪魔",text:"魔鬼霸王雪魔介绍！！！",color:0,spx:4,spy:3,w:500,hit:15,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:5,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Moxiebing_ico",load:"Moxiebing_mc",name:"魔蝎兵",text:"魔蝎兵介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:14,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Moxieweishi_ico",load:"Moxieweishi_mc",name:"魔蝎卫士",text:"魔蝎卫士介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:14,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Moxieduizhang_ico",load:"Moxieduizhang_mc",name:"魔蝎队长",text:"魔蝎队长介绍！！！",color:0,spx:3,spy:2,w:null,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:6,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Elingsushi_ico",load:"Elingsushi_mc",name:"恶灵术士",text:"恶灵术士介绍！！！",color:0,spx:3,spy:2,w:600,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:14,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Elingfashi_ico",load:"Elingfashi_mc",name:"恶灵法师",text:"恶灵法师介绍！！！",color:0,spx:3,spy:2,w:700,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:14,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Elingfawang_ico",load:"Elingfawang_mc",name:"恶灵法王",text:"恶灵法王介绍！！！",color:0,spx:3,spy:2,w:800,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:6,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Jiangshi_ico",load:"Jiangshi_mc",name:"僵尸",text:"僵尸介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Jiangshitufu_ico",load:"Jiangshitufu_mc",name:"僵尸屠夫",text:"僵尸屠夫介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Jiangshiduizhang_ico",load:"Jiangshiduizhang_mc",name:"僵尸队长",text:"僵尸队长介绍！！！",color:0,spx:3,spy:2,w:null,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Xiaoemo_ico",load:"Xiaoemo_mc",name:"小恶魔",text:"小恶魔介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Emo_ico",load:"Emo_mc",name:"恶魔",text:"恶魔介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Emoqishi_ico",load:"Emoqishi_mc",name:"恶魔骑士",text:"恶魔骑士介绍！！！",color:0,spx:3,spy:2,w:400,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"HeianqishA_ico",load:"HeianqishA_mc",name:"黑暗骑士A",text:"黑暗骑士A介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"HeianqishiB_ico",load:"HeianqishiB_mc",name:"黑暗骑士B",text:"黑暗骑士B介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Heianqishiboss_ico",load:"Heianqishiboss_mc",name:"黑暗骑士队长",text:"黑暗骑士队长介绍！！！",color:0,spx:3,spy:2,w:400,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Lang_ico",load:"Lang_mc",name:"钱狼",text:"钱狼介绍！！！",color:0,spx:3,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Tuzi_ico",load:"Tuzi_mc",name:"宝兔",text:"宝兔介绍！！！",color:0,spx:3,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Gm_ico",load:"Gm_mc",name:"欠扁的GM",text:"欠扁的GM介绍！！！",color:0,spx:3,spy:3,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Lanhuoyangren_ico",load:"Lanhuoyangren_mc",name:"蓝火羊人",text:"蓝火羊人介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Huanghuoyangren_ico",load:"Huanghuoyangren_mc",name:"黄火羊人",text:"黄火羊人介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Yangrenjiangjun_ico",load:"Yangrenjiangjun_mc",name:"羊人将军",text:"羊人将军介绍！！！",color:0,spx:3,spy:2,w:220,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Hanbingmeimo_ico",load:"Hanbingmeimo_mc",name:"寒冰魅魔",text:"寒冰魅魔介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Huoremeimo_ico",load:"Huoremeimo_mc",name:"火热魅魔",text:"火热魅魔介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Emomeimo_ico",load:"Emomeimo_mc",name:"恶魔魅魔",text:"恶魔魅魔介绍！！！",color:0,spx:3,spy:2,w:400,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Emomeimo_ico",load:"Emomeimo_mc",name:"魅魔",text:"魅魔介绍！！！",color:0,spx:3,spy:2,w:400,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Feicuilong_ico",load:"Feicuilong_mc",name:"翡翠龙",text:"翡翠龙介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Honglong_ico",load:"Honglong_mc",name:"红龙",text:"红龙介绍！！！",color:0,spx:3,spy:2,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Huangjinlanlong_ico",load:"Huangjinlanlong_mc",name:"黄金蓝龙",text:"黄金蓝龙介绍！！！",color:0,spx:3,spy:2,w:400,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Huangjinlanlong_ico",load:"Huangjinlanlong_mc",name:"火龙",text:"火龙介绍！！！",color:0,spx:3,spy:2,w:400,hit:8,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Eguiyanmohuan_ico",load:"Eguiyanmohuan_mc",name:"恶鬼炎魔唤",text:"恶鬼炎魔唤介绍！！！",color:0,spx:0,spy:0,w:null,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:4,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Eguiyanmo_a_ico",load:"Eguiyanmo_a_mc",name:"恶鬼炎魔",text:"恶鬼炎魔介绍！！！",color:0,spx:3,spy:2,w:500,hit:80,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
      this.add({ico:"Eguiyanmo_b_ico",load:"Eguiyanmo_b_mc",name:"真恶鬼炎魔",text:"真恶鬼炎魔介绍！！！",color:0,spx:3,spy:2,w:500,hit:80,value:{hp:100,mp:50,hpmax:100,mpmax:50,atk:50,def:1,thump:1,miss:1},lvup:{hp:100,mp:5,hpmax:100,mpmax:5,atk:10,def:0.2,thump:0.5,miss:0.1}});
   }
   function add($config)
   {
      this.COMLIST[$config.name] = {ico:$config.ico,load:$config.load,name:$config.name,text:$config.text,color:$config.color,spx:$config.spx,spy:$config.spy,w:$config.w,hit:$config.hit,value:$config.value,lvup:$config.lvup};
   }
   function §get§($name)
   {
      return this.COMLIST[$name];
   }
   function copy($name, $lv)
   {
      var _loc2_ = as.item.copyObject(this.COMLIST[$name]);
      var _loc3_ = 0;
      while(_loc3_ < $lv)
      {
         for(var _loc4_ in _loc2_.lvup)
         {
            _loc2_.value[_loc4_] += _loc2_.lvup[_loc4_];
         }
         false;
         _loc3_ = _loc3_ + 1;
      }
      false;
      return _loc2_;
   }
   function setColors($sxz, $bhd)
   {
      var _loc19_ = Math.min(180,Math.max(-180,$sxz)) / 180 * 3.141592653589793;
      var _loc3_ = Math.cos(_loc19_);
      var _loc2_ = Math.sin(_loc19_);
      var _loc5_ = 0.213;
      var _loc4_ = 0.715;
      var _loc6_ = 0.072;
      var _loc14_ = _loc5_ + _loc3_ * (1 - _loc5_) + _loc2_ * (- _loc5_);
      var _loc18_ = _loc4_ + _loc3_ * (- _loc4_) + _loc2_ * (- _loc4_);
      var _loc12_ = _loc6_ + _loc3_ * (- _loc6_) + _loc2_ * (1 - _loc6_);
      var _loc13_ = _loc5_ + _loc3_ * (- _loc5_) + _loc2_ * 0.143;
      var _loc17_ = _loc4_ + _loc3_ * (1 - _loc4_) + _loc2_ * 0.14;
      var _loc8_ = _loc6_ + _loc3_ * (- _loc6_) + _loc2_ * -0.283;
      var _loc9_ = _loc5_ + _loc3_ * (- _loc5_) + _loc2_ * (- (1 - _loc5_));
      var _loc16_ = _loc4_ + _loc3_ * (- _loc4_) + _loc2_ * _loc4_;
      var _loc7_ = _loc6_ + _loc3_ * (1 - _loc6_) + _loc2_ * _loc6_;
      var _loc20_ = [_loc14_,_loc18_,_loc12_,0,0,_loc13_,_loc17_,_loc8_,0,0,_loc9_,_loc16_,_loc7_,0,0,0,0,0,1,0];
      var _loc1_ = int((100 + $bhd) / 10) / 10;
      var _loc10_ = 0.3086;
      var _loc15_ = 0.6094;
      var _loc11_ = 0.082;
      _loc14_ = (1 - _loc1_) * _loc10_ + _loc1_;
      _loc18_ = (1 - _loc1_) * _loc15_;
      _loc12_ = (1 - _loc1_) * _loc11_;
      _loc13_ = (1 - _loc1_) * _loc10_;
      _loc17_ = (1 - _loc1_) * _loc15_ + _loc1_;
      _loc8_ = (1 - _loc1_) * _loc11_;
      _loc9_ = (1 - _loc1_) * _loc10_;
      _loc16_ = (1 - _loc1_) * _loc15_;
      _loc7_ = (1 - _loc1_) * _loc11_ + _loc1_;
      var _loc21_ = [_loc14_,_loc18_,_loc12_,0,0,_loc13_,_loc17_,_loc8_,0,0,_loc9_,_loc16_,_loc7_,0,0,0,0,0,1,0];
      return [new flash.filters.ColorMatrixFilter(_loc20_),new flash.filters.ColorMatrixFilter(_loc21_)];
   }
   function matrix($id)
   {
      var _loc1_ = new Array();
      _loc1_[_loc1_.length] = {sxz:0,bhd:0};
      _loc1_[_loc1_.length] = {sxz:20,bhd:0};
      _loc1_[_loc1_.length] = {sxz:40,bhd:0};
      _loc1_[_loc1_.length] = {sxz:60,bhd:0};
      _loc1_[_loc1_.length] = {sxz:80,bhd:0};
      _loc1_[_loc1_.length] = {sxz:100,bhd:0};
      _loc1_[_loc1_.length] = {sxz:120,bhd:0};
      _loc1_[_loc1_.length] = {sxz:140,bhd:0};
      _loc1_[_loc1_.length] = {sxz:160,bhd:0};
      _loc1_[_loc1_.length] = {sxz:180,bhd:0};
      _loc1_[_loc1_.length] = {sxz:-20,bhd:0};
      _loc1_[_loc1_.length] = {sxz:-40,bhd:0};
      _loc1_[_loc1_.length] = {sxz:-60,bhd:0};
      _loc1_[_loc1_.length] = {sxz:-80,bhd:0};
      _loc1_[_loc1_.length] = {sxz:-100,bhd:0};
      _loc1_[_loc1_.length] = {sxz:-120,bhd:0};
      _loc1_[_loc1_.length] = {sxz:-140,bhd:0};
      _loc1_[_loc1_.length] = {sxz:-160,bhd:0};
      return _loc1_[$id];
   }
   function light($target, $player, $func)
   {
      $target.sp = 20;
      $target.uptime = 30 + random(31);
      $target.wmc = $player;
      $target.run = $func;
      $target.spx = 0;
      $target.spy = 0;
      $target.ex = $target.wmc._x;
      $target.ey = $target.wmc._y - $target.wmc._height / 2;
      $target.long = 0;
      $target._alpha = 0;
      $target.remove = false;
      $target.func = function()
      {
         if(this._alpha < 100)
         {
            this._alpha += 5;
         }
         if(this.uptime > 0)
         {
            this._y = this._y - 1;
            this.uptime = this.uptime - 1;
         }
         else
         {
            this.ex = this.wmc._x;
            this.ey = this.wmc._y - this.wmc._height / 2;
            this.long = Math.sqrt(Math.pow(this._x - this.ex,2) + Math.pow(this._y - this.ey,2));
            if(this.long <= this.sp)
            {
               this.run();
               this.remove = true;
            }
            else
            {
               this.spx = (this._x - this.ex) / (this.long / this.sp);
               this.spy = (this._y - this.ey) / (this.long / this.sp);
               this._x -= this.spx;
               this._y -= this.spy;
            }
         }
      };
      return $target;
   }
   function anglespeed($rotation, $angle)
   {
      var _loc4_ = !isNaN($angle) ? $angle : 0;
      var _loc1_ = $rotation + _loc4_;
      var _loc3_ = Math.cos(_loc1_ * 3.141592653589793 / 180);
      var _loc2_ = Math.sin(_loc1_ * 3.141592653589793 / 180);
      return [_loc3_,_loc2_];
   }
}
