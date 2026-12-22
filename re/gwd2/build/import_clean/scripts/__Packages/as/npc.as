class as.npc
{
   var data;
   var _mc_;
   var namemc;
   var _npc_;
   var ALLNPC = new Object();
   function npc()
   {
      this.add({name:"老国王",type:"MISSION",sound:"OverMp3_0",ico:"老国王大",xx:-550,yy:-400,scale:true,image:"老国王小",x:-48,y:-142,reverse:false,mno:-1,mission:[this.mission("勇者报道"),this.mission("装备一定要鉴定"),this.mission("准备石料"),this.mission("红宝石"),this.mission("打败大酋长"),this.mission("堕落的保护神"),this.mission("游侠西斯"),this.mission("魔王封印之谜"),this.mission("死寂沙漠"),this.mission("人马都疯了"),this.mission("擒贼先擒王"),this.mission("啊呜！！！！！"),this.mission("狼人的皮能算动物皮吗？"),this.mission("另外一块封印石"),this.mission("封之石"),this.mission("雪人传说"),this.mission("魔封解"),this.mission("巨岩魔王"),this.mission("魔界苏醒")],talk:this.talk("老国王_0")});
      this.add({name:"飞艇管理员",type:"WINDOW",sound:"OverMp3_0",ico:"飞艇管理员大",xx:-500,yy:-350,scale:false,image:"飞艇管理员小",x:-55,y:-125,reverse:false,load:"Send_mc",talk:this.talk("飞艇管理员_0")});
      this.add({name:"小厨师",type:"WINDOW",sound:"OverMp3_0",ico:"小厨师大",xx:-440,yy:-380,scale:false,image:"小厨师小",x:-55,y:-140,reverse:false,load:"Store_mc",talk:this.talk("杂货商_0")});
      this.add({name:"锻造师",type:"WINDOW",sound:"OverMp3_0",ico:"锻造师大",xx:-450,yy:-340,scale:false,image:"锻造师小",x:-50,y:-135,reverse:false,load:"App_mc",talk:this.talk("锻造师_0")});
      this.add({name:"小胖",type:"WINDOW",sound:"OverMp3_0",ico:"小胖大",xx:-400,yy:-300,scale:false,image:"小胖小",x:-50,y:-130,reverse:false,load:"Store_mc",talk:this.talk("神秘商人_0")});
      this.add({name:"练级狂",type:"WINDOW",sound:"OverMp3_0",ico:"练级狂大",xx:-540,yy:-360,scale:false,image:"练级狂小",x:-67,y:-144,reverse:false,load:"Test_mc",talk:this.talk("练级狂_0")});
      this.add({name:"财神爷",type:"WINDOW",sound:"OverMp3_0",ico:"练级狂大",xx:-540,yy:-360,scale:false,image:"练级狂小",x:-67,y:-144,reverse:false,load:"Test_mc",talk:this.talk("财神爷_0")});
      this.add({name:"打宝狂",type:"WINDOW",sound:"OverMp3_0",ico:"打宝狂大",xx:-540,yy:-360,scale:false,image:"打宝狂小",x:-50,y:-144,reverse:false,load:"Dabao_mc",talk:this.talk("打宝狂_0")});
      this.add({name:"商人",type:"WINDOW",sound:"OverMp3_0",ico:"商人大",xx:-410,yy:-350,scale:false,image:"商人小",x:-82,y:-190,reverse:false,load:"Store_mc",talk:this.talk("变身商人_0")});
      this.add({name:"我的仓库",type:"WINDOW",sound:"",clip:"Depotbox_mc",ico:"",xx:0,yy:0,scale:false,image:"",x:0,y:0,reverse:false,load:"Depot_mc",talk:null});
      this.add({name:"传送门",type:"WINDOW",sound:"",clip:"Sendgate_mc",ico:"",xx:0,yy:0,scale:false,image:"",x:0,y:0,reverse:false,load:"Send_mc",talk:null});
      this.add({name:"娜娜",type:"MISSION",sound:"OverMp3_0",ico:"娜娜大",xx:-420,yy:-300,scale:false,image:"娜娜小",x:-50,y:-125,reverse:false,mission:[this.mission("欢迎来到哒哒大陆！"),this.mission("伙伴"),this.mission("鲜花插在牛粪上"),this.mission("更大点的"),this.mission("角龙大混战"),this.mission("送个便便"),this.mission("好大一头牛"),this.mission("新人晋级"),this.mission("装备鉴定")],talk:this.talk("娜娜_0")});
      this.add({name:"卡鲁",type:"MISSION",sound:"OverMp3_0",ico:"男精灵大",xx:-420,yy:-300,scale:false,image:"男精灵小",x:-50,y:-125,reverse:false,mno:-1,mission:[this.mission("猎杀蝠猴"),this.mission("猎杀飞跃兽"),this.mission("顺手帮下忙，然后回去吧")],talk:this.talk("卡鲁_0")});
      this.add({name:"游侠西斯",type:"MISSION",sound:"OverMp3_0",ico:"猎人大",xx:-420,yy:-300,scale:false,image:"猎人小",x:-55,y:-145,reverse:false,mno:-1,mission:[this.mission("我一直在观察"),this.mission("战斗羊人"),this.mission("来自魔界的烈焰鱼人"),this.mission("奇迹就在这里")],talk:this.talk("游侠西斯_0")});
      this.add({name:"夏露露",type:"MISSION",sound:"OverMp3_0",ico:"小法师大",xx:-440,yy:-350,scale:false,image:"小法师小",x:35,y:-125,reverse:true,mission:[this.mission("真的有雪人"),this.mission("再给我10个黄铜"),this.mission("古老的海妖？"),this.mission("魔法布"),this.mission("上古封印之术")],talk:this.talk("夏露露_0")});
      this.add({name:"死神魔界导师",type:"WINDOW",sound:"OverMp3_0",clip:"Mojiedaoshi_mc",ico:"魔界导师",xx:-550,yy:-390,scale:false,image:"",x:0,y:0,reverse:false,load:"MojieSend_talk",send:3,talk:this.talk("死神魔界导师_0")});
      this.add({name:"魔界导师",type:"MISSION",sound:"OverMp3_0",clip:"Mojiedaoshi_mc",ico:"魔界导师",xx:-550,yy:-390,scale:false,image:"",x:0,y:0,reverse:false,mission:[this.mission("欢迎来到魔界"),this.mission("登上巫毒之岛"),this.mission("魔蝎一家"),this.mission("驾！驾！驾！"),this.mission("你愿意领养它吗？"),this.mission("出去兜兜风"),this.mission("要打就打老大"),this.mission("登上骷髅之岛"),this.mission("戴金冠的法师"),this.mission("恶灵法王"),this.mission("去地狱之城报道")],talk:this.talk("魔界导师_0")});
      this.add({name:"仓库管理员",type:"WINDOW",sound:"OverMp3_0",clip:"Mojiedepot_mc",ico:"",xx:0,yy:0,scale:false,image:"",x:0,y:0,reverse:false,load:"Depot_mc",talk:null});
      this.add({name:"杂货商",type:"WINDOW",sound:"OverMp3_0",clip:"Mojieshop_mc",ico:"杂货商",xx:-455,yy:-600,scale:false,image:"",x:0,y:0,reverse:false,load:"Store_mc",talk:this.talk("杂货商_0")});
      this.add({name:"魔船管理员",type:"WINDOW",sound:"OverMp3_0",clip:"Mojiesend_mc",ico:"魔船管理员",xx:-489,yy:-373,scale:false,image:"",x:0,y:0,reverse:false,load:"Send_mc",send:3,talk:this.talk("魔船管理员_0")});
      this.add({name:"驯兽师",type:"WINDOW",sound:"OverMp3_0",clip:"Mojiemonster_mc",ico:"驯兽师",xx:-410,yy:-390,scale:false,image:"",x:0,y:0,reverse:false,load:"Horseshop",talk:this.talk("驯兽师_0")});
      this.add({name:"中级驯兽师",type:"WINDOW",sound:"OverMp3_0",clip:"Mojiemonster_mc",ico:"驯兽师",xx:-410,yy:-390,scale:false,image:"",x:0,y:0,reverse:false,load:"Horseshop",talk:this.talk("驯兽师_0")});
      this.add({name:"勇者队长",type:"MISSION",sound:"OverMp3_0",clip:"Mojiemaster_mc",ico:"勇者队长",xx:-561,yy:-350,scale:false,image:"",x:0,y:0,reverse:false,mission:[this.mission("魔界锻造"),this.mission("僵尸热潮"),this.mission("僵尸屠夫"),this.mission("僵尸队长"),this.mission("寻找宠之魂"),this.mission("龙骨之地"),this.mission("紫晶龙的后代"),this.mission("组成头部"),this.mission("魔界贵族"),this.mission("黑暗骑士B"),this.mission("紫晶龙武器"),this.mission("财神爷"),this.mission("羊人升级版"),this.mission("砍掉黄色的屁股"),this.mission("它掉头盔"),this.mission("我有个邪恶的想法"),this.mission("冰火两重天"),this.mission("魅魔的贴身物"),this.mission("装备的乐园"),this.mission("继续打装备"),this.mission("土蛟龙之头"),this.mission("终极决战")],talk:this.talk("勇者队长_0")});
      this.add({name:"魔界锻造师",type:"WINDOW",sound:"OverMp3_0",clip:"Mojieduanzhao_mc",ico:"魔界锻造师",xx:-492,yy:-420,scale:false,image:"",x:0,y:0,reverse:false,load:"App_mc",talk:this.talk("魔界锻造师_0")});
      this.add({name:"宠物转生师",type:"WINDOW",sound:"OverMp3_0",clip:"Mojiezhuansheng_mc",ico:"宠物转生师",xx:-495,yy:-360,scale:false,image:"",x:0,y:0,reverse:false,load:"Petchange_mc",talk:this.talk("宠物转生师_0")});
      this.add({name:"武器发光师",type:"WINDOW",sound:"OverMp3_0",clip:"Mojiedepot_mc",ico:"",xx:0,yy:0,scale:false,image:"",x:0,y:0,reverse:false,load:"Weapon_mc",talk:null});
      this.add({name:"翅膀发光师",type:"WINDOW",sound:"OverMp3_0",ico:"打宝狂大",xx:-540,yy:-360,scale:false,image:"打宝狂小",x:-50,y:-144,reverse:false,load:"Chibang_mc",talk:null});
      this.add({name:"充值大反馈",type:"WINDOW",sound:"OverMp3_0",ico:"元宝财神",xx:-460,yy:-360,scale:true,image:"元宝财神X",x:-55,y:-145,reverse:false,load:"Ddbback_mc",talk:null});
      this.add({name:"节日送礼包",type:"WINDOW",sound:"OverMp3_0",ico:"如意财神",xx:-480,yy:-360,scale:true,image:"如意财神X",x:-55,y:-138,reverse:false,load:"Dateback_mc",talk:null});
   }
   function §get§($name)
   {
      return this.ALLNPC[$name];
   }
   function add($config)
   {
      if($config.type == "TALK")
      {
         this.ALLNPC[$config.name] = {type:$config.type,sound:$config.sound,clip:$config.clip,ico:$config.ico,xx:$config.xx,yy:$config.yy,scale:$config.scale,image:$config.image,x:$config.x,y:$config.y,reverse:$config.reverse,name:$config.name,tno:0,talk:$config.talk};
      }
      else if($config.type == "WINDOW")
      {
         this.ALLNPC[$config.name] = {type:$config.type,sound:$config.sound,clip:$config.clip,ico:$config.ico,xx:$config.xx,yy:$config.yy,scale:$config.scale,image:$config.image,x:$config.x,y:$config.y,reverse:$config.reverse,load:$config.load,send:$config.send,name:$config.name,tno:0,talk:$config.talk};
      }
      else
      {
         this.ALLNPC[$config.name] = {type:$config.type,sound:$config.sound,clip:$config.clip,ico:$config.ico,xx:$config.xx,yy:$config.yy,scale:$config.scale,image:$config.image,x:$config.x,y:$config.y,reverse:$config.reverse,mission:$config.mission,name:$config.name,mno:(!isNaN($config.mno) ? $config.mno : 0),tno:0,talk:$config.talk};
      }
   }
   function create($target, $depth, $id)
   {
      var _loc3_ = this.ALLNPC[$id];
      var _loc2_ = $target.createEmptyMovieClip("npc_" + $depth,$depth);
      _loc2_.id = $id;
      _loc2_.createEmptyMovieClip("_mc_",1);
      _loc2_.createTextField("nameT",2,0,0,0,0);
      _loc2_.nameT.autoSize = "left";
      _loc2_.nameT.textColor = 65280;
      _loc2_.nameT.html = true;
      _loc2_.nameT.htmlText = "<font size=\"15\">" + _loc3_.name + "</font>";
      _loc2_.nameT.filters = [new flash.filters.GlowFilter(0,100,5,5,5,1,false,false)];
      _loc2_.namebmd = new flash.display.BitmapData(_loc2_.nameT._width,_loc2_.nameT._height,true,0);
      _loc2_.namebmd.draw(_loc2_.nameT);
      _loc2_.nameT.removeTextField();
      _loc2_.createEmptyMovieClip("namemc",2).attachBitmap(_loc2_.namebmd,0);
      _loc2_.namemc._x = (- _loc2_.namebmd.width) / 2;
      _loc2_.attach = function($bitmap)
      {
         if(this.data.clip != undefined)
         {
            this._mc_.attachMovie(this.data.clip,"_npc_",1);
            this.namemc._y = - this._mc_._height - 10;
         }
         else
         {
            this.namemc._y = - $bitmap.height - 15;
            this._mc_.attachBitmap($bitmap,0);
            this._mc_._xscale = !this.data.reverse ? 100 : -100;
            this._mc_._x += !this.data.reverse ? 0 : this._npc_._width;
         }
      };
      _loc2_._mc_._x = _loc3_.x;
      _loc2_._mc_._y = _loc3_.y;
      _loc2_.data = _loc3_;
      return _loc2_;
   }
   function talk($id)
   {
      var _loc2_ = new Object();
      var _loc1_ = new String();
      _loc1_ = "老国王_0";
      _loc2_[_loc1_] = [["欢迎你，我的小勇士，命运之神将你带来到我这里，我会赋予你使命的任务，并将你锻炼成哒哒大陆最强大的勇士，并且最后你将继承我的意志，成为哒哒大陆的国王统治这里的一切！"]];
      _loc1_ = "娜娜_0";
      _loc2_[_loc1_] = [["我是你的新手导师哦! 我会给一些比较简单的任务给你，除了打怪升级的时候，可以在我这里领取一些任务，这样可以获得额外的金钱呢！"]];
      _loc1_ = "杂货商_0";
      _loc2_[_loc1_] = [["我这里什么都有，想买点什么？出去狩猎红瓶蓝瓶可不能少，而且想要快速回来的话就要在我这里买回城卷，不然可够你跑的哦，另外如果你要卖点什么狩猎中打到的物品，卖我就行了！"]];
      _loc1_ = "锻造师_0";
      _loc2_[_loc1_] = [["每个装备都是有灵魂的，每当你捡到一件装备的时候你并不知道这件装备的潜力到底怎么样，你要拿到我这里来进行鉴定，这样才能知道它的品质究竟如何，而且你还可以将鉴定完的装备在我这里进行升级，提高它的属性！"]];
      _loc1_ = "飞艇管理员_0";
      _loc2_[_loc1_] = [["HI，需要什么帮忙吗，旅途劳累吗，想要快速抵达终点吗，对，对，来我这里，超级飞艇期待您的光临，我们将收取少许的费用将你迅速的送到任何你想去的地方，不过，嗯，你必须证明你已经亲自去过那里，不然我们是不会送你去的，为了你的小命着想。"]];
      _loc1_ = "变身商人_0";
      _loc2_[_loc1_] = [["我是去过很远很远的魔法国度的商人，我可以把德鲁伊的大自然之力转换成魔法卷轴给普通人使用，只要你用了这个卷轴你就可以变成想要的样子，不过因为这只是卷轴，所以持续时间不会太长的。"]];
      _loc1_ = "神秘商人_0";
      _loc2_[_loc1_] = [["我这里出售新手装备哦，如果你觉得你的运气好，你可以在我这里买点装备去锻造师那里去鉴定，也许你就能拥有一套极品新手装哦。"]];
      _loc1_ = "游侠西斯_0";
      _loc2_[_loc1_] = [["我会给一些比较简单的任务给你，除了打怪升级的时候，可以在我这里领取一些任务，这样可以获得额外的金钱呢！"]];
      _loc1_ = "夏露露_0";
      _loc2_[_loc1_] = [["我会给一些比较简单的任务给你，除了打怪升级的时候，可以在我这里领取一些任务，这样可以获得额外的金钱呢！"]];
      _loc1_ = "卡鲁_0";
      _loc2_[_loc1_] = [["你找我有事吗？我在这里观察蝠猴防止它们过于繁殖，看见娜娜帮我向她问声好！"]];
      _loc1_ = "练级狂_0";
      _loc2_[_loc1_] = [["哟哟哟！你在寻找狩猎场吗？我身经百战，游览无数地方，抓到了无数的猎物养在我的狩猎场中，如果你有钱，我很愿意让你进去挑战一下自己，不过一旦进去后你就出不来啦，因为我怕那些猎物们会跑出来，所以防御措施做的很好，除非你有传送卷或者被打死，哈哈，我觉得在里面练级真的很不错！"]];
      _loc1_ = "财神爷_0";
      _loc2_[_loc1_] = [["是不是没钱了？我最了解你了，怎么样，去参加一次打钱活动吧，这个活动每天只能参加一次哦，每次我会放1万只招财兽给你打，它们掉落的钱都不一样的哦，看你一次能赚多少钱！"]];
      _loc1_ = "打宝狂_0";
      _loc2_[_loc1_] = [["哟哟哟！听我弟弟练级狂说这里有一大堆不甘寂寞的勇士啊，所以我就千里迢迢从魔界赶了回来，并且带来了一些地下城的入口，每个地下城都有一个强力的BOSS，战胜了会得到不一样的战利品哦！"]];
      _loc1_ = "死神魔界导师_0";
      _loc2_[_loc1_] = [["我在这里等你很久了，哒哒大陆的巨岩魔王的陨落同时也破坏了三大界力量的平衡，魔界的邪恶力量开始蠢蠢欲动，我想国王的勇士，你有责任也有义务要前去魔界斩妖除魔，如果你准备好了就带着 [ 魔界船票 ] 来找我吧，我会将你送到魔界入口，在那里你将有一段新的开始。如果你没有魔界船票你可以去找老国王索要！"]];
      _loc1_ = "魔界导师_0";
      _loc2_[_loc1_] = [["你终于来了，地狱欢迎你，虽然说觉得有点怪怪的，呵呵，不过因为你的到来我们这里将发生彻底的改变，你也知道在你战胜巨岩魔王的时候天地发生了变化，一个巨大的黑影显现，对，那就是魔界的远古之神，它苏醒后绝对会让大军一举入侵哒哒大陆，而你的重任就是阻止它！"]];
      _loc1_ = "杂货商_0";
      _loc2_[_loc1_] = [["我这里可是拥有所有的必需品哦，基本上你的日常需要都得到我这里来哦，血瓶，回城卷，锻造材料等等，可是应有尽有，如果你缺点什么，就来我这里吧！"]];
      _loc1_ = "魔船管理员_0";
      _loc2_[_loc1_] = [["我负责整个魔界的接送工作，如果你想快速的到达某个地点，而且你又没坐骑的话，那么选择我是不错的，虽然我会收取一些费用，但是肯定比跑来跑去舒服吧！"]];
      _loc1_ = "驯兽师_0";
      _loc2_[_loc1_] = [["喂，叱咤风云的小哥，听说你很牛掰啊？不过你再怎么牛掰还是缺少了一样东西，知道吗缺少什么吗？那就是可以陪你一起叱咤战场的坐骑，再牛掰的英雄出去老是靠2个脚怎么行，无坐骑无英雄，所以遇到我算你走运，我会教你如何驯服野兽成为你的坐骑！"]];
      _loc1_ = "勇者队长_0";
      _loc2_[_loc1_] = [["什么？你是那个娘娘腔的魔导师介绍来的？哼，我一直认为她那样的女人在这个世界里简直就是不成体统的事，没想到她也有点能力，魔界的生物既然进步了她身，我在想，如果她能成为我老婆的话，嗯嗯~"]];
      _loc1_ = "宠物转生师_0";
      _loc2_[_loc1_] = [["每个宠物都有自身的潜力，可以通过转生仪式突破自身极限从而可以学习另外一种技能，也就是说转生后的宠物可以同时拥有2种特殊技能，但是换来的代价就是你和宠物的等级将变成1级，所以，你可要想清楚再来找我！"]];
      _loc1_ = "魔界锻造师_0";
      _loc2_[_loc1_] = [["呸，听说大陆的亚丁城也有个锻造师，他算个啥，我的锻造功力才是举世无双的，在我这里升级的装备绝对要币在他那里的要强，但是，我的收费也会贵一点哦，毕竟在魔界生存是件不容易的事嘛!"]];
      false;
      return $id != "all" ? _loc2_[$id] : _loc2_;
   }
   function mission($id)
   {
      var _loc2_ = new Object();
      var _loc1_ = new String();
      _loc1_ = "欢迎来到哒哒大陆！";
      _loc2_[_loc1_] = {id:_loc1_,target:"娜娜",giver:"娜娜",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(10),completed:false};
      _loc1_ = "伙伴";
      _loc2_[_loc1_] = {id:_loc1_,target:"娜娜",giver:"娜娜",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(30),completed:false};
      _loc1_ = "鲜花插在牛粪上";
      _loc2_[_loc1_] = {id:_loc1_,target:"娜娜",giver:"娜娜",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(50),completed:false};
      _loc1_ = "更大点的";
      _loc2_[_loc1_] = {id:_loc1_,target:"娜娜",giver:"娜娜",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(100),completed:false};
      _loc1_ = "角龙大混战";
      _loc2_[_loc1_] = {id:_loc1_,target:"娜娜",giver:"娜娜",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(100),completed:false};
      _loc1_ = "送个便便";
      _loc2_[_loc1_] = {id:_loc1_,target:"卡鲁",giver:"卡鲁",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "猎杀蝠猴";
      _loc2_[_loc1_] = {id:_loc1_,target:"卡鲁",giver:"卡鲁",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(100),completed:false};
      _loc1_ = "猎杀飞跃兽";
      _loc2_[_loc1_] = {id:_loc1_,target:"卡鲁",giver:"卡鲁",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(100),completed:false};
      _loc1_ = "顺手帮下忙，然后回去吧";
      _loc2_[_loc1_] = {id:_loc1_,target:"娜娜",giver:"娜娜",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(100),completed:false};
      _loc1_ = "好大一头牛";
      _loc2_[_loc1_] = {id:_loc1_,target:"娜娜",giver:"娜娜",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(100),completed:false};
      _loc1_ = "新人晋级";
      _loc2_[_loc1_] = {id:_loc1_,target:"娜娜",giver:"娜娜",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "装备鉴定";
      _loc2_[_loc1_] = {id:_loc1_,target:"锻造师",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "勇者报道";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "装备一定要鉴定";
      _loc2_[_loc1_] = {id:_loc1_,target:"锻造师",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "准备石料";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(200),completed:false};
      _loc1_ = "红宝石";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "打败大酋长";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(200),completed:false};
      _loc1_ = "堕落的保护神";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(200),completed:false};
      _loc1_ = "游侠西斯";
      _loc2_[_loc1_] = {id:_loc1_,target:"游侠西斯",giver:"游侠西斯",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "我一直在观察";
      _loc2_[_loc1_] = {id:_loc1_,target:"游侠西斯",giver:"游侠西斯",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(200),completed:false};
      _loc1_ = "战斗羊人";
      _loc2_[_loc1_] = {id:_loc1_,target:"游侠西斯",giver:"游侠西斯",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(200),completed:false};
      _loc1_ = "来自魔界的烈焰鱼人";
      _loc2_[_loc1_] = {id:_loc1_,target:"游侠西斯",giver:"游侠西斯",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "奇迹就在这里";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "魔王封印之谜";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "死寂沙漠";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "人马都疯了";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "擒贼先擒王";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "啊呜！！！！！";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "狼人的皮能算动物皮吗？";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "另外一块封印石";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "封之石";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "雪人传说";
      _loc2_[_loc1_] = {id:_loc1_,target:"夏露露",giver:"夏露露",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "真的有雪人";
      _loc2_[_loc1_] = {id:_loc1_,target:"夏露露",giver:"夏露露",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "再给我10个黄铜";
      _loc2_[_loc1_] = {id:_loc1_,target:"夏露露",giver:"夏露露",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "古老的海妖？";
      _loc2_[_loc1_] = {id:_loc1_,target:"夏露露",giver:"夏露露",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "魔法布";
      _loc2_[_loc1_] = {id:_loc1_,target:"夏露露",giver:"夏露露",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(300),completed:false};
      _loc1_ = "上古封印之术";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "魔封解";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "巨岩魔王";
      _loc2_[_loc1_] = {id:_loc1_,target:"老国王",giver:"老国王",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(1000),completed:false};
      _loc1_ = "魔界苏醒";
      _loc2_[_loc1_] = {id:_loc1_,target:"死神魔界导师",giver:"死神魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "欢迎来到魔界";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "登上巫毒之岛";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(400),completed:false};
      _loc1_ = "魔蝎一家";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(400),completed:false};
      _loc1_ = "驾！驾！驾！";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(400),completed:false};
      _loc1_ = "你愿意领养它吗？";
      _loc2_[_loc1_] = {id:_loc1_,target:"驯兽师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "出去兜兜风";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(400),completed:false};
      _loc1_ = "要打就打老大";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(400),completed:false};
      _loc1_ = "登上骷髅之岛";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(400),completed:false};
      _loc1_ = "戴金冠的法师";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(400),completed:false};
      _loc1_ = "恶灵法王";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界导师",giver:"魔界导师",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(400),completed:false};
      _loc1_ = "去地狱之城报道";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "魔界锻造";
      _loc2_[_loc1_] = {id:_loc1_,target:"魔界锻造师",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "僵尸热潮";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "僵尸屠夫";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "僵尸队长";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "寻找宠之魂";
      _loc2_[_loc1_] = {id:_loc1_,target:"宠物转生师",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(0),completed:false};
      _loc1_ = "龙骨之地";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "紫晶龙的后代";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "组成头部";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "魔界贵族";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "黑暗骑士B";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "紫晶龙武器";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(500),completed:false};
      _loc1_ = "财神爷";
      _loc2_[_loc1_] = {id:_loc1_,target:"财神爷",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(10),completed:false};
      _loc1_ = "羊人升级版";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "砍掉黄色的屁股";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "它掉头盔";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "我有个邪恶的想法";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "冰火两重天";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "魅魔的贴身物";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "装备的乐园";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "继续打装备";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "土蛟龙之头";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(600),completed:false};
      _loc1_ = "终极决战";
      _loc2_[_loc1_] = {id:_loc1_,target:"勇者队长",giver:"勇者队长",loop:false,fin:false,exp:as.ino.create(0),gold:as.ino.create(1000),completed:false};
      false;
      return $id != "all" ? _loc2_[$id] : _loc2_;
   }
}
