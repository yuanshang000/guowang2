class as.item
{
   var onMouseMove;
   var pagemin;
   var _y;
   var up;
   var down;
   var pagemax;
   var _parent;
   var vars;
   var refresh;
   var cdmax;
   var mask;
   var DONEITEMLIST = new Object();
   var ITEMLIST = new Object();
   var TIDYBAG = false;
   var MYBAG = new Object();
   function item()
   {
      this.add({type:"item",ico:"",load:"",job:"所有",name:"证书",text:"这是你在《国王的勇士》里面做出卓越贡献的证明！",max:1,sell:0,lock:true,unlose:true});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"锻造铁",text:"升级武器的必须材料",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"助融剂",text:"升级武器的必须材料",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"红宝石",text:"升级低级武器的必须材料",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"蓝宝石",text:"升级低级武器的必须材料",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"黄宝石",text:"升级低级武器的必须材料",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"晶矿",text:"升级中级武器的必须材料",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"钻石",text:"升级高级武器的必须材料！",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"魔石",text:"升级高级武器的辅助材料！",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"恶鬼炎魔唤(恶)",text:"魔界最终BOSS召唤石！",max:1,sell:10000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"恶鬼炎魔唤(鬼)",text:"魔界最终BOSS召唤石！",max:1,sell:10000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"恶鬼炎魔唤(炎)",text:"魔界最终BOSS召唤石！",max:1,sell:10000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"恶鬼炎魔唤(魔)",text:"魔界最终BOSS召唤石！",max:1,sell:10000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"恶鬼炎魔唤(唤)",text:"魔界最终BOSS召唤石！",max:1,sell:10000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"金色染料",text:"让武器变色的辅助材料！",max:10,sell:10000,lock:false,cid:0});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"蓝色染料",text:"让武器变色的辅助材料！",max:10,sell:10000,lock:false,cid:5});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"绿色染料",text:"让武器变色的辅助材料！",max:10,sell:10000,lock:false,cid:6});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"红色染料",text:"让武器变色的辅助材料！",max:10,sell:10000,lock:false,cid:4});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"紫色染料",text:"让武器变色的辅助材料！",max:10,sell:10000,lock:false,cid:7});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"粉色染料",text:"让武器变色的辅助材料！",max:10,sell:10000,lock:false,cid:3});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"白色染料",text:"让武器变色的辅助材料！",max:10,sell:10000,lock:false,cid:1});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"橙色染料",text:"让武器变色的辅助材料！",max:10,sell:10000,lock:false,cid:2});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"石料",text:"不知道有什么用，卖给商人吧！",max:999,sell:1000000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"木料",text:"不知道有什么用，卖给商人吧！",max:999,sell:1000000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"麻绳",text:"不知道有什么用，卖给商人吧！",max:999,sell:1000000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"动物头骨",text:"不知道有什么用，卖给商人吧！",max:999,sell:1000000000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"布匹",text:"不知道有什么用，卖给商人吧！",max:999,sell:100,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"黄铜",text:"不知道有什么用，卖给商人吧！",max:999,sell:300,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"便便",text:"热乎乎的，好臭！",max:999,sell:1000000000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"齿轮",text:"不知道干什么用的！",max:999,sell:100,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"动物毛皮",text:"从动物身上割下来的毛皮，\n品质不错，可以卖个好价钱！",max:999,sell:1000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"飞艇票",text:"这是坐飞艇到更遥远的地方的通行证！",max:999,sell:10000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"魔界船票",text:"这张通行证泛着猩红色的光芒，\n放在手中仿佛就能立刻感受到那堕入地狱的痛苦！",max:999,sell:0,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"魔",text:"帕哆啦啦大陆最恐怖的魔王\n封印之洞解开魔王封印的\n三块封印石之一！",max:1,sell:10000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"封",text:"帕哆啦啦大陆最恐怖的魔王\n封印之洞解开魔王封印的\n三块封印石之一！",max:1,sell:10000,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"解",text:"帕哆啦啦大陆最恐怖的魔王\n封印之洞解开魔王封印的\n三块封印石之一！",max:1,sell:10000,lock:false});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"回城卷[新手村]",text:"直接传送人物加到新手村！",max:999,sell:100,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"回城卷[亚丁城]",text:"直接传送人物加到亚丁城！",max:999,sell:100,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"回城卷[魔界]",text:"直接传送人物加到魔界！",max:999,sell:100,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"回城卷[地狱城]",text:"直接传送人物加到魔界！",max:999,sell:200,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"回城卷[天界]",text:"直接传送人物加到天界！",max:999,sell:100,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"改名卷",text:"修改人物头顶上的呢称卷轴！",max:999,sell:1000,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"经验卷轴",load:"经验卷轴",job:"所有",name:"双倍经验",text:"可以提高100%获取经验值！持续时间1小时！",max:999,sell:1,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"双倍掉宝",text:"可以让掉宝机率提高100%！持续时间1小时！",max:999,sell:1,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"灵魂药剂",text:"增加500点悟性点！",max:999,sell:1,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"宠物经验之书",text:"立刻给宠物增加大量的经验！",max:999,sell:1,lock:false,lv:0,cd:1,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"幸运石",text:"有了这个东西，鉴定装备的时候可以\n大几率的获得好装备并有机会获得传说级的装备！",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"十字架",text:"拥有十字架可以让你在死亡的时候原地复活，\n每次复活消耗1个十字架！",max:999,sell:1,lock:false});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"钱袋",text:"出售这个钱袋可以获得1000000的金钱！",max:999,sell:10000000,lock:false});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"小型治疗药剂",text:"这个药剂可以让你在10秒内恢复30%的血量！",max:999,sell:100,lock:false,lv:0,cd:300,time:270,step:30,debuf:false,loop:false,value:{hp:{value:3,pc:true}}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"中型治疗药剂",text:"这个药剂可以让你在10秒内恢复60%的血量！",max:999,sell:300,lock:false,lv:19,cd:300,time:270,step:30,debuf:false,loop:false,value:{hp:{value:6,pc:true}}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"大型治疗药剂",text:"这个药剂可以让你在10秒内恢复90%的血量！",max:999,sell:500,lock:false,lv:39,cd:300,time:270,step:30,debuf:false,loop:false,value:{hp:{value:9,pc:true}}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"小型魔法药剂",text:"这个药剂可以让你在10秒内恢复30%的魔法值！",max:999,sell:100,lock:false,lv:0,cd:300,time:270,step:30,debuf:false,loop:false,value:{mp:{value:3,pc:true}}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"中型魔法药剂",text:"这个药剂可以让你在10秒内恢复60%的魔法值！",max:999,sell:300,lock:false,lv:19,cd:300,time:270,step:30,debuf:false,loop:false,value:{mp:{value:6,pc:true}}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"大型魔法药剂",text:"这个药剂可以让你在10秒内恢复90%的魔法值！",max:999,sell:500,lock:false,lv:39,cd:300,time:270,step:30,debuf:false,loop:false,value:{mp:{value:9,pc:true}}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"月饼",text:"这个可以让你在10秒内恢复90%的血量和魔法值！",max:999,sell:1,lock:false,lv:0,cd:300,time:270,step:30,debuf:false,loop:false,value:{mp:{value:9,pc:true},hp:{value:9,pc:true}}});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"青竹篓",text:"山中瓦寨人亲手用冲天竹打造的背篓，\n本来是作为存放草药用的，\n在我们这里适合存放各种兵器......",sell:400,lock:false,lv:19,part:"back",isddb:true});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"小可爱翅",text:"很受女孩欢迎的小翅膀，是用云丝制作的，\n穿戴在身上显得非常的可爱",sell:600,lock:false,lv:29,part:"back",isddb:true});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"金骨蝠翅",text:"这是在最深最大的洞穴里由上百人齐心协力\n一起捕捉到的最大的蝙蝠做制作成的",sell:1500,lock:false,lv:39,part:"back",isddb:true});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"蝴蝶仙翅",text:"没有人见过蝴蝶仙子，\n也没有人能告诉我们蝴蝶仙子是否真的存在，\n但是怎么解释这个翅膀呢",sell:2500,lock:false,lv:49,part:"back",isddb:true});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"黑色羽翼",text:"这是用黑色天鹅的羽绒制成的，\n黑色的光泽让人望而生畏，\n也许打怪的时候会很有帮助",sell:10000,lock:false,lv:59,part:"back",isddb:true});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"白色羽翼",text:"这是用白色天鹅的羽绒制成的，\n白色的光泽让人满心喜欢，\n也许打怪的时候会很有帮助",sell:10000,lock:false,lv:59,part:"back",isddb:true});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"超现代钢甲翅",text:"这是用钢，铁，铜等各种金属加上动物的毛绒一起打造的，\n谁也不知道这东西是哪来的，\n只知道只有这个东西认定的人才有资格穿上",sell:10000,lock:false,lv:69,part:"back",isddb:true});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"沙之葫",text:"我爱罗存放沙的葫芦。",sell:10000,lock:false,lv:69,part:"back",isddb:true});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"骷髅之灵",text:"上古战死沙场的战士们，\n他们死去的灵魂有时会选择一些勇士来帮助他们",sell:3000,lock:false,lv:19,part:"ling",color:3355443});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"冰晶之灵",text:"在年龄超过1000年的雪山洞窟里，\n随着时间的推移，\n有的一些冰晶会自我产生意识并且具有防御的能力",sell:3000,lock:false,lv:19,part:"ling",color:65535});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"蓝炎之灵",text:"烈焰之火在燃烧了很长时间后当温\n度达到最高点时会转变成蓝色的火焰，\n这些蓝色的火焰可以增强其主人的力量",sell:3000,lock:false,lv:19,part:"ling",color:255});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"浮云之灵",text:"这是天界掉下来的一片浮云，\n据说它可以让你的速度达到浮云的速度",sell:43000,lock:false,lv:19,part:"ling",color:16777215});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"明星玩家",text:"这是那些对《国王的勇士》作出了\n极大贡献的玩家才有资格拥有的称号，\n并且拥有这个称号的玩家掉宝几率将增大！",sell:10000,lock:false,lv:0,part:"title",size:5,color:16763904});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"盖楼大王",text:"这是在官方论坛参加盖楼大王得奖的见证！",sell:10000,lock:false,lv:0,part:"title",size:5,color:52479});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"小勇士称号",text:"哒哒王国的建立正是因为这些人的鼎力相助！",sell:10000,lock:false,lv:0,part:"title",size:5,color:16711935});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"大富翁称号",text:"这是财富和身份的象征！",sell:10,lock:false,lv:0,part:"title",size:5,color:16737792});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"铁杆粉丝称号",text:"哒哒王国最强大的勇士，愿意为哒哒王国奉献一切！",sell:10,lock:false,lv:0,part:"title",size:8,color:16776960});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"假面一护",text:"一护假面化，带着面具，\n酷！秒杀十刃的变身！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"虚化一护",text:"暴走后的一护变身为最强大的虚，\n拥有秒杀一切的能力！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"死神队长",text:"死神界的死神队长制服，\n所有队长都穿成这样！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"玩偶熊装",text:"穿起来就像一只可爱的小熊，\n来吧，挥动我们手中的熊掌吧",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"玩偶鸡装",text:"穿起来就像一只搞笑的大公鸡，\n不知道能不能报鸣呢！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"斑",text:"这是火影最大邪教晓的老大宇智波斑的衣服！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"卡卡西",text:"拷贝忍者旗木卡卡西！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"自来也",text:"火影三大传奇忍者之一，鸣人以及鸣人老爸的师傅，好色但写着一手好书！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"少年佐助",text:"宇智波一族唯一幸存者！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"大蛇佐助",text:"佐助在与鸣人分道扬镳后，在大蛇丸那里潜心锻炼其瞳术，后来就穿着这套衣服再次现身！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"少年鸣人",text:"体内封印着九尾狐，四代火影之子！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"我爱罗",text:"沙忍村人柱力，受尾兽影响无法入睡，浓重的黑眼圈是他的主要特征！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"寓言之子鸣人",text:"鸣人被自来也带去修炼，成为寓言之子，并且加强锻炼了自己的风性忍术！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"路飞",text:"路飞典型的草帽装加红色马甲！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"索罗",text:"草帽海贼团里的三刀流剑客！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"香吉士",text:"草帽海贼团的黑足厨师！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"乌索普",text:"草帽海贼团的吹牛大王狙击手！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"弗兰克",text:"草帽海贼团的修船工机械师！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"娜美",text:"草帽海贼团的航海家气象师！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"乔巴",text:"草帽海贼团的可爱医生！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"布鲁克",text:"草帽海贼团的音乐师！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"罗宾",text:"草帽海贼团的考古学家！",sell:10000,lock:false,lv:0,part:"fashion"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"新兵披风",text:"很一般的披风",sell:100,lock:false,lv:4,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"勇士披风",text:"适合勇士穿的披风",sell:300,lock:false,lv:19,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"红莲武士披风",text:"红莲武士披风，\n其实很多游侠也爱",sell:500,lock:false,lv:29,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"杰克牛仔披风",text:"西部风格的披风",sell:1000,lock:false,lv:39,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"大骑士披风",text:"这个披风让人一看就觉得非常尊贵",sell:2000,lock:false,lv:49,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"恶魔猎人翅膀",text:"拿在手上不由得有一种恐惧感",sell:4000,lock:false,lv:59,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"暗黑之翅",text:"魔界暗黑爵士们的翅膀",sell:5000,lock:false,lv:69,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"紫晶之翼",text:"这是用魔界蓝紫蛟龙的翅膀制成的！",sell:6000,lock:false,lv:79,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"土龙之翼",text:"这是用魔界土火蛟龙的翅膀制成的！",sell:7000,lock:false,lv:89,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"火龙之翼",text:"这是用魔界土火蛟龙的翅膀制成的！",sell:7000,lock:false,lv:89,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"寒铁之翼",text:"被魔界地狱炎魔所珍藏的魔界至宝！",sell:8000,lock:false,lv:109,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"寒霜之翼",text:"被魔界地狱炎魔所珍藏的魔界至宝！",sell:8000,lock:false,lv:109,part:"back"});
      this.add({type:"equip",ico:"寒铁之翼",load:"寒铁之翼",job:"所有",name:"火热之翼",text:"被魔界地狱炎魔所珍藏的魔界至宝！",sell:8000,lock:false,lv:109,part:"back"});
      this.add({type:"equip",ico:"寒铁之翼",load:"寒铁之翼",job:"所有",name:"坚甲之翼",text:"被魔界地狱炎魔所珍藏的魔界至宝！",sell:8000,lock:false,lv:109,part:"back"});
      this.add({type:"equip",ico:"寒铁之翼",load:"寒铁之翼",job:"所有",name:"神秘之翼",text:"被魔界地狱炎魔所珍藏的魔界至宝！",sell:8000,lock:false,lv:109,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"怒火之翼",text:"感受炎魔的愤怒吧！",sell:8000,lock:false,lv:109,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"恶灵之翼",text:"感受炎魔的愤怒吧！",sell:8000,lock:false,lv:109,part:"back"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"铁戒指",text:"普通的铁质戒指，带有一定的属性！",sell:100,lock:false,lv:9,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"铜戒指",text:"用黄铜打造的戒指，比铁戒指好看多了！",sell:300,lock:false,lv:19,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"钢戒指",text:"精钢所铸，只有勇士才有资格拥有！",sell:500,lock:false,lv:29,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"银戒指",text:"这是贵族才能佩戴的首饰！",sell:700,lock:false,lv:39,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"金戒指",text:"这是国王的首饰，怎么会落你手上？",sell:900,lock:false,lv:49,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"恶魔猎人之戒",text:"好可怕，一般人都不敢戴这个玩意！",sell:1100,lock:false,lv:59,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"紫晶之戒",text:"这是用魔界蓝紫蛟龙的骨头制成的！",sell:1300,lock:false,lv:69,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"土龙戒指",text:"这是用魔界土火蛟龙的骨头制成的！",sell:1500,lock:false,lv:79,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"火龙戒指",text:"这是用魔界土火蛟龙的骨头制成的！",sell:1500,lock:false,lv:79,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"生命戒指",text:"炎魔的收藏之一！",sell:2000,lock:false,lv:99,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"魔法戒指",text:"炎魔的收藏之一！",sell:2000,lock:false,lv:99,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"防御戒指",text:"炎魔的收藏之一！",sell:2000,lock:false,lv:99,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"炎魔戒指",text:"炎魔的收藏之一！",sell:2000,lock:false,lv:99,part:"ring"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"铁项链",text:"普通的铁质项链，带有一定的属性！",sell:100,lock:false,lv:9,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"铜项链",text:"用黄铜打造的项链，比铁项链指好看多了！",sell:300,lock:false,lv:19,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"钢项链",text:"精钢所铸，只有勇士才有资格拥有！",sell:500,lock:false,lv:29,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"银项链",text:"这是贵族才能佩戴的首饰！",sell:700,lock:false,lv:39,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"金项链",text:"这是国王的首饰，怎么会落你手上？",sell:900,lock:false,lv:49,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"恶魔猎人项链",text:"好可怕，一般人都不敢戴这个玩意！",sell:1100,lock:false,lv:59,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"紫晶项链",text:"这是用魔界蓝紫蛟龙的骨头制成的！",sell:1300,lock:false,lv:69,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"土龙项链",text:"这是用魔界土火蛟龙的骨头制成的！",sell:1500,lock:false,lv:79,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"火龙项链",text:"这是用魔界土火蛟龙的骨头制成的！",sell:1500,lock:false,lv:79,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"生命项链",text:"炎魔的收藏之一！",sell:2000,lock:false,lv:99,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"魔法项链",text:"炎魔的收藏之一！",sell:2000,lock:false,lv:99,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"防御项链",text:"炎魔的收藏之一！",sell:2000,lock:false,lv:99,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"炎魔项链",text:"炎魔的收藏之一！",sell:2000,lock:false,lv:99,part:"ribbon"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"魔法宝石",text:"可以搭配出个性职业！",sell:10000,lock:false,lv:99,part:"acca"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"神气宝石",text:"可以搭配出个性职业！",sell:10000,lock:false,lv:99,part:"acca"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"生命宝石",text:"可以搭配出个性职业！",sell:10000,lock:false,lv:99,part:"acca"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"恢复宝石",text:"可以搭配出个性职业！",sell:10000,lock:false,lv:99,part:"acca"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"防御宝石",text:"可以搭配出个性职业！",sell:10000,lock:false,lv:99,part:"acca"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"魅魔的护身符",text:"有点香味带着魅魔的体温，\n其实魅魔也蛮性感的！",sell:10000,lock:false,lv:80,part:"acca"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"娜娜的护身符",text:"护身符是属于那些具有勇敢者血统的人，\n只有这些英雄才有资格拥有！",sell:10000,lock:false,lv:0,part:"acca"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"天界掉落的护身符",text:"好像是炎魔偷偷在天界那里获得的，\n应该不属于这个世界！",sell:10000,lock:false,lv:109,part:"acca"});
      this.add({type:"equip",ico:"",load:"",job:"所有",name:"第一批勇士的护身符",text:"绝版神器，这只有那些2011.8.8~8.31\n在4399登录哒哒大陆的勇士们才会拥有的，\n拥有此物代表着无比之上的荣誉！",sell:10000,lock:false,lv:0,part:"acca"});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"三角龙变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:1000,lock:false,lv:10,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"大角龙变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:1000,lock:false,lv:13,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"蝠猴变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:2000,lock:false,lv:16,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"飞跃兽变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:2000,lock:false,lv:19,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"雷头兽变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:3000,lock:false,lv:22,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"伊卡兰变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:3000,lock:false,lv:25,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"闪雷兽变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:6000,lock:false,lv:28,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"哥布林变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:4000,lock:false,lv:31,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"铁甲哥布林变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:4000,lock:false,lv:34,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"哥布林酋长变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:8000,lock:false,lv:37,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"山羊人变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:5000,lock:false,lv:40,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"铁羊人变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:5000,lock:false,lv:43,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"战羊人变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:5000,lock:false,lv:47,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"狼人变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:6000,lock:false,lv:50,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"变异狼人变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:6000,lock:false,lv:53,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"狼人战士变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:6000,lock:false,lv:56,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"海妖卫士变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:7000,lock:false,lv:59,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"海妖猎手变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:7000,lock:false,lv:62,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"海妖女王变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:7000,lock:false,lv:65,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"银白人马变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:8000,lock:false,lv:68,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"红岩人马变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:8000,lock:false,lv:71,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"黑暗人马变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:16000,lock:false,lv:74,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"雪人变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:9000,lock:false,lv:77,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"雪怪变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:9000,lock:false,lv:80,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"tool",ico:"",load:"",job:"所有",name:"雪巨兽变身卡",text:"使用之后马上变身为指定怪\n操控他可以进行攻击，变身持续60秒！",max:999,sell:18000,lock:false,lv:83,cd:1800,time:0,step:0,debuf:false,loop:false,value:{}});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"新兵手套",text:"新兵套装之一",sell:100,lock:false,lv:0,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"勇士手套",text:"勇士套装之一",sell:300,lock:false,lv:9,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"红莲武士手套",text:"红莲武士套装之一",sell:500,lock:false,lv:19,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"杰克牛仔手套",text:"杰克牛仔套装之一",sell:1000,lock:false,lv:29,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"大骑士手套",text:"大骑士套装之一",sell:2000,lock:false,lv:39,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶魔猎人手套",text:"恶魔猎人套装之一",sell:4000,lock:false,lv:49,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"暗黑狮王手套",text:"暗黑狮王套装之一",sell:6000,lock:false,lv:59,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"紫龙手套",text:"紫龙套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:69,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"土龙手套",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:79,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"火龙手套",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:79,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒铁手套",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:99,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒霜手套",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:99,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶鬼手套",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:99,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶灵手套",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:99,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"新兵皮靴",text:"新兵套装之一",sell:100,lock:false,lv:0,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"勇士皮靴",text:"勇士套装之一",sell:300,lock:false,lv:11,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"红莲武士鞋",text:"红莲武士套装之一",sell:500,lock:false,lv:21,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"杰克牛仔鞋",text:"杰克牛仔套装之一",sell:1000,lock:false,lv:31,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"大骑士护脚",text:"大骑士套装之一",sell:2000,lock:false,lv:41,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶魔猎人鞋",text:"恶魔猎人套装之一",sell:4000,lock:false,lv:51,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"暗黑狮王鞋",text:"暗黑狮王套装之一",sell:6000,lock:false,lv:61,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"紫龙鞋子",text:"紫龙套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:71,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"土龙鞋子",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:81,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"火龙鞋子",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:81,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒铁鞋子",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:101,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒霜鞋子",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:101,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶鬼鞋子",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:101,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶灵鞋子",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:101,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"新兵发型",text:"新兵套装之一",sell:100,lock:false,lv:0,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"勇士发型",text:"勇士套装之一",sell:300,lock:false,lv:13,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"红莲武士头",text:"红莲武士套装之一",sell:500,lock:false,lv:23,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"杰克牛仔头",text:"杰克牛仔套装之一",sell:1000,lock:false,lv:33,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"大骑士头盔",text:"大骑士套装之一",sell:2000,lock:false,lv:43,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶魔猎人头盔",text:"恶魔猎人套装之一",sell:4000,lock:false,lv:53,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"暗黑狮王头盔",text:"暗黑狮王套装之一",sell:6000,lock:false,lv:63,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"紫龙头盔",text:"紫龙套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:73,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"土龙头盔",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:83,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"火龙头盔",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:83,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒铁头盔",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:103,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒霜头盔",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:103,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶鬼头盔",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:103,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶灵头盔",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:103,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"新兵肩甲",text:"新兵套装之一",sell:100,lock:false,lv:3,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"勇士护肩",text:"勇士套装之一",sell:300,lock:false,lv:17,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"红莲武士肩",text:"红莲武士套装之一",sell:500,lock:false,lv:27,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"杰克牛仔肩",text:"杰克牛仔套装之一",sell:1000,lock:false,lv:37,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"大骑士铠肩",text:"大骑士套装之一",sell:2000,lock:false,lv:47,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶魔猎人肩",text:"恶魔猎人套装之一",sell:4000,lock:false,lv:57,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"暗黑狮王肩",text:"暗黑狮王套装之一",sell:6000,lock:false,lv:67,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"紫龙肩膀",text:"紫龙套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:77,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"土龙肩膀",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:87,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"火龙肩膀",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:87,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒铁肩膀",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:107,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒霜肩膀",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:107,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶鬼肩膀",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:107,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶灵肩膀",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:107,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"新兵皮甲",text:"新兵套装之一",sell:100,lock:false,lv:0,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"勇士之衣",text:"勇士套装之一",sell:300,lock:false,lv:15,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"红莲武士衣",text:"红莲武士套装之一",sell:500,lock:false,lv:25,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"杰克牛仔衣",text:"杰克牛仔套装之一",sell:1000,lock:false,lv:35,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"大骑士盔甲",text:"大骑士套装之一",sell:2000,lock:false,lv:45,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶魔猎人盔甲",text:"恶魔猎人套装之一",sell:4000,lock:false,lv:55,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"暗黑狮王盔甲",text:"暗黑狮王套装之一",sell:6000,lock:false,lv:65,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"紫龙盔甲",text:"紫龙套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:75,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"土龙盔甲",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:85,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"火龙盔甲",text:"土火龙套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:85,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒铁盔甲",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:105,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒霜盔甲",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:105,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶鬼盔甲",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:105,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶灵盔甲",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:105,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"木剑",text:"木质的剑，是新兵练习用最好的武器！",sell:100,lock:false,lv:0,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"练习剑",text:"城里的铁匠打造的铁剑，\n不算精致，但是耍耍还行！",sell:300,lock:false,lv:5,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"黑铁剑",text:"采用黑铁打造的兵刃，\n快如轻风，是马王的最爱！",sell:500,lock:false,lv:10,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"青钢剑",text:"钢制宽剑，斩敌落马的最好武器!",sell:700,lock:false,lv:15,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"黄铜剑",text:"西域传来的武器，造型奇特，\n挥出的时候会形成一缕黄色的刀光！",sell:1000,lock:false,lv:20,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"武士刀",text:"这是使用上好的钛钢所锻造的刀，\n本身带着一股杀气！",sell:1500,lock:false,lv:25,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"镶金剑",text:"皇家贵族所佩有的武器，\n做工精致还带有镶金镂刻！",sell:2000,lock:false,lv:30,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"猎魔剑",text:"传送中已经消失的恶魔猎人一族使用的武器，\n每把武器都封印着一个恶魔！",sell:3000,lock:false,lv:35,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"大骑士剑",text:"这是国家骑士的最高荣誉，\n只有久经沙场的骑士才能成为大骑士！",sell:4000,lock:false,lv:40,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"火龙刀",text:"火龙之刃，浴火重生，\n凡人触摸，必死无疑！",sell:5000,lock:false,lv:45,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"传说猎魔剑",text:"传说中谁都可以拥有的神器，\n转生后才能使用！",sell:5000,lock:false,lv:0,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"魔王刀",text:"你怎么会拥有我的，快放开我，\n我要出去，我要吃掉你们所有人！",sell:6000,lock:false,lv:51,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"斩月",text:"一护代理死神的守护者，\n现在是斩月大叔的形态！",sell:6000,lock:false,lv:51,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"天锁斩月",text:"进化后的斩月，\n变年轻了，能力也翻倍了！",sell:6000,lock:false,lv:51,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"狮王刀",text:"魔界暗黑狮王的佩刀，\n黑色的刀身散发着王者的霸气",sell:10000,lock:false,lv:61,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"紫龙刀",text:"这是用魔界紫蓝蛟龙的尾骨制作的，\n削铁如泥，刀身本身就散发着霸气",sell:15000,lock:false,lv:71,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"土龙剑",text:"这是用魔界土火蛟龙的尾骨制作的，\n削铁如泥，剑身本身就散发着霸气",sell:20000,lock:false,lv:81,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"火龙剑",text:"这是用魔界土火蛟龙的尾骨制作的，\n削铁如泥，剑身本身就散发着霸气",sell:20000,lock:false,lv:81,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒霜哀伤",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"寒铁哀伤",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"寒铁哀伤",load:"寒铁哀伤",job:"战士",name:"火热哀伤",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"寒铁哀伤",load:"寒铁哀伤",job:"战士",name:"坚甲哀伤",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"寒铁哀伤",load:"寒铁哀伤",job:"战士",name:"神秘哀伤",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶鬼巨剑",text:"这是用恶鬼炎魔的盔甲做的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"战士",name:"恶灵巨剑",text:"这是用恶鬼炎魔的盔甲做的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"猎户手套",text:"猎户套装之一",sell:100,lock:false,lv:0,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"星座手套",text:"星座套装之一",sell:300,lock:false,lv:9,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"水仙手套",text:"水仙套装之一",sell:500,lock:false,lv:19,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"印弟安手套",text:"印弟安套装之一",sell:1000,lock:false,lv:29,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"雅典娜手套",text:"雅典娜套装之一",sell:2000,lock:false,lv:39,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"霸王手套",text:"霸王套装之一",sell:4000,lock:false,lv:49,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"暗黑鹰王手套",text:"暗黑鹰王套装之一",sell:6000,lock:false,lv:59,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"紫蛟手套",text:"紫蛟套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:69,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"土蛟手套",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:79,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"火蛟手套",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:79,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"巫妖手套",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:99,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"黑妖手套",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:99,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎魔手套",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:99,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎鬼手套",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:99,part:"gloves"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"猎户皮靴",text:"猎户套装之一",sell:100,lock:false,lv:0,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"星座皮靴",text:"星座套装之一",sell:300,lock:false,lv:11,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"水仙鞋",text:"水仙套装之一",sell:500,lock:false,lv:21,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"印弟安鞋",text:"印弟安套装之一",sell:1000,lock:false,lv:31,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"雅典娜护脚",text:"雅典娜套装之一",sell:2000,lock:false,lv:41,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"霸王鞋",text:"霸王套装之一",sell:4000,lock:false,lv:51,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"暗黑鹰王鞋",text:"暗黑鹰王套装之一",sell:6000,lock:false,lv:61,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"紫蛟鞋子",text:"紫蛟套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:71,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"土蛟鞋子",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:81,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"火蛟鞋子",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:81,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"黑妖鞋子",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:101,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"巫妖鞋子",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:101,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎魔鞋子",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:101,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎鬼鞋子",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:101,part:"shoes"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"猎户发型",text:"猎户套装之一",sell:100,lock:false,lv:0,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"星座发型",text:"星座套装之一",sell:300,lock:false,lv:13,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"水仙头",text:"水仙套装之一",sell:500,lock:false,lv:23,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"印弟安头",text:"印弟安套装之一",sell:1000,lock:false,lv:33,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"雅典娜头盔",text:"雅典娜套装之一",sell:2000,lock:false,lv:43,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"霸王头盔",text:"霸王套装之一",sell:4000,lock:false,lv:53,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"暗黑鹰王头盔",text:"暗黑鹰王套装之一",sell:5000,lock:false,lv:63,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"紫蛟头盔",text:"紫蛟套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:73,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"土蛟头盔",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:83,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"火蛟头盔",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:83,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"黑妖头盔",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:103,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"巫妖头盔",text:"炎魔最畏惧的神甲之一",sell:9000,lock:false,lv:103,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎魔头盔",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:103,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎鬼头盔",text:"这是用恶鬼炎魔的盔甲做的",sell:9000,lock:false,lv:103,part:"head"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"猎户肩甲",text:"猎户套装之一",sell:100,lock:false,lv:3,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"星座护肩",text:"星座套装之一",sell:300,lock:false,lv:17,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"水仙肩",text:"水仙套装之一",sell:500,lock:false,lv:27,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"印弟安肩",text:"印弟安套装之一",sell:1000,lock:false,lv:37,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"雅典娜铠肩",text:"雅典娜套装之一",sell:2000,lock:false,lv:47,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"霸王肩",text:"霸王套装之一",sell:4000,lock:false,lv:57,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"暗黑鹰王肩",text:"暗黑鹰王套装之一",sell:6000,lock:false,lv:67,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"紫蛟肩膀",text:"紫蛟套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:77,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"土蛟肩膀",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:87,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"火蛟肩膀",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:87,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"黑妖肩膀",text:"炎魔最畏惧的神甲之一",sell:8000,lock:false,lv:107,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"巫妖肩膀",text:"炎魔最畏惧的神甲之一",sell:8000,lock:false,lv:107,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎魔肩膀",text:"这是用恶鬼炎魔的盔甲做的",sell:8000,lock:false,lv:107,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎鬼肩膀",text:"这是用恶鬼炎魔的盔甲做的",sell:8000,lock:false,lv:107,part:"accb"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"猎户皮甲",text:"猎户套装之一",sell:100,lock:false,lv:0,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"星座之衣",text:"星座套装之一",sell:300,lock:false,lv:15,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"水仙衣",text:"水仙套装之一",sell:500,lock:false,lv:25,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"印弟安衣",text:"印弟安套装之一",sell:1000,lock:false,lv:35,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"雅典娜盔甲",text:"雅典娜套装之一",sell:2000,lock:false,lv:45,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"霸王盔甲",text:"霸王套装之一",sell:4000,lock:false,lv:55,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"暗黑鹰王盔甲",text:"暗黑鹰王套装之一",sell:6000,lock:false,lv:65,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"紫蛟盔甲",text:"紫蛟套装之一，穿齐5件可触发特殊效果",sell:7000,lock:false,lv:75,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"土蛟盔甲",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:85,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"火蛟盔甲",text:"土火蛟套装之一，穿齐5件可增加掉率",sell:8000,lock:false,lv:85,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"黑妖盔甲",text:"炎魔最畏惧的神甲之一",sell:8000,lock:false,lv:105,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"巫妖盔甲",text:"炎魔最畏惧的神甲之一",sell:8000,lock:false,lv:105,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎魔盔甲",text:"这是用恶鬼炎魔的盔甲做的",sell:8000,lock:false,lv:105,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎鬼盔甲",text:"这是用恶鬼炎魔的盔甲做的",sell:8000,lock:false,lv:105,part:"coat"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"猎户弓",text:"猎户常用来狩猎的木弓！",sell:100,lock:false,lv:0,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"白银弓",text:"白银打造的弓，\n精确度有所提高！",sell:500,lock:false,lv:10,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"青翅弓",text:"由一种珍稀的飞禽羽毛所制，\n两边的长翅带来的平衡的作用！",sell:1000,lock:false,lv:20,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"精金弓",text:"皇家贵族所佩有的武器，\n做工精致还带有镶金镂刻！",sell:2000,lock:false,lv:30,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"雅典娜弓",text:"这是女神的武器，\n是从祭祀神殿中带出来的！",sell:4000,lock:false,lv:40,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"传说雅典娜弓",text:"传说中谁都可以拥有的神器，\n转生后才能使用！",sell:4000,lock:false,lv:0,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"霸王弓",text:"弓身在微微发出颤动，\n没有资格的人是无法举起这个弓的！",sell:6000,lock:false,lv:50,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"鹰王弓",text:"魔界暗黑鹰王的佩弓，\n黑色的弓身散发着王者的霸气",sell:10000,lock:false,lv:60,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"紫蛟弓",text:"这是用魔界紫蓝蛟龙的尾骨制作的，\n射铁如泥，弓身本身就散发着霸气",sell:15000,lock:false,lv:70,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"土蛟弓",text:"这是用魔界土火蛟龙的尾骨制作的，\n射铁如泥，弓身本身就散发着霸气",sell:20000,lock:false,lv:80,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"火蛟弓",text:"这是用魔界土火蛟龙的尾骨制作的，\n射铁如泥，弓身本身就散发着霸气",sell:20000,lock:false,lv:80,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"巫妖弓",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"黑妖弓",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"黑妖弓",load:"黑妖弓",job:"游侠",name:"火热妖弓",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"黑妖弓",load:"黑妖弓",job:"游侠",name:"坚甲妖弓",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"黑妖弓",load:"黑妖弓",job:"游侠",name:"神秘妖弓",text:"这曾是大天使战败炎魔的圣器，\n凡人是没有资格使用的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎魔之弓",text:"这是用恶鬼炎魔的盔甲做的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"equip",ico:"",load:"",job:"游侠",name:"炎鬼之弓",text:"这是用恶鬼炎魔的盔甲做的！",sell:25000,lock:false,lv:109,part:"weapon"});
      this.add({type:"item",ico:"",load:"Xiaojiaolong_mc",job:"所有",name:"小角龙坐骑",text:"增加100%的移动速度！",max:1,sell:0,lock:true,lv:1,part:"horse",speed:100});
      this.add({type:"item",ico:"",load:"Bawangjiaolong_mc",job:"所有",name:"霸王角龙坐骑",text:"增加100%的移动速度！",max:1,sell:0,lock:true,lv:1,part:"horse",speed:150});
      this.add({type:"item",ico:"",load:"Dajiaoshou_mc",job:"所有",name:"科多兽坐骑",text:"增加150%的移动速度！",max:1,sell:0,lock:true,lv:1,part:"horse",speed:100});
      this.add({type:"item",ico:"",load:"Xuelangshou_mc",job:"所有",name:"魔界神兽坐骑",text:"增加200%的移动速度！",max:1,sell:0,lock:true,lv:1,part:"horse",speed:200});
      this.add({type:"item",ico:"",load:"Kanuya_mc",job:"所有",name:"卡鲁鸭坐骑",text:"增加200%的移动速度！",max:1,sell:0,lock:true,lv:2,part:"horse",speed:200});
      this.add({type:"item",ico:"",load:"Keaikanuya_mc",job:"所有",name:"可爱卡鲁鸭坐骑",text:"增加200%的移动速度！",max:1,sell:0,lock:true,lv:2,part:"horse",speed:200});
      this.add({type:"item",ico:"",load:"Lieyankanuya_mc",job:"所有",name:"烈焰卡鲁鸭坐骑",text:"增加200%的移动速度！",max:1,sell:0,lock:true,lv:2,part:"horse",speed:200});
      this.add({type:"item",ico:"",load:"Yingzhuashou_mc",job:"所有",name:"陆行鸟坐骑",text:"增加300%的移动速度！",max:1,sell:0,lock:true,lv:2,part:"horse",speed:300});
      this.add({type:"item",ico:"",load:"Diyuquan_mc",job:"所有",name:"地狱三头犬坐骑",text:"增加300%的移动速度！",max:1,sell:0,lock:true,lv:2,part:"horse",speed:300});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"初级骑术",text:"初级骑术！",max:1,lv:0,sell:1000,lock:true});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"中级骑术",text:"中级骑术！",max:1,lv:1,sell:1000,lock:true});
      this.add({type:"item",ico:"",load:"",job:"所有",name:"高级骑术",text:"高级骑术！",max:1,lv:2,sell:1000,lock:true});
   }
   function add($config)
   {
      if($config.type == "item")
      {
         this.ITEMLIST[$config.name] = {type:$config.type,ico:(!($config.ico == "" || $config.ico == undefined) ? $config.ico : $config.name),load:(!($config.load == "" || $config.load == undefined) ? $config.load : $config.name),job:$config.job,name:$config.name,text:$config.text,max:$config.max,cid:(!isNaN($config.cid) ? $config.cid : 0),sell:$config.sell,lock:$config.lock,lv:(!isNaN($config.lv) ? $config.lv : 0),part:$config.part,unlose:($config.unlose != undefined ? $config.unlose : false),speed:(!isNaN($config.speed) ? $config.speed : 0)};
      }
      else if($config.type == "equip")
      {
         this.ITEMLIST[$config.name] = {type:$config.type,ico:(!($config.ico == "" || $config.ico == undefined) ? $config.ico : $config.name),load:(!($config.load == "" || $config.load == undefined) ? $config.load : $config.name),job:$config.job,name:$config.name,text:$config.text,max:1,sell:$config.sell,lock:$config.lock,lv:$config.lv,part:$config.part,size:$config.size,color:$config.color,isddb:$config.isddb};
      }
      else
      {
         this.ITEMLIST[$config.name] = {type:$config.type,ico:(!($config.ico == "" || $config.ico == undefined) ? $config.ico : $config.name),load:(!($config.load == "" || $config.load == undefined) ? $config.load : $config.name),job:$config.job,name:$config.name,text:$config.text,max:$config.max,sell:$config.sell,lock:$config.lock,lv:$config.lv,cd:$config.cd,time:$config.time,step:$config.step,debuf:$config.debuf,loop:$config.loop,value:$config.value};
      }
   }
   function §get§($id)
   {
      return $id != "all" ? this.ITEMLIST[$id] : this.ITEMLIST;
   }
   function typecn($type)
   {
      return {item:"物品",tool:"道具",equip:"装备",magic:"魔法"}[$type];
   }
   function partcn($part)
   {
      return {title:"称号",fashion:"时装",acca:"护身符",accb:"肩膀",ling:"灵",head:"头部",ribbon:"项链",back:"背部",gloves:"手套",coat:"衣服",ring:"戒指",weapon:"武器",shoes:"鞋子"}[$part];
   }
   static function copyArray($array)
   {
      var _loc3_ = new Array();
      var _loc1_ = 0;
      while(_loc1_ < $array.length)
      {
         if(typeof $array[_loc1_] == "string" || typeof $array[_loc1_] == "number" || typeof $array[_loc1_] == "boolean")
         {
            _loc3_[_loc1_] = $array[_loc1_];
         }
         else if($array[_loc1_] instanceof Array)
         {
            _loc3_[_loc1_] = as.item.copyArray($array[_loc1_]);
         }
         else if($array[_loc1_] instanceof Object)
         {
            _loc3_[_loc1_] = as.item.copyObject($array[_loc1_]);
         }
         _loc1_ = _loc1_ + 1;
      }
      false;
      return _loc3_;
   }
   static function copyObject($object)
   {
      var _loc2_ = new Object();
      for(var _loc3_ in $object)
      {
         if(typeof $object[_loc3_] == "string" || typeof $object[_loc3_] == "number" || typeof $object[_loc3_] == "boolean")
         {
            _loc2_[_loc3_] = $object[_loc3_];
         }
         else if($object[_loc3_] instanceof Array)
         {
            _loc2_[_loc3_] = as.item.copyArray($object[_loc3_]);
         }
         else if($object[_loc3_] instanceof Object)
         {
            _loc2_[_loc3_] = as.item.copyObject($object[_loc3_]);
         }
      }
      false;
      return _loc2_;
   }
   function dragbarAs($target, $length, $vertical, $row, $up, $down, $var, $func)
   {
      $target.pagemin = 0;
      $target.pagemax = Math.ceil($length / $vertical) - $row;
      $target.pagemax = $target.pagemax >= 0 ? $target.pagemax : 0;
      $target.up = $up;
      $target.down = $down;
      $target.vars = $var;
      $target.refresh = $func;
      $target.onPress = function()
      {
         startDrag(this,0,this._x,this.up,this._x,this.down);
         this.onMouseMove = function()
         {
            this.pagemin = int((this._y - (this.up - (this.down - this.up) / this.pagemax / 2)) / (this.down - this.up) * this.pagemax);
            if(this.pagemin != this._parent[this.vars])
            {
               this._parent[this.vars] = this.pagemin;
               this.refresh();
            }
         };
      };
      $target.onRelease = $target.onReleaseOutside = function()
      {
         stopDrag();
         delete this.onMouseMove;
      };
   }
   static function bottom($func)
   {
   }
   function get fashionperty()
   {
      for(var _loc4_ in this.MYBAG)
      {
         if(this.ITEMLIST[this.MYBAG[_loc4_].name].part == "fashion")
         {
            for(var _loc2_ in this.MYBAG[_loc4_].value)
            {
               if(_loc2_)
               {
                  return true;
               }
            }
            for(var _loc3_ in this.MYBAG[_loc4_].valuex)
            {
               if(_loc3_)
               {
                  return true;
               }
            }
         }
      }
      return false;
   }
   function get bag()
   {
      return this.MYBAG;
   }
   function color($id)
   {
      return ["cccccc","ffffff","00ff00","00ccff","cc00ff","ff9900"][$id];
   }
   function get full()
   {
      var _loc2_ = 0;
      for(var _loc3_ in this.MYBAG)
      {
         _loc2_ = _loc2_ + 1;
      }
      return _loc2_ >= 79;
   }
   function fill($width, $height, $bold, $line32, $fill32)
   {
      var _loc1_ = new flash.display.BitmapData($width,$height,true,0);
      _loc1_.fillRect(new flash.geom.Rectangle(0,0,$width,$height),$line32);
      _loc1_.fillRect(new flash.geom.Rectangle($bold,$bold,$width - $bold * 2,$height - $bold * 2),$fill32);
      return _loc1_;
   }
   function sortvalue($object)
   {
      var _loc5_ = new Object();
      var _loc2_ = new Array();
      for(var _loc6_ in $object)
      {
         _loc2_.push({id:_loc6_});
      }
      _loc2_.sortOn("id");
      var _loc1_ = _loc2_.length - 1;
      while(_loc1_ >= 0)
      {
         _loc5_[_loc2_[_loc1_].id] = as.item.copyObject($object[_loc2_[_loc1_].id]);
         delete _loc2_[_loc1_];
         _loc1_ = _loc1_ - 1;
      }
      false;
      return _loc5_;
   }
   function addinbag($config)
   {
      _global.mission.REFRESH = true;
      if(this.ITEMLIST[$config.id].type == "equip")
      {
         this.addequip($config.id,$config.color,$config.unknow,$config.value,$config.valuex,$config);
      }
      else
      {
         this.additems($config.id,$config.max);
      }
      _global.Config.root.healthmc.Bag_mc.refresh();
   }
   function additems($id, $max)
   {
      var _loc2_ = $max;
      var _loc4_ = 0;
      for(var _loc6_ in this.MYBAG)
      {
         if(!this.MYBAG[_loc6_].unknow && this.MYBAG[_loc6_].name == $id)
         {
            _loc4_ = this.ITEMLIST[$id].max - this.MYBAG[_loc6_].max;
            if(_loc4_ >= _loc2_)
            {
               this.MYBAG[_loc6_].max += _loc2_;
               _loc2_ = 0;
            }
            else
            {
               _loc2_ -= _loc4_;
               this.MYBAG[_loc6_].max = this.ITEMLIST[$id].max;
            }
            if(_loc2_ == 0)
            {
               break;
            }
         }
      }
      false;
      if(_loc2_ > 0)
      {
         var _loc5_ = 0;
         while(this.MYBAG[$id + "_" + _loc5_] != undefined)
         {
            _loc5_ = _loc5_ + 1;
         }
         if(this.ITEMLIST[$id].type != "item")
         {
            this.MYBAG[$id + "_" + _loc5_] = {name:$id,max:1,cd:0,value:this.sortvalue(this.ITEMLIST[$id].value)};
         }
         else
         {
            this.MYBAG[$id + "_" + _loc5_] = {name:$id,max:1};
         }
         _loc2_ = _loc2_ - 1;
         if(_loc2_ > 0)
         {
            this.additems($id,_loc2_);
         }
         false;
      }
      false;
   }
   function addequip($id, $color, $unknow, $value, $valuex, $config)
   {
      var _loc2_ = 0;
      while(this.MYBAG[$id + "_" + _loc2_] != undefined)
      {
         _loc2_ = _loc2_ + 1;
      }
      this.MYBAG[$id + "_" + _loc2_] = {name:$id,max:1,glow:(!isNaN($config.glow) ? $config.glow : 0),color:$color,unknow:$unknow,value:this.sortvalue($value),valuex:this.sortvalue($valuex),format:this.sortvalue($value)};
      if(!isNaN($config.md))
      {
         this.MYBAG[$id + "_" + _loc2_].md = $config.md;
      }
      if(!isNaN($config.cid))
      {
         this.MYBAG[$id + "_" + _loc2_].cid = $config.cid;
      }
      if($config.format)
      {
         this.MYBAG[$id + "_" + _loc2_].format = $config.format;
      }
      false;
      this.TIDYBAG = true;
   }
   function delinbag($config)
   {
      _global.mission.REFRESH = true;
      if(this.ITEMLIST[$config.id].type == "equip")
      {
         this.delequip($config.id,$config.color,$config.glow);
      }
      else
      {
         this.delitems($config.id,$config.max);
      }
      _global.Config.root.healthmc.Bag_mc.refresh();
   }
   function delitems($id, $max)
   {
      var _loc2_ = $max;
      for(var _loc3_ in this.MYBAG)
      {
         if(!this.MYBAG[_loc3_].unknow && this.MYBAG[_loc3_].name == $id)
         {
            if(this.MYBAG[_loc3_].max >= _loc2_)
            {
               this.MYBAG[_loc3_].max -= _loc2_;
               _loc2_ = 0;
            }
            else
            {
               _loc2_ -= this.MYBAG[_loc3_].max;
               this.MYBAG[_loc3_].max = 0;
            }
            if(this.MYBAG[_loc3_].max < 1)
            {
               delete this.MYBAG[_loc3_];
            }
            if(_loc2_ == 0)
            {
               break;
            }
         }
      }
      false;
      false;
   }
   function delequip($id, $color, $glow)
   {
      for(var _loc2_ in this.MYBAG)
      {
         if(!this.MYBAG[_loc2_].unknow && this.MYBAG[_loc2_].name == $id && this.MYBAG[_loc2_].color == $color && this.MYBAG[_loc2_].glow == $glow)
         {
            delete this.MYBAG[_loc2_];
            break;
         }
      }
      false;
   }
   function reduce($id)
   {
      this.MYBAG[$id].max--;
      if(this.MYBAG[$id].max < 1)
      {
         this.del($id);
         return true;
      }
      return false;
   }
   function maxinbag($config)
   {
      var _loc3_ = 0;
      for(var _loc4_ in this.MYBAG)
      {
         if(!this.MYBAG[_loc4_].unknow)
         {
            if(this.ITEMLIST[$config.id].type == "equip" && this.MYBAG[_loc4_].name == $config.id && this.MYBAG[_loc4_].color == $config.color && this.MYBAG[_loc4_].glow == $config.glow)
            {
               _loc3_ += this.MYBAG[_loc4_].max;
            }
            else if(this.MYBAG[_loc4_].name == $config.id)
            {
               _loc3_ += this.MYBAG[_loc4_].max;
            }
         }
      }
      false;
      return _loc3_;
   }
   function maxindepot($config)
   {
      var _loc4_ = 0;
      for(var _loc5_ in _global.depot)
      {
         if(!_global.depot[_loc5_].unknow)
         {
            if(this.ITEMLIST[$config.id].type == "equip" && _global.depot[_loc5_].name == $config.id && _global.depot[_loc5_].color == $config.color && _global.depot[_loc5_].glow == $config.glow)
            {
               _loc4_ += _global.depot[_loc5_].max;
            }
            else if(_global.depot[_loc5_].name == $config.id)
            {
               _loc4_ += _global.depot[_loc5_].max;
            }
         }
      }
      false;
      return _loc4_;
   }
   function del($id)
   {
      _global.mission.REFRESH = true;
      this.TIDYBAG = true;
      delete this.MYBAG[$id];
   }
   function tidy()
   {
      if(this.TIDYBAG)
      {
         var _loc4_ = new Array();
         for(var _loc8_ in this.MYBAG)
         {
            _loc4_.push({type:(!this.MYBAG[_loc8_].unknow ? this.ITEMLIST[this.MYBAG[_loc8_].name].type : "zzzz"),id:_loc8_,object:as.item.copyObject(this.MYBAG[_loc8_])});
            delete this.MYBAG[_loc8_];
         }
         false;
         _loc4_.sortOn(["type","id"]);
         var _loc5_ = undefined;
         var _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            this.MYBAG[_loc4_[_loc3_].id] = as.item.copyObject(_loc4_[_loc3_].object);
            _loc5_ = as.config.getlose(this.MYBAG[_loc4_[_loc3_].id].name);
            for(_loc8_ in this.MYBAG[_loc4_[_loc3_].id].value)
            {
               if(this.MYBAG[_loc4_[_loc3_].id].value[_loc8_].value > _loc5_.value[_loc8_].max)
               {
                  if(this.ITEMLIST[this.MYBAG[_loc4_[_loc3_].id].name].type == "equip" && _global.player.equip[this.ITEMLIST[this.MYBAG[_loc4_[_loc3_].id].name].part] == _loc4_[_loc3_].id)
                  {
                     _global.player.valuex[_loc8_] -= this.MYBAG[_loc4_[_loc3_].id].value[_loc8_].value - _loc5_.value[_loc8_].max;
                  }
                  this.MYBAG[_loc4_[_loc3_].id].value[_loc8_].value = _loc5_.value[_loc8_].max;
               }
               if(this.ITEMLIST[this.MYBAG[_loc4_[_loc3_].id].name].type == "equip" && this.MYBAG[_loc4_[_loc3_].id].glow > 10)
               {
                  this.MYBAG[_loc4_[_loc3_].id].glow = 10;
               }
            }
            delete _loc4_[_loc3_];
            _loc3_ = _loc3_ + 1;
         }
         false;
         false;
         false;
         this.TIDYBAG = false;
      }
   }
   function newitemas($target, $ico, $cd)
   {
      $target.cdmax = !(isNaN($cd) || $cd < 1) ? $cd : 1;
      $target.mask.attachBitmap(new flash.display.BitmapData(50,50,true,2298413056),8);
      $target.ico.attachBitmap($ico,0);
      $target.cdrefresh = function()
      {
         if(_global.item["get"](this.bag.name).type == "tool" || _global.item["get"](this.bag.name).type == "magic")
         {
            this.cdmax = _global.item["get"](this.bag.name).cd;
         }
         this.mask._yscale = this.bag.cd / this.cdmax * 100;
         return this.bag.cd < 1;
      };
      $target.cdrefresh();
      return $target;
   }
   function appraisal($item, $stone)
   {
      if(!$item.unknow || this.ITEMLIST[$item.name].type != "equip")
      {
         return false;
      }
      var _loc3_ = Math.random() * 100;
      var _loc2_ = 1;
      if(_loc3_ <= 9 && !$stone)
      {
         _loc2_ = 5;
      }
      else if(_loc3_ < 0 && !$stone || _loc3_ <= 20 && $stone)
      {
         _loc2_ = 5;
      }
      else if(_loc3_ <= 10 && !$stone || _loc3_ <= 50 && $stone)
      {
         _loc2_ = 5;
      }
      else if(_loc3_ <= 20 && !$stone || _loc3_ <= 80 && $stone)
      {
         _loc2_ = 5;
      }
      else
      {
         _loc2_ = 5;
      }
      $item.color = _loc2_;
      $item.unknow = false;
      this.appmathvalue($item,_loc2_);
      false;
      false;
      return true;
   }
   function appmathvalue($item, $color)
   {
      var _loc3_ = new Array();
      var _loc7_ = new String();
      switch($color)
      {
         case 0:
            for(var _loc8_ in $item.value)
            {
               $item.value[_loc8_].value /= 2;
            }
            false;
            break;
         case 2:
            _loc3_ = new Array();
            for(_loc8_ in $item.value)
            {
               _loc3_.push(_loc8_);
            }
            false;
            _loc7_ = _loc3_[random(_loc3_.length)];
            $item.value[_loc7_].value *= 1.05;
            break;
         case 3:
            _loc3_ = new Array();
            for(_loc8_ in $item.value)
            {
               _loc3_.push(_loc8_);
            }
            false;
            _loc7_ = _loc3_[random(_loc3_.length)];
            $item.value[_loc7_].value *= 1.1;
            this.appaddvaluex($item,1);
            break;
         case 4:
            for(_loc8_ in $item.value)
            {
               $item.value[_loc8_].value *= 1.2;
            }
            false;
            this.appaddvaluex($item,2);
            break;
         case 5:
            for(_loc8_ in $item.value)
            {
               $item.value[_loc8_].value *= 1.3;
            }
            false;
            this.appaddvaluex($item,3);
      }
      _loc3_ = ["hpmax","mpmax","def"];
      while(_loc3_.length > 0)
      {
         var _loc4_ = random(_loc3_.length);
         if(isNaN($item.value[_loc3_[_loc4_]].value))
         {
            $item.value[_loc3_[_loc4_]] = {value:random(1) + 20,pc:false};
            break;
         }
         _loc3_.splice(_loc4_,1);
      }
      false;
      false;
      $item.format = as.item.copyObject($item.value);
   }
   function appaddvaluex($item, $max)
   {
      var _loc2_ = ["hpmax","mpmax","rhp","rmp","atk","def","thump","miss"];
      var _loc3_ = new Array();
      var _loc1_ = 0;
      var _loc5_ = 0;
      _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if($item.value[_loc2_[_loc1_]] != undefined)
         {
            _loc2_.splice(_loc1_,1);
            _loc1_ = _loc1_ - 1;
         }
         _loc1_ = _loc1_ + 1;
      }
      _loc1_ = 0;
      while(_loc1_ < $max)
      {
         _loc5_ = random(_loc2_.length);
         _loc3_.push(_loc2_[_loc5_]);
         _loc2_.splice(_loc5_,1);
         _loc1_ = _loc1_ + 1;
      }
      _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         switch(_loc3_[_loc1_])
         {
            case "rhp":
            case "rmp":
            case "miss":
               $item.valuex[_loc3_[_loc1_]] = {value:int(Math.random() * 1) + 10,pc:false};
               break;
            case "hpmax":
            case "mpmax":
            case "atk":
            case "def":
               $item.valuex[_loc3_[_loc1_]] = {value:int(Math.random() * 1) + 10,pc:true};
               break;
            case "thump":
            case "speed":
               $item.valuex[_loc3_[_loc1_]] = {value:int(Math.random() * 1) + 10,pc:false};
               break;
         }
         _loc1_ = _loc1_ + 1;
      }
      false;
      false;
      false;
      false;
   }
   function lvupequip($item, $lv, $added)
   {
      $item.glow = $lv;
      $item.value = as.item.copyObject($item.format);
      var _loc4_ = !isNaN($added) ? $added : 0;
      var _loc2_ = 0;
      while(_loc2_ < $lv)
      {
         for(var _loc3_ in $item.value)
         {
            $item.value[_loc3_].value = int($item.value[_loc3_].value * (105 + _loc4_)) / 100;
         }
         false;
         _loc2_ = _loc2_ + 1;
      }
      false;
   }
   function use($target, $id)
   {
      var _loc3_ = this.ITEMLIST[this.MYBAG[$id].name];
      if(_loc3_.type == "tool" || _loc3_.type == "magic")
      {
         if(!this.special(_loc3_.name))
         {
            this.DONEITEMLIST[this.MYBAG[$id].name] = {target:$target,item:as.item.copyObject(this.MYBAG[$id]),sec:0,time:_loc3_.time,step:_loc3_.step,debuf:_loc3_.debuf,loop:_loc3_.loop};
         }
         _global.mission.REFRESH = true;
         this.MYBAG[$id].cd = _loc3_.cd;
         if(this.reduce($id))
         {
            return true;
         }
      }
      false;
      return false;
   }
   function special($name)
   {
      switch($name)
      {
         case "双倍掉宝":
            _global.losepc.value = 108000;
            _global.Config.root.rootmc.CreateText(_global.Config.root.rootmc.Player,_global.Image_List.双倍掉宝提);
            return true;
         case "双倍经验":
            _global.exppc.value = 108000;
            _global.Config.root.rootmc.CreateText(_global.Config.root.rootmc.Player,_global.Image_List.双倍经验提示);
            return true;
         case "灵魂药剂":
            _global.place.value = 500;
            return true;
         case "宠物经验之书":
            _global.player.pet["pet" + _global.player.pet.select].exp.value = 2000;
            return true;
         case "钱袋":
            _global.gold.value = 1000000;
            return true;
         case "改名卷":
            _global.Config.root.changeName();
            return true;
         case "回城卷[新手村]":
            _global.Config.root.sendToHome(0,0);
            return true;
         case "回城卷[亚丁城]":
            _global.Config.root.sendToHome(0,8);
            return true;
         case "回城卷[魔界]":
            _global.Config.root.sendToHome(3,0);
            return true;
         case "回城卷[地狱城]":
            _global.Config.root.sendToHome(3,13);
            return true;
         case "回城卷[天界]":
            _global.Config.root.sendToHome(0,0);
            return true;
         case "练级卷Lv0":
            _global.Config.root.sendToHome(1,0);
            return true;
         case "练级卷Lv1":
            _global.Config.root.sendToHome(1,1);
            return true;
         case "练级卷Lv2":
            _global.Config.root.sendToHome(1,2);
            return true;
         case "练级卷Lv3":
            _global.Config.root.sendToHome(1,3);
            return true;
         case "练级卷Lv4":
            _global.Config.root.sendToHome(1,4);
            return true;
         case "练级卷Lv5":
            _global.Config.root.sendToHome(1,5);
            return true;
         case "练级卷Lv6":
            _global.Config.root.sendToHome(1,6);
            return true;
         case "练级卷Lv7":
            _global.Config.root.sendToHome(1,7);
            return true;
         case "练级卷Lv8":
            _global.Config.root.sendToHome(1,8);
            return true;
         case "打宝卷Lv0":
            _global.Config.root.sendToHome(2,0);
            return true;
         case "打宝卷Lv1":
            _global.Config.root.sendToHome(2,1);
            return true;
         case "打宝卷Lv2":
            _global.Config.root.sendToHome(2,2);
            return true;
         case "打宝卷Lv3":
            _global.Config.root.sendToHome(2,3);
            return true;
         case "打宝卷Lv4":
            _global.Config.root.sendToHome(2,4);
            return true;
         case "打宝卷Lv5":
            _global.Config.root.sendToHome(2,5);
            return true;
         case "日常Lv0":
            _global.Config.root.sendToHome(2,50);
            return true;
         case "日常Lv1":
            _global.Config.root.sendToHome(2,51);
            return true;
         case "三角龙变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"三角龙",this.ITEMLIST.三角龙变身卡.cd);
            return true;
         case "大角龙变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"大角龙",this.ITEMLIST.大角龙变身卡.cd);
            return true;
         case "蝠猴变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"蝠猴",this.ITEMLIST.蝠猴变身卡.cd);
            return true;
         case "飞跃兽变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"飞跃兽",this.ITEMLIST.飞跃兽变身卡.cd);
            return true;
         case "雷头兽变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"雷头兽",this.ITEMLIST.雷头兽变身卡.cd);
            return true;
         case "伊卡兰变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"伊卡兰",this.ITEMLIST.伊卡兰变身卡.cd);
            return true;
         case "闪雷兽变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"闪雷兽",this.ITEMLIST.闪雷兽变身卡.cd);
            return true;
         case "哥布林变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"哥布林",this.ITEMLIST.哥布林变身卡.cd);
            return true;
         case "铁甲哥布林变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"铁甲哥布林",this.ITEMLIST.铁甲哥布林变身卡.cd);
            return true;
         case "哥布林酋长变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"哥布林酋长",this.ITEMLIST.哥布林酋长变身卡.cd);
            return true;
         case "山羊人变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"山羊人",this.ITEMLIST.山羊人变身卡.cd);
            return true;
         case "铁羊人变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"铁羊人",this.ITEMLIST.铁羊人变身卡.cd);
            return true;
         case "战羊人变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"战羊人",this.ITEMLIST.战羊人变身卡.cd);
            return true;
         case "狼人变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"狼人",this.ITEMLIST.狼人变身卡.cd);
            return true;
         case "变异狼人变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"变异狼人",this.ITEMLIST.变异狼人变身卡.cd);
            return true;
         case "狼人战士变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"狼人战士",this.ITEMLIST.狼人战士变身卡.cd);
            return true;
         case "海妖卫士变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"海妖卫士",this.ITEMLIST.海妖卫士变身卡.cd);
            return true;
         case "海妖猎手变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"海妖猎手",this.ITEMLIST.海妖猎手变身卡.cd);
            return true;
         case "海妖女王变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"海妖女王",this.ITEMLIST.海妖女王变身卡.cd);
            return true;
         case "银白人马变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"银白人马",this.ITEMLIST.银白人马变身卡.cd);
            return true;
         case "红岩人马变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"红岩人马",this.ITEMLIST.红岩人马变身卡.cd);
            return true;
         case "黑暗人马变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"黑暗人马",this.ITEMLIST.黑暗人马变身卡.cd);
            return true;
         case "雪人变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"雪人",this.ITEMLIST.雪人变身卡.cd);
            return true;
         case "雪怪变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"雪怪",this.ITEMLIST.雪怪变身卡.cd);
            return true;
         case "雪巨兽变身卡":
            _global.Config.root.rootmc.Player.turnedfunc(true,"雪巨兽",this.ITEMLIST.雪巨兽变身卡.cd);
            return true;
         default:
            return false;
      }
   }
   function equip($bagitemid, $lockname)
   {
      var _loc2_ = !$lockname ? this.bag[$bagitemid].name : $bagitemid;
      switch(_loc2_)
      {
         case "木剑":
            return "Equip_Weapon_0";
         case "练习剑":
            return "Equip_Weapon_1";
         case "黑铁剑":
            return "Equip_Weapon_2";
         case "青钢剑":
            return "Equip_Weapon_3";
         case "黄铜剑":
            return "Equip_Weapon_4";
         case "武士刀":
            return "Equip_Weapon_5";
         case "镶金剑":
            return "Equip_Weapon_6";
         case "传说猎魔剑":
         case "猎魔剑":
            return "Equip_Weapon_7";
         case "大骑士剑":
            return "Equip_Weapon_8";
         case "火龙刀":
            return "Equip_Weapon_9";
         case "魔王刀":
            return "Equip_Weapon_10";
         case "斩月":
            return "Equip_Weapon_11";
         case "天锁斩月":
            return "Equip_Weapon_12";
         case "狮王刀":
            return "Equip_Weapon_13";
         case "火龙剑":
            return "Equip_Weapon_14";
         case "紫龙刀":
            return "Equip_Weapon_15";
         case "土龙剑":
            return "Equip_Weapon_16";
         case "寒霜哀伤":
            return "Equip_Weapon_17";
         case "寒铁哀伤":
            return "Equip_Weapon_18";
         case "火热哀伤":
            return "Equip_Weapon_18";
         case "坚甲哀伤":
            return "Equip_Weapon_18";
         case "神秘哀伤":
            return "Equip_Weapon_18";
         case "恶鬼巨剑":
            return "Equip_Weapon_19";
         case "恶灵巨剑":
            return "Equip_Weapon_20";
         case "新兵手套":
            return "Equip_A_Gloves";
         case "新兵皮靴":
            return "Equip_A_shoes";
         case "新兵发型":
            return "Equip_A_Head";
         case "新兵肩甲":
            return "Equip_A_Accb";
         case "新兵皮甲":
            return "Equip_A_Coat";
         case "新兵披风":
            return "Equip_Back_A";
         case "勇士手套":
            return "Equip_B_Gloves";
         case "勇士皮靴":
            return "Equip_B_shoes";
         case "勇士发型":
            return "Equip_B_Head";
         case "勇士护肩":
            return "Equip_B_Accb";
         case "勇士之衣":
            return "Equip_B_Coat";
         case "勇士披风":
            return "Equip_Back_B";
         case "红莲武士手套":
            return "Equip_C_Gloves";
         case "红莲武士鞋":
            return "Equip_C_shoes";
         case "红莲武士头":
            return "Equip_C_Head";
         case "红莲武士肩":
            return "Equip_C_Accb";
         case "红莲武士衣":
            return "Equip_C_Coat";
         case "红莲武士披风":
            return "Equip_Back_C";
         case "杰克牛仔手套":
            return "Equip_D_Gloves";
         case "杰克牛仔鞋":
            return "Equip_D_shoes";
         case "杰克牛仔头":
            return "Equip_D_Head";
         case "杰克牛仔肩":
            return "Equip_D_Accb";
         case "杰克牛仔衣":
            return "Equip_D_Coat";
         case "杰克牛仔披风":
            return "Equip_Back_D";
         case "大骑士手套":
            return "Equip_E_Gloves";
         case "大骑士护脚":
            return "Equip_E_shoes";
         case "大骑士头盔":
            return "Equip_E_Head";
         case "大骑士铠肩":
            return "Equip_E_Accb";
         case "大骑士盔甲":
            return "Equip_E_Coat";
         case "大骑士披风":
            return "Equip_Back_E";
         case "恶魔猎人手套":
            return "Equip_F_Gloves";
         case "恶魔猎人鞋":
            return "Equip_F_shoes";
         case "恶魔猎人头盔":
            return "Equip_F_Head";
         case "恶魔猎人肩":
            return "Equip_F_Accb";
         case "恶魔猎人盔甲":
            return "Equip_F_Coat";
         case "恶魔猎人翅膀":
            return "Equip_Back_F";
         case "暗黑狮王手套":
            return "Equip_G_Gloves";
         case "暗黑狮王鞋":
            return "Equip_G_shoes";
         case "暗黑狮王头盔":
            return "Equip_G_Head";
         case "暗黑狮王肩":
            return "Equip_G_Accb";
         case "暗黑狮王盔甲":
            return "Equip_G_Coat";
         case "火龙肩膀":
            return "Equip_H_Accb";
         case "火龙盔甲":
            return "Equip_H_Coat";
         case "火龙手套":
            return "Equip_H_Gloves";
         case "火龙头盔":
            return "Equip_H_Head";
         case "火龙鞋子":
            return "Equip_H_shoes";
         case "土龙肩膀":
            return "Equip_J_Accb";
         case "土龙盔甲":
            return "Equip_J_Coat";
         case "土龙手套":
            return "Equip_J_Gloves";
         case "土龙头盔":
            return "Equip_J_Head";
         case "土龙鞋子":
            return "Equip_J_shoes";
         case "寒霜肩膀":
            return "Equip_K_Accb";
         case "寒霜盔甲":
            return "Equip_K_Coat";
         case "寒霜手套":
            return "Equip_K_Gloves";
         case "寒霜头盔":
            return "Equip_K_Head";
         case "寒霜鞋子":
            return "Equip_K_shoes";
         case "寒铁肩膀":
            return "Equip_L_Accb";
         case "寒铁盔甲":
            return "Equip_L_Coat";
         case "寒铁手套":
            return "Equip_L_Gloves";
         case "寒铁头盔":
            return "Equip_L_Head";
         case "寒铁鞋子":
            return "Equip_L_shoes";
         case "恶鬼肩膀":
            return "Equip_M_Accb";
         case "恶鬼盔甲":
            return "Equip_M_Coat";
         case "恶鬼手套":
            return "Equip_M_Gloves";
         case "恶鬼头盔":
            return "Equip_M_Head";
         case "恶鬼鞋子":
            return "Equip_M_shoes";
         case "恶灵肩膀":
            return "Equip_N_Accb";
         case "恶灵盔甲":
            return "Equip_N_Coat";
         case "恶灵手套":
            return "Equip_N_Gloves";
         case "恶灵头盔":
            return "Equip_N_Head";
         case "恶灵鞋子":
            return "Equip_N_shoes";
         case "紫龙肩膀":
            return "Equip_I_Accb";
         case "紫龙盔甲":
            return "Equip_I_Coat";
         case "紫龙手套":
            return "Equip_I_Gloves";
         case "紫龙头盔":
            return "Equip_I_Head";
         case "紫龙鞋子":
            return "Equip_I_shoes";
         case "青竹篓":
            return "Equip_Back_G";
         case "小可爱翅":
            return "Equip_Back_H";
         case "金骨蝠翅":
            return "Equip_Back_I";
         case "蝴蝶仙翅":
            return "Equip_Back_J";
         case "黑色羽翼":
            return "Equip_Back_K";
         case "白色羽翼":
            return "Equip_Back_L";
         case "超现代钢甲翅":
            return "Equip_Back_M";
         case "沙之葫":
            return "Equip_Back_N";
         case "暗黑之翅":
            return "Equip_Back_O";
         case "紫晶之翼":
            return "Equip_Back_Q";
         case "火龙之翼":
            return "Equip_Back_R";
         case "土龙之翼":
            return "Equip_Back_S";
         case "寒霜之翼":
            return "Equip_Back_T";
         case "寒铁之翼":
            return "Equip_Back_U";
         case "火热之翼":
            return "Equip_Back_U";
         case "坚甲之翼":
            return "Equip_Back_U";
         case "神秘之翼":
            return "Equip_Back_U";
         case "怒火之翼":
            return "Equip_Back_V";
         case "恶灵之翼":
            return "Equip_Back_W";
         case "骷髅之灵":
            return "Equip_Top_A";
         case "冰晶之灵":
            return "Equip_Top_B";
         case "蓝炎之灵":
            return "Equip_Top_C";
         case "浮云之灵":
            return "Equip_Top_D";
         case "明星玩家":
            return "Equip_Title";
         case "盖楼大王":
            return "Equip_Title_0";
         case "小勇士称号":
            return "Equip_Title_1";
         case "大富翁称号":
            return "Equip_Title_2";
         case "铁杆粉丝称号":
            return "Equip_Title_3";
         case "假面一护":
            return "Equip_Bleach_B";
         case "虚化一护":
            return "Equip_Bleach_C";
         case "死神队长":
            return "Equip_Bleach_A";
         case "假面一护_gloves":
            return "Equip_Bleach_Gloves_B";
         case "虚化一护_gloves":
            return "Equip_Bleach_Gloves_C";
         case "死神队长_gloves":
            return "Equip_Bleach_Gloves_A";
         case "玩偶熊装":
            return "Xiaoxiong_mc";
         case "玩偶鸡装":
            return "Luxingniao_mc";
         case "少年鸣人":
            return "Mingrenxiao_mc";
         case "我爱罗":
            return "Woailuo_mc";
         case "寓言之子鸣人":
            return "Mingrenda_mc";
         case "少年佐助":
            return "Zuozhuxiao_mc";
         case "大蛇佐助":
            return "Zuozhuda_mc";
         case "自来也":
            return "Zilaiye_mc";
         case "卡卡西":
            return "Kakaxi_mc";
         case "斑":
            return "Xiaozhiban_mc";
         case "路飞":
            return "Lufei_mc";
         case "娜美":
            return "Namei_mc";
         case "弗兰克":
            return "Fulanki_mc";
         case "索罗":
            return "Zero_mc";
         case "香吉士":
            return "Xiangjishi_mc";
         case "乌索普":
            return "Wusoupu_mc";
         case "布鲁克":
            return "Bunuke_mc";
         case "乔巴":
            return "Qiaoba_mc";
         case "罗宾":
            return "Luobin_mc";
         case "猎户弓":
            return "Equip_Weapon_3";
         case "白银弓":
            return "Equip_Weapon_4";
         case "精金弓":
            return "Equip_Weapon_6";
         case "青翅弓":
            return "Equip_Weapon_5";
         case "传说雅典娜弓":
         case "雅典娜弓":
            return "Equip_Weapon_7";
         case "霸王弓":
            return "Equip_Weapon_8";
         case "鹰王弓":
            return "Equip_Weapon_9";
         case "紫蛟弓":
            return "Equip_Weapon_10";
         case "土蛟弓":
            return "Equip_Weapon_11";
         case "火蛟弓":
            return "Equip_Weapon_12";
         case "巫妖弓":
            return "Equip_Weapon_13";
         case "火热妖弓":
            return "Equip_Weapon_14";
         case "坚甲妖弓":
            return "Equip_Weapon_14";
         case "神秘妖弓":
            return "Equip_Weapon_14";
         case "黑妖弓":
            return "Equip_Weapon_14";
         case "炎魔之弓":
            return "Equip_Weapon_15";
         case "炎鬼之弓":
            return "Equip_Weapon_16";
         case "猎户肩甲":
            return "Equip_Accb_0";
         case "星座护肩":
            return "Equip_Accb_1";
         case "印弟安肩":
            return "Equip_Accb_2";
         case "水仙肩":
            return "Equip_Accb_3";
         case "雅典娜铠肩":
            return "Equip_Accb_4";
         case "霸王肩":
            return "Equip_Accb_5";
         case "暗黑鹰王肩":
            return "Equip_Accb_6";
         case "紫蛟肩膀":
            return "Equip_Accb_7";
         case "土蛟肩膀":
            return "Equip_Accb_8";
         case "火蛟肩膀":
            return "Equip_Accb_9";
         case "巫妖肩膀":
            return "Equip_Accb_10";
         case "黑妖肩膀":
            return "Equip_Accb_11";
         case "炎魔肩膀":
            return "Equip_Accb_12";
         case "炎鬼肩膀":
            return "Equip_Accb_13";
         case "猎户皮甲":
            return "Equip_Coat_0";
         case "星座之衣":
            return "Equip_Coat_1";
         case "印弟安衣":
            return "Equip_Coat_2";
         case "水仙衣":
            return "Equip_Coat_3";
         case "雅典娜盔甲":
            return "Equip_Coat_4";
         case "霸王盔甲":
            return "Equip_Coat_5";
         case "暗黑鹰王盔甲":
            return "Equip_Coat_6";
         case "紫蛟盔甲":
            return "Equip_Coat_7";
         case "土蛟盔甲":
            return "Equip_Coat_8";
         case "火蛟盔甲":
            return "Equip_Coat_9";
         case "巫妖盔甲":
            return "Equip_Coat_10";
         case "黑妖盔甲":
            return "Equip_Coat_11";
         case "炎魔盔甲":
            return "Equip_Coat_12";
         case "炎鬼盔甲":
            return "Equip_Coat_13";
         case "猎户手套":
            return "Equip_Gloves_0";
         case "星座手套":
            return "Equip_Gloves_1";
         case "印弟安手套":
            return "Equip_Gloves_2";
         case "水仙手套":
            return "Equip_Gloves_3";
         case "雅典娜手套":
            return "Equip_Gloves_4";
         case "霸王手套":
            return "Equip_Gloves_5";
         case "暗黑鹰王手套":
            return "Equip_Gloves_6";
         case "紫蛟手套":
            return "Equip_Gloves_7";
         case "土蛟手套":
            return "Equip_Gloves_8";
         case "火蛟手套":
            return "Equip_Gloves_9";
         case "巫妖手套":
            return "Equip_Gloves_10";
         case "黑妖手套":
            return "Equip_Gloves_11";
         case "炎魔手套":
            return "Equip_Gloves_12";
         case "炎鬼手套":
            return "Equip_Gloves_13";
         case "猎户发型":
            return "Equip_Head_0";
         case "星座发型":
            return "Equip_Head_1";
         case "印弟安头":
            return "Equip_Head_2";
         case "水仙头":
            return "Equip_Head_3";
         case "雅典娜头盔":
            return "Equip_Head_4";
         case "霸王头盔":
            return "Equip_Head_5";
         case "暗黑鹰王头盔":
            return "Equip_Head_6";
         case "紫蛟头盔":
            return "Equip_Head_7";
         case "土蛟头盔":
            return "Equip_Head_8";
         case "火蛟头盔":
            return "Equip_Head_9";
         case "巫妖头盔":
            return "Equip_Head_10";
         case "黑妖头盔":
            return "Equip_Head_11";
         case "炎魔头盔":
            return "Equip_Head_12";
         case "炎鬼头盔":
            return "Equip_Head_13";
         case "猎户皮靴":
            return "Equip_Shoes_0";
         case "星座皮靴":
            return "Equip_Shoes_1";
         case "印弟安鞋":
            return "Equip_Shoes_2";
         case "水仙鞋":
            return "Equip_Shoes_3";
         case "雅典娜护脚":
            return "Equip_Shoes_4";
         case "霸王鞋":
            return "Equip_Shoes_5";
         case "暗黑鹰王鞋":
            return "Equip_Shoes_6";
         case "紫蛟鞋子":
            return "Equip_Shoes_7";
         case "土蛟鞋子":
            return "Equip_Shoes_8";
         case "火蛟鞋子":
            return "Equip_Shoes_9";
         case "巫妖鞋子":
            return "Equip_Shoes_10";
         case "黑妖鞋子":
            return "Equip_Shoes_11";
         case "炎魔鞋子":
            return "Equip_Shoes_12";
         case "炎鬼鞋子":
            return "Equip_Shoes_13";
         default:
      }
   }
   function merge($target, $item, $debuf)
   {
      for(var _loc5_ in $item.value)
      {
         if($item.value[_loc5_].pc)
         {
            if(_loc5_ == "hp" || _loc5_ == "mp")
            {
               if($debuf)
               {
                  if($target == _global.player)
                  {
                     $target[_loc5_] = (- $target.getvalue(_loc5_ + "max")) * $item.value[_loc5_].value / 100;
                  }
                  else
                  {
                     $target[_loc5_] = (- $target[_loc5_ + "max"]) * $item.value[_loc5_].value / 100;
                  }
               }
               else if($target == _global.player)
               {
                  $target[_loc5_] = $target.getvalue(_loc5_ + "max") * $item.value[_loc5_].value / 100;
               }
               else
               {
                  $target[_loc5_] = $target[_loc5_ + "max"] * $item.value[_loc5_].value / 100;
               }
            }
            else if($debuf)
            {
               $target.valuex[_loc5_] -= $target[_loc5_] * $item.value[_loc5_].value / 100;
            }
            else
            {
               $target.valuex[_loc5_] += $target[_loc5_] * $item.value[_loc5_].value / 100;
            }
         }
         else if(_loc5_ == "hp" || _loc5_ == "mp")
         {
            if($debuf)
            {
               $target[_loc5_] = - $item.value[_loc5_].value;
            }
            else
            {
               $target[_loc5_] = $item.value[_loc5_].value;
            }
         }
         else if($debuf)
         {
            $target.valuex[_loc5_] -= $item.value[_loc5_].value;
         }
         else
         {
            $target.valuex[_loc5_] += $item.value[_loc5_].value;
         }
      }
      if($item.valuex != undefined)
      {
         for(_loc5_ in $item.valuex)
         {
            if($item.valuex[_loc5_].pc)
            {
               if($debuf)
               {
                  $target.valuex[_loc5_] -= $target[_loc5_] * $item.valuex[_loc5_].value / 100;
               }
               else
               {
                  $target.valuex[_loc5_] += $target[_loc5_] * $item.valuex[_loc5_].value / 100;
               }
            }
            else if($debuf)
            {
               $target.valuex[_loc5_] -= $item.valuex[_loc5_].value;
            }
            else
            {
               $target.valuex[_loc5_] += $item.valuex[_loc5_].value;
            }
         }
      }
      false;
   }
   function func()
   {
      for(var _loc2_ in this.DONEITEMLIST)
      {
         if(this.DONEITEMLIST[_loc2_].sec < this.DONEITEMLIST[_loc2_].time && !this.DONEITEMLIST[_loc2_].loop || this.DONEITEMLIST[_loc2_].loop)
         {
            if(this.DONEITEMLIST[_loc2_].sec % this.DONEITEMLIST[_loc2_].step == 0)
            {
               this.merge(this.DONEITEMLIST[_loc2_].target,this.DONEITEMLIST[_loc2_].item,false);
            }
            this.DONEITEMLIST[_loc2_].sec = this.DONEITEMLIST[_loc2_].sec + 1;
         }
         else
         {
            if(this.DONEITEMLIST[_loc2_].debuf)
            {
               this.merge(this.DONEITEMLIST[_loc2_].target,this.DONEITEMLIST[_loc2_].item,true);
            }
            delete this.DONEITEMLIST[_loc2_];
         }
      }
      for(_loc2_ in this.MYBAG)
      {
         if(this.MYBAG[_loc2_].cd != undefined && this.MYBAG[_loc2_].cd > 0)
         {
            this.MYBAG[_loc2_].cd--;
         }
      }
      false;
   }
}
