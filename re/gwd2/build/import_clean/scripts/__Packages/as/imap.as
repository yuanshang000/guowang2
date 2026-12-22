class as.imap
{
   var SITE = [0,0];
   var ALLLIST = {};
   function imap()
   {
      this.ALLLIST.map_0_0 = {name:"新手村",text:"每个新手的出生地",music:"VillageMp3",out:0,max:0,lv:0,empty:false,home:true,send:{item:[],lv:0,gold:as.ino.create(10),open:true},map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map0_center",scale:false},{id:"Map0_center",scale:true}],center_y:150,centerani:"Cloud_ani_A",centerani_y:-200,scene:[{id:"Map0_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map0_top",scale:false}],top_y:0,topani:null},rect:{left:35,right:1163,up:450,down:550},npc:[as.imap.npc("小厨师A"),as.imap.npc("练级狂"),as.imap.npc("娜娜"),as.imap.npc("飞艇管理员_0"),as.imap.npc("充值大反馈_0"),as.imap.npc("节日送礼包_0")],com:[],boss:[],barrier:[]};
      this.ALLLIST.map_0_1 = {name:"阳光沙滩",text:"美丽的海边，在这里可以找到小角龙练练身手",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:{item:[],lv:0,gold:as.ino.create(50),open:false},map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map1_center",scale:false}],center_y:100,centerani:"Cloud_ani_A",centerani_y:-100,scene:[{id:"Map1_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map1_top_0",scale:false},{id:"Map1_top_1",scale:false},{id:"Map1_top_2",scale:false},{id:"Map1_top_3",scale:false}],top_y:500,topani:null},rect:{left:35,right:1465,up:430,down:530},npc:[],com:[as.imap.monster("三角龙")],boss:[],cd:0,barrier:[]};
      this.ALLLIST.map_0_2 = {name:"阳光沙滩B",text:"无法传送",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map1_center",scale:false}],center_y:100,centerani:"Cloud_ani_A",centerani_y:-100,scene:[{id:"Map1_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map1_top_0",scale:false},{id:"Map1_top_1",scale:false},{id:"Map1_top_2",scale:false},{id:"Map1_top_3",scale:false}],top_y:500,topani:null},rect:{left:35,right:1465,up:430,down:530},npc:[],com:[as.imap.monster("大角龙")],boss:[],barrier:[]};
      this.ALLLIST.map_0_3 = {name:"宁静平原",text:"这里是山谷之内的平原区，草食性的大型动物雷头兽就喜欢待在这里",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:{item:[],lv:0,gold:as.ino.create(100),open:false},map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map9_center_1",scale:false},{id:"Map9_center_1",scale:true}],center_y:0,centerani:"Cloud_ani_A",centerani_y:0,scene:[{id:"Map9_scene_0",scale:false}],scene_y:180,sceneani:null,top:[{id:"Map9_top_0",scale:false},{id:"Map9_top_1",scale:true},{id:"Map9_top_2",scale:true}],top_y:400,topani:null},rect:{left:2,right:1500,up:176,down:330},npc:[as.imap.npc("卡鲁")],com:[as.imap.monster("蝠猴")],boss:[],barrier:[]};
      this.ALLLIST.map_0_4 = {name:"宁静平原B",text:"无法传送",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map9_center_0",scale:false},{id:"Map9_center_0",scale:true}],center_y:0,centerani:"Cloud_ani_A",centerani_y:0,scene:[{id:"Map9_scene_1",scale:false}],scene_y:220,sceneani:null,top:[{id:"Map9_top_0",scale:false},{id:"Map9_top_1",scale:true},{id:"Map9_top_2",scale:true}],top_y:400,topani:null},rect:{left:2,right:1500,up:160,down:300},npc:[],com:[as.imap.monster("飞跃兽")],boss:[],barrier:[]};
      this.ALLLIST.map_0_5 = {name:"可怕树林",text:"这是一片古老而又沧桑的树林，据说在这个树林里会遇到无比强大的闪雷兽，闪类兽可是哒哒大陆的地面百兽之王，想要挑战它一定要做好完全的保障！",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:{item:[],lv:0,gold:as.ino.create(150),open:false},map:{back:[],backani:null,center:[{id:"Map8_center_2",scale:false},{id:"Map8_center_2",scale:true}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map10_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map10_top_1",scale:false},{id:"Map10_top_0",scale:false},{id:"Map10_top_0",scale:true}],top_y:480,topani:null},rect:{left:2,right:1500,up:400,down:500},npc:[],com:[as.imap.monster("雷头兽")],boss:[],barrier:[]};
      this.ALLLIST.map_0_6 = {name:"可怕树林B",text:"无法传送",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[],backani:null,center:[{id:"Map8_center_2",scale:true},{id:"Map8_center_2",scale:false}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map10_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map10_top_1",scale:false},{id:"Map10_top_0",scale:false},{id:"Map10_top_0",scale:true}],top_y:480,topani:null},rect:{left:2,right:1500,up:400,down:500},npc:[],com:[as.imap.monster("伊卡兰")],boss:[],barrier:[]};
      this.ALLLIST.map_0_7 = {name:"可怕树林C",text:"无法传送",music:"AllBossBgmMp3",out:1,max:1,lv:0,empty:true,home:false,send:null,map:{back:[],backani:null,center:[{id:"Map8_center_2",scale:false},{id:"Map8_center_2",scale:true}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map10_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map10_top_1",scale:false},{id:"Map10_top_0",scale:false},{id:"Map10_top_0",scale:true}],top_y:480,topani:null},rect:{left:2,right:1500,up:400,down:500},npc:[as.imap.npc("死神魔界导师")],com:[],boss:[as.imap.monster("闪雷兽")],cd:0,barrier:[]};
      this.ALLLIST.map_0_8 = {name:"亚丁城",text:"哒哒大陆最繁华的城市，城镇里面有杂货商人，飞艇，锻造商人，道具商店和任务发布中心，是哒哒大陆练级待的最久的地方。",music:"CityMp3",out:0,max:0,lv:0,empty:false,home:true,send:{item:[],lv:0,gold:as.ino.create(1000),open:true},map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map0_center",scale:false},{id:"Map0_center",scale:true}],center_y:100,centerani:"Cloud_ani_A",centerani_y:-150,scene:[{id:"Mapx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapx_top_0",scale:false},{id:"Mapx_top_1",scale:false},{id:"Mapx_top_1",scale:true},{id:"Mapx_top_1",scale:false},{id:"Mapx_top_0",scale:false},{id:"Mapx_top_1",scale:false}],top_y:500,topani:null},rect:{left:2,right:1500,up:446,down:550},npc:[as.imap.npc("小厨师B"),as.imap.npc("小胖"),as.imap.npc("打宝狂"),as.imap.npc("老国王"),as.imap.npc("我的仓库"),as.imap.npc("锻造师"),as.imap.npc("飞艇管理员")],com:[],boss:[],barrier:[]};
      this.ALLLIST.map_0_9 = {name:"恐怖森林",text:"这个森林被哥布林占据着，里面是哥布林的地盘，很少人进去还能活着出来，别看这些家伙小，它们可不好惹，我劝你还是做好准备吧。",music:"BgmMp3_0",out:12,max:7,lv:9,empty:true,home:false,send:{item:[],lv:0,gold:as.ino.create(250),open:false},map:{back:[],backani:null,center:[{id:"Map8_center_0",scale:false},{id:"Map8_center_0",scale:true}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map8_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map8_top_0",scale:false},{id:"Map8_top_0",scale:true}],top_y:480,topani:null},rect:{left:2,right:1500,up:400,down:500},npc:[],com:[as.imap.monster("哥布林")],boss:[],barrier:[]};
      this.ALLLIST.map_0_10 = {name:"恐怖森林B",text:"无法传送",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[],backani:null,center:[{id:"Map8_center_1",scale:false},{id:"Map8_center_1",scale:true}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map8_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map8_top_0",scale:false},{id:"Map8_top_0",scale:true}],top_y:480,topani:null},rect:{left:2,right:1500,up:400,down:500},npc:[],com:[as.imap.monster("铁甲哥布林")],boss:[],barrier:[]};
      this.ALLLIST.map_0_11 = {name:"恐怖森林C",text:"无法传送",music:"AllBossBgmMp3",out:5,max:3,lv:0,empty:true,home:false,send:null,map:{back:[],backani:null,center:[{id:"Map8_center_2",scale:false},{id:"Map8_center_2",scale:true}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map8_scene_2",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map8_top_0",scale:false},{id:"Map8_top_0",scale:true}],top_y:480,topani:null},rect:{left:2,right:1500,up:400,down:500},npc:[],com:[as.imap.monster("哥布林"),as.imap.monster("铁甲哥布林")],boss:[as.imap.monster("哥布林酋长")],cd:0,barrier:[]};
      this.ALLLIST.map_0_12 = {name:"无人荒漠",text:"那是一片很少有人踏足的地方，有一群山羊人守护在那里，它们据说都是远古时期留下来的半神半兽的结合体，随着时间的变迁，它们已经变得非常凶猛，不允许任何生物进入它们的领域！",music:"BgmMp3_0",out:12,max:7,lv:11,empty:true,home:false,send:{item:[],lv:0,gold:as.ino.create(300),open:false},map:{back:[{id:"Map6_back",scale:false}],backani:null,center:[{id:"Map5_center_0",scale:false},{id:"Map5_center_0",scale:true}],center_y:100,centerani:"Cloud_ani_C",centerani_y:-80,scene:[{id:"Map5_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map5_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:380,down:500},npc:[as.imap.npc("游侠西斯")],com:[as.imap.monster("山羊人")],boss:[],barrier:[]};
      this.ALLLIST.map_0_13 = {name:"无人荒漠B",text:"无法传送！",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map6_back",scale:false}],backani:null,center:[{id:"Map5_center_1",scale:false},{id:"Map5_center_1",scale:true}],center_y:100,centerani:"Cloud_ani_C",centerani_y:-80,scene:[{id:"Map5_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map5_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:380,down:500},npc:[],com:[as.imap.monster("铁羊人")],boss:[],barrier:[]};
      this.ALLLIST.map_0_14 = {name:"无人荒漠C",text:"无法传送！",music:"AllBossBgmMp3",out:5,max:3,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map6_back",scale:false}],backani:null,center:[{id:"Map5_center_2",scale:false},{id:"Map5_center_2",scale:true}],center_y:100,centerani:"Cloud_ani_C",centerani_y:-80,scene:[{id:"Map5_scene_2",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map5_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:380,down:500},npc:[],com:[as.imap.monster("战羊人")],boss:[as.imap.monster("火焰鱼人")],cd:0,barrier:[]};
      this.ALLLIST.map_0_15 = {name:"死寂沙漠",text:"从未有人到达过那里，即使有勇者想去挑战也会在前面的荒漠被山羊人干掉，目前没人知道那里有什么，传说中那里存在比山羊人更",music:"BgmMp3_0",out:12,max:7,lv:14,empty:true,home:false,send:{item:[],lv:0,gold:as.ino.create(350),open:false},map:{back:[{id:"Map6_back",scale:false}],backani:null,center:[{id:"Map5_center_2",scale:false},{id:"Map5_center_2",scale:true}],center_y:50,centerani:"Cloud_ani_C",centerani_y:-100,scene:[{id:"Map6_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map6_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:360,down:500},npc:[],com:[as.imap.monster("银白人马")],boss:[],barrier:[]};
      this.ALLLIST.map_0_16 = {name:"死寂沙漠B",text:"无法传送！",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map6_back",scale:false}],backani:null,center:[{id:"Map5_center_2",scale:false},{id:"Map5_center_2",scale:true}],center_y:50,centerani:"Cloud_ani_C",centerani_y:-100,scene:[{id:"Map6_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map6_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:360,down:500},npc:[],com:[as.imap.monster("红岩人马")],boss:[],barrier:[]};
      this.ALLLIST.map_0_17 = {name:"死寂沙漠C",text:"无法传送！",music:"AllBossBgmMp3",out:5,max:3,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map6_back",scale:false}],backani:null,center:[{id:"Map5_center_2",scale:false},{id:"Map5_center_2",scale:true}],center_y:50,centerani:"Cloud_ani_C",centerani_y:-100,scene:[{id:"Map6_scene_2",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map6_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:360,down:500},npc:[],com:[as.imap.monster("银白人马"),as.imap.monster("红岩人马")],boss:[as.imap.monster("黑暗人马")],cd:0,barrier:[]};
      this.ALLLIST.map_0_18 = {name:"寒冷雪地",text:"极寒之地，寒风刺骨，每当月圆，野兽必出，这里穿梭着收到诅咒的人类，它们早已化为兽形，它们拥有尖利的爪牙，任何被它们击中都逃不了一死！",music:"BgmMp3_0",out:12,max:7,lv:19,empty:true,home:false,send:{item:[],lv:0,gold:as.ino.create(400),open:false},map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map4_center_0",scale:false}],center_y:100,centerani:null,centerani_y:0,scene:[{id:"Map4_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map4_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:350,down:493},npc:[],com:[as.imap.monster("狼人")],boss:[],barrier:[]};
      this.ALLLIST.map_0_19 = {name:"寒冷雪地B",text:"不可传送",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map4_center_0",scale:false}],center_y:100,centerani:null,centerani_y:0,scene:[{id:"Map4_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map4_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:350,down:493},npc:[],com:[as.imap.monster("变异狼人")],boss:[],barrier:[]};
      this.ALLLIST.map_0_20 = {name:"寒冷雪地C",text:"不可传送",music:"AllBossBgmMp3",out:5,max:3,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map4_center_0",scale:false}],center_y:100,centerani:null,centerani_y:0,scene:[{id:"Map4_scene_2",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map4_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:350,down:493},npc:[],com:[as.imap.monster("狼人战士")],boss:[as.imap.monster("狼人统领")],cd:0,barrier:[]};
      this.ALLLIST.map_0_21 = {name:"无尽雪山",text:"我在祖父的书上看到说曾经城里有一个美丽的姑娘在出嫁的时候被抓了，后来再也没有找到，过了好久有一伙探险队登陆雪山进行探险，他们突然发现雪山里有一个雪人，而这个雪人的身上就穿着以前被抓走的姑娘的衣服......",music:"BgmMp3_0",out:12,max:7,lv:24,empty:true,home:false,send:{item:[],lv:0,gold:as.ino.create(450),open:false},map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map4_center_0",scale:false}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map3_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map4_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:370,down:450},npc:[as.imap.npc("夏露露")],com:[as.imap.monster("雪人")],boss:[],barrier:[]};
      this.ALLLIST.map_0_22 = {name:"无尽雪山B",text:"不可传送",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map4_center_0",scale:false}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map3_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map4_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:370,down:450},npc:[],com:[as.imap.monster("雪怪")],boss:[],barrier:[]};
      this.ALLLIST.map_0_23 = {name:"无尽雪山C",text:"不可传送",music:"AllBossBgmMp3",out:5,max:3,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Map4_center_0",scale:false}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map3_scene_2",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map4_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:370,down:450},npc:[],com:[as.imap.monster("雪人"),as.imap.monster("雪怪")],boss:[as.imap.monster("雪巨兽")],cd:0,barrier:[]};
      this.ALLLIST.map_0_24 = {name:"死亡沼泽",text:"你竟然帮我们开启了飞向死亡沼泽的飞行点，你太了不起了，不过死亡沼泽那里到处都充满着海妖，要想办法清理一下！",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:{item:[],lv:29,gold:as.ino.create(500),open:false},map:{back:[{id:"Map0_back1",scale:false}],backani:null,center:[{id:"Map2_center_0",scale:false}],center_y:200,centerani:"Cloud_ani_B",centerani_y:-200,scene:[{id:"Map2_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map2_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:415,down:520},npc:[],com:[as.imap.monster("海妖卫士")],boss:[],barrier:[]};
      this.ALLLIST.map_0_25 = {name:"死亡沼泽B",text:"不可传送",music:"BgmMp3_0",out:12,max:7,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map0_back1",scale:false}],backani:null,center:[{id:"Map2_center_0",scale:false}],center_y:200,centerani:"Cloud_ani_B",centerani_y:-200,scene:[{id:"Map2_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map2_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:415,down:520},npc:[],com:[as.imap.monster("海妖猎手")],boss:[],barrier:[]};
      this.ALLLIST.map_0_26 = {name:"死亡沼泽C",text:"不可传送",music:"AllBossBgmMp3",out:5,max:3,lv:0,empty:true,home:false,send:null,map:{back:[{id:"Map0_back1",scale:false}],backani:null,center:[{id:"Map2_center_0",scale:false}],center_y:200,centerani:"Cloud_ani_B",centerani_y:-200,scene:[{id:"Map2_scene_2",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map2_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:415,down:520},npc:[],com:[as.imap.monster("海妖女王")],boss:[as.imap.monster("牛巨怪")],cd:0,barrier:[]};
      this.ALLLIST.map_0_27 = {name:"魔王矿洞",text:"不可进入，不可进入，危险，危险！",music:["MofengjieMp3_0","DongxuebgMp3","BigBossbgMp3"],out:1,max:1,lv:39,empty:false,home:false,send:null,map:{back:[{id:"Map7_back",scale:false}],backani:null,center:[{id:"Map7_center_0",scale:false}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map7_scene_0",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map7_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:380,down:480},npc:[as.imap.npc("商人")],com:[as.imap.monster("魔封解")],boss:[],barrier:[]};
      this.ALLLIST.map_0_28 = {name:"魔王矿洞",text:"不可进入，不可进入，危险，危险！",music:["MofengjieMp3_1","DongxuebgMp3","BigBossBgmMp3"],out:1,max:1,lv:0,empty:true,lock:true,home:false,send:{item:[{id:"飞艇票",max:1}],lv:0,gold:as.ino.create(550),open:false},map:{back:[{id:"Map7_back",scale:false}],backani:null,center:[{id:"Map7_center_0",scale:false}],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Map7_scene_1",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map7_top_0",scale:false}],top_y:0,topani:null},rect:{left:2,right:1500,up:380,down:480},npc:[as.imap.npc("传送门_0")],com:[],boss:[as.imap.monster("巨岩魔王")],cd:0,barrier:[]};
      this.ALLLIST.map_1_0 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("三角龙_0"),as.imap.monster("大角龙_0")],boss:[],barrier:[]};
      this.ALLLIST.map_1_1 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("蝠猴_0"),as.imap.monster("飞跃兽_0")],boss:[],barrier:[]};
      this.ALLLIST.map_1_2 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("雷头兽_0"),as.imap.monster("伊卡兰_0")],boss:[],barrier:[]};
      this.ALLLIST.map_1_3 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("哥布林_0"),as.imap.monster("铁甲哥布林_0")],boss:[],barrier:[]};
      this.ALLLIST.map_1_4 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("山羊人_0"),as.imap.monster("铁羊人_0"),as.imap.monster("战羊人_0")],boss:[],barrier:[]};
      this.ALLLIST.map_1_5 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("银白人马_0"),as.imap.monster("红岩人马_0")],boss:[],barrier:[]};
      this.ALLLIST.map_1_6 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("狼人_0"),as.imap.monster("变异狼人_0"),as.imap.monster("狼人战士_0")],boss:[],barrier:[]};
      this.ALLLIST.map_1_7 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("雪人_0"),as.imap.monster("雪怪_0")],boss:[],barrier:[]};
      this.ALLLIST.map_1_8 = {name:"练级圣地",text:"练级圣地",music:"BgmMp3_0",out:1000,max:10,lv:0,empty:false,lock:true,home:false,send:null,map:{back:[{id:"Map0_back",scale:false}],backani:null,center:[{id:"Mapxx_center",scale:false},{id:"Mapxx_center",scale:true}],center_y:-220,centerani:"Cloud_ani_A",centerani_y:200,scene:[{id:"Mapxx_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Mapxx_top",scale:false},{id:"Mapxx_top",scale:false}],top_y:500,topani:null},rect:{left:20,right:1800,up:400,down:550},npc:[as.imap.npc("传送门")],com:[as.imap.monster("海妖卫士_0"),as.imap.monster("海妖猎手_0"),as.imap.monster("海妖女王_0")],boss:[],barrier:[]};
      this.ALLLIST.map_2_0 = {name:"打宝副本",text:"三角龙家族里最威力的大哥，平常不喜欢在野外，如今在地下城里专门等候像你这样的冒险家的出现，因为它很饿.....\n\n霸王角龙掉落：金钱，中型治疗药剂，中型魔法药剂，红宝石，黄宝石，蓝宝石，晶矿，钻石，幸运石，青竹篓，小可爱翅，冰晶之灵，死神队长，娜娜的护身符，飞艇票",music:"BgmMp3_0",out:999,max:10,lv:0,empty:false,lock:true,home:false,send:null,cd:0,cdmax:5400,map:{back:[],backani:null,center:[],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Mapxxx_scene",scale:false}],scene_y:0,sceneani:null,top:[],top_y:0,topani:null},rect:{left:20,right:1480,up:380,down:550},npc:[as.imap.npc("传送门_0")],com:[as.imap.monster("欠扁的GM")],boss:[],barrier:[]};
      this.ALLLIST.map_2_1 = {name:"打宝副本",text:"在海妖的世界里最受到敬重的并不是它们的女王，而是巫师，巫师可以占卜未来命运，并且它们可以利用远古魔法，不容小瞧！\n\n海妖巫后掉落：金钱，中型治疗药剂，中型魔法药剂，红宝石，黄宝石，蓝宝石，晶矿，钻石，幸运石，金骨蝠翅，蝴蝶仙翅，浮云之灵，假面一护，斩月，玩偶熊装，娜娜的护身符，飞艇票",music:"BgmMp3_0",out:1,max:1,lv:0,empty:false,lock:true,home:false,send:null,cd:0,cdmax:5400,map:{back:[],backani:null,center:[],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Mapxxx_scene",scale:false}],scene_y:0,sceneani:null,top:[],top_y:0,topani:null},rect:{left:20,right:1480,up:380,down:550},npc:[as.imap.npc("传送门_0")],com:[],boss:[as.imap.monster("海妖巫后")],barrier:[]};
      this.ALLLIST.map_2_2 = {name:"打宝副本",text:"全身钢筋铁甲，拥有无比锋利的尖牙俐齿，挥手即破的钢爪，令人胆颤心惊的邪恶，这就是传说中的金刚狼，据说至今为止，没有人可以战胜它！\n\n金刚狼掉落：金钱，中型治疗药剂，助熔剂，锻造铁，中型魔法药剂，红宝石，黄宝石，蓝宝石，晶矿，钻石，幸运石，少年佐助，卡卡西，斑，玩偶鸡装，黑色羽翼，骷髅之灵，娜娜的护身符，飞艇票",music:"BgmMp3_0",out:1,max:1,lv:0,empty:false,lock:true,home:false,send:null,cd:0,cdmax:5400,map:{back:[],backani:null,center:[],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Mapxxx_scene",scale:false}],scene_y:0,sceneani:null,top:[],top_y:0,topani:null},rect:{left:20,right:1480,up:380,down:550},npc:[as.imap.npc("传送门_0")],com:[as.imap.monster("冰狼"),as.imap.monster("火狼")],boss:[as.imap.monster("金刚狼")],barrier:[]};
      this.ALLLIST.map_2_3 = {name:"打宝副本",text:"轰隆隆，哥布林上层家族的发言人，哥布林法师骑着它那凶猛的坐骑来临了，小心它的攻击啊！\n\n哥布林法师掉落：金钱，中型治疗药剂，助熔剂，锻造铁，中型魔法药剂，红宝石，黄宝石，蓝宝石，晶矿，钻石，幸运石，娜娜的护身符，飞艇票，自来也，大蛇佐助，白色羽翼，蓝炎之灵",music:"BgmMp3_0",out:1,max:1,lv:0,empty:false,lock:true,home:false,send:null,cd:0,cdmax:5400,map:{back:[],backani:null,center:[],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Mapxxx_scene",scale:false}],scene_y:0,sceneani:null,top:[],top_y:0,topani:null},rect:{left:20,right:1480,up:380,down:550},npc:[as.imap.npc("传送门_0")],com:[],boss:[as.imap.monster("哥布林法师")],barrier:[]};
      this.ALLLIST.map_2_4 = {name:"打宝副本",text:"还记得你寻找那雪人神话的时候所遇到的雪人们吗？我们的探险队昨日在雪山中捕获到一只前所未有的雪魔，我们帮它穿起了盔甲，要是你有信心的话不妨去战胜一下试试。\n\n霸王雪魔掉落：金钱，中型治疗药剂，助熔剂，锻造铁，中型魔法药剂，红宝石，黄宝石，蓝宝石，晶矿，钻石，幸运石，娜娜的护身符，飞艇票，蓝炎之灵，骷髅之灵，浮云之灵，冰晶之灵，寓言之子鸣人，我爱罗，沙之葫，超现代钢甲翅",music:"BgmMp3_0",out:1,max:1,lv:0,empty:false,lock:true,home:false,send:null,cd:0,cdmax:5400,map:{back:[],backani:null,center:[],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Mapxxx_scene",scale:false}],scene_y:0,sceneani:null,top:[],top_y:0,topani:null},rect:{left:20,right:1480,up:380,down:550},npc:[as.imap.npc("传送门_0")],com:[],boss:[as.imap.monster("霸王雪魔")],barrier:[]};
      this.ALLLIST.map_2_5 = {name:"节日大掉宝",text:"哟哟哟！过节啦，过节当然要吃月饼，快来我这里，我这里不但可以掉月饼还可以掉变身卡片，让你变个身吃着月饼，多爽啊！",music:"BgmMp3_0",out:2,max:2,lv:60,empty:false,lock:true,home:false,send:null,cd:0,cdmax:5400,map:{back:[],backani:null,center:[],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Mapxxx_scene",scale:false}],scene_y:0,sceneani:null,top:[],top_y:0,topani:null},rect:{left:20,right:1480,up:380,down:550},npc:[as.imap.npc("传送门_0")],com:[],boss:[as.imap.monster("魅魔"),as.imap.monster("火龙")],barrier:[]};
      this.ALLLIST.map_2_50 = {name:"日常打钱副本",text:"是不是没钱了？我最了解你了，怎么样，去参加一次打钱活动吧，这个活动每天只能参加一次哦，每次我会放1万只招财兽给你打，它们掉落的钱都不一样的哦，看你一次能赚多少钱",music:"BgmMp3_0",out:1000,max:10,lv:60,empty:false,lock:true,home:false,send:null,cd:0,cdmax:5400,map:{back:[],backani:null,center:[],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Mapxxx_scene",scale:false}],scene_y:0,sceneani:null,top:[],top_y:0,topani:null},rect:{left:20,right:1480,up:380,down:550},npc:[as.imap.npc("传送门_0")],com:[as.imap.monster("宝兔"),as.imap.monster("钱狼")],boss:[],barrier:[]};
      this.ALLLIST.map_2_51 = {name:"每日虐一虐GM",text:"偷偷的告诉你，我无意中发现了一个地方，这个地方和我们的这个世界不太一样，听说是管理我们这个世界秩序的GM之家，我的法力有限，每天只能送你去一次，你去看看那里有什么好宝贝不",music:"BgmMp3_0",out:1000,max:10,lv:60,empty:false,lock:true,home:false,send:null,cd:0,cdmax:5400,map:{back:[],backani:null,center:[],center_y:0,centerani:null,centerani_y:0,scene:[{id:"Mapxxx_scene",scale:false}],scene_y:0,sceneani:null,top:[],top_y:0,topani:null},rect:{left:20,right:1480,up:380,down:550},npc:[as.imap.npc("传送门_0")],com:[],boss:[as.imap.monster("欠扁的GM")],barrier:[]};
      this.mapaddx();
   }
   function mapaddx()
   {
      this.ALLLIST.map_3_0 = {name:"魔界入口",text:"连接哒哒大陆和魔界往来的港口城市，这里有杂货商，驯兽师，仓库，魔船管理员和魔界导师。",music:"MojieMp3",out:0,max:0,lv:0,empty:false,home:true,send:{item:[],lv:59,gold:as.ino.create(10000),open:true},map:{back:[{id:"Map12_back",scale:false}],backani:null,center:[{id:"Map12_center",scale:false}],center_y:180,centerani:"Cloud_ani_D",centerani_y:-80,centerani_z:0,scene:[{id:"Map12_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map12_top",scale:false},{id:"Map12_top",scale:true}],top_y:500,topani:null},rect:{left:26,right:2020,up:470,down:550},npc:[as.imap.npc("杂货商"),as.imap.npc("充值大反馈"),as.imap.npc("魔界导师"),as.imap.npc("节日送礼包"),as.imap.npc("仓库管理员"),as.imap.npc("魔船管理员"),as.imap.npc("驯兽师")],com:[],boss:[],barrier:[]};
      this.ALLLIST.map_3_1 = {name:"巫毒之岛",text:"绿色的毒物笼罩着整片大陆，几乎没有人能够在这个岛上多待几秒钟，这里到处都是恐怖的杀人魔蝎，它们不但有剧毒的尾巴竟然还会使用人类的兵器，好可怕！",music:"MojieBgmp3",out:14,max:8,lv:55,empty:true,send:{item:[],lv:59,gold:as.ino.create(2000),open:false},map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map13_center",scale:false},{id:"Map13_center",scale:true}],center_y:100,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map13_scene_0",scale:false}],scene_y:106,sceneani:null,top:[{id:"Map13_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:270,down:460},npc:[],com:[as.imap.monster("魔蝎兵")],boss:[],barrier:[]};
      this.ALLLIST.map_3_2 = {name:"巫毒之岛B",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map13_center",scale:false},{id:"Map13_center",scale:true}],center_y:100,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map13_scene_1",scale:false}],scene_y:106,sceneani:null,top:[{id:"Map13_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:270,down:450},npc:[],com:[as.imap.monster("魔蝎卫士")],boss:[],barrier:[]};
      this.ALLLIST.map_3_3 = {name:"巫毒之岛C",text:"",music:"MojieBossMp3",out:10,max:5,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map13_center",scale:false},{id:"Map13_center",scale:true}],center_y:100,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map13_scene_0",scale:false}],scene_y:106,sceneani:null,top:[{id:"Map13_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:270,down:460},npc:[],com:[as.imap.monster("魔蝎兵"),as.imap.monster("魔蝎卫士")],boss:[as.imap.monster("魔蝎队长")],barrier:[]};
      this.ALLLIST.map_3_4 = {name:"骷髅之岛",text:"远古的统治者和法师们在一次突发事件后被一个神秘力量牵涉到这里，并且在这里全部莫名死去，而这些死后的法师们的骸骨靠着强大的魔力活了起来，这些骸骨组成的军队好像在守护着什么东西",music:"MojieBgmp3",out:14,max:8,lv:59,empty:true,send:{item:[],lv:59,gold:as.ino.create(1000),open:false},map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map11_center",scale:false},{id:"Map11_center",scale:true}],center_y:220,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map11_scene_1",scale:false}],scene_y:189,sceneani:null,top:[{id:"Map11_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:230,down:370},npc:[],com:[as.imap.monster("恶灵术士")],boss:[],barrier:[]};
      this.ALLLIST.map_3_5 = {name:"骷髅之岛B",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map11_center",scale:false},{id:"Map11_center",scale:true}],center_y:180,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map11_scene_0",scale:false}],scene_y:83,sceneani:null,top:[{id:"Map11_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:320,down:480},npc:[],com:[as.imap.monster("恶灵法师")],boss:[],barrier:[]};
      this.ALLLIST.map_3_6 = {name:"骷髅之岛C",text:"",music:"MojieBossMp3",out:10,max:5,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map11_center",scale:false},{id:"Map11_center",scale:true}],center_y:220,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map11_scene_1",scale:false}],scene_y:189,sceneani:null,top:[{id:"Map11_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:230,down:370},npc:[],com:[as.imap.monster("恶灵术士"),as.imap.monster("恶灵术士")],boss:[as.imap.monster("恶灵法王")],barrier:[]};
      this.ALLLIST.map_3_7 = {name:"波斯废墟",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:{item:[],lv:62,gold:as.ino.create(2000),open:false},map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map14_center",scale:false}],center_y:220,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map14_scene",scale:false}],scene_y:189,sceneani:null,top:[{id:"Map14_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:220,down:370},npc:[],com:[as.imap.monster("僵尸")],boss:[],barrier:[]};
      this.ALLLIST.map_3_8 = {name:"波斯废墟B",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:true}],backani:null,center:[{id:"Map14_center",scale:true}],center_y:220,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map14_scene",scale:true}],scene_y:189,sceneani:null,top:[{id:"Map14_top",scale:true}],top_y:0,topani:null},rect:{left:20,right:1480,up:220,down:370},npc:[],com:[as.imap.monster("僵尸屠夫")],boss:[],barrier:[]};
      this.ALLLIST.map_3_9 = {name:"波斯废墟C",text:"",music:"MojieBossMp3",out:10,max:5,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map14_center",scale:false}],center_y:220,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map14_scene",scale:false}],scene_y:189,sceneani:null,top:[{id:"Map14_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:220,down:370},npc:[],com:[as.imap.monster("僵尸"),as.imap.monster("僵尸屠夫")],boss:[as.imap.monster("僵尸队长")],barrier:[]};
      this.ALLLIST.map_3_10 = {name:"龙骨遗迹",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:{item:[],lv:65,gold:as.ino.create(2000),open:false},map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map15_center",scale:false}],center_y:160,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map15_scene",scale:false}],scene_y:120,sceneani:null,top:[{id:"Map15_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:290,down:430},npc:[],com:[as.imap.monster("小恶魔")],boss:[],barrier:[]};
      this.ALLLIST.map_3_11 = {name:"龙骨遗迹B",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map15_center",scale:true}],center_y:160,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map15_scene",scale:true}],scene_y:120,sceneani:null,top:[{id:"Map15_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:290,down:430},npc:[],com:[as.imap.monster("恶魔")],boss:[],barrier:[]};
      this.ALLLIST.map_3_12 = {name:"龙骨遗迹C",text:"",music:"MojieBossMp3",out:10,max:5,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:null,center:[{id:"Map15_center",scale:false}],center_y:160,centerani:"Cloud_ani_E",centerani_y:-80,centerani_z:0,scene:[{id:"Map15_scene",scale:false}],scene_y:120,sceneani:null,top:[{id:"Map15_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:290,down:430},npc:[],com:[as.imap.monster("小恶魔"),as.imap.monster("恶魔")],boss:[as.imap.monster("恶魔骑士")],barrier:[]};
      this.ALLLIST.map_3_13 = {name:"地狱之城",text:"魔界最繁华的城市，里面不断有杂货商，仓库等还有魔界锻造师，宠物转生师等，这里NPC能力和哒哒大陆的不太一样，但是效果会更好",music:"MojieMp3",out:0,max:0,lv:0,empty:false,home:true,send:{item:[],lv:59,gold:as.ino.create(10000),open:false},map:{back:[{id:"Map12_back",scale:false}],backani:null,center:[{id:"Map16_center",scale:false}],center_y:120,centerani:"Cloud_ani_D",centerani_y:-80,centerani_z:0,scene:[{id:"Map16_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map16_top",scale:false},{id:"Map16_top",scale:false}],top_y:420,topani:null},rect:{left:26,right:2020,up:400,down:550},npc:[as.imap.npc("杂货商xx"),as.imap.npc("魔界锻造师"),as.imap.npc("勇者队长"),as.imap.npc("宠物转生师"),as.imap.npc("仓库管理员x"),as.imap.npc("魔船管理员x"),as.imap.npc("中级驯兽师")],com:[],boss:[],barrier:[]};
      this.ALLLIST.map_3_14 = {name:"魔幻森林",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:{item:[],lv:68,gold:as.ino.create(3000),open:false},map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map17_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map17_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map17_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:350,down:550},npc:[],com:[as.imap.monster("黑暗骑士A")],boss:[],barrier:[]};
      this.ALLLIST.map_3_15 = {name:"魔幻森林B",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:true}],backani:"Cloud_ani_E",center:[{id:"Map17_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map17_scene",scale:true}],scene_y:0,sceneani:null,top:[{id:"Map17_top",scale:true}],top_y:0,topani:null},rect:{left:20,right:1480,up:350,down:550},npc:[],com:[as.imap.monster("黑暗骑士B")],boss:[],barrier:[]};
      this.ALLLIST.map_3_16 = {name:"魔幻森林C",text:"",music:"MojieBossMp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map17_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map17_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map17_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:350,down:550},npc:[],com:[as.imap.monster("黑暗骑士A"),as.imap.monster("黑暗骑士B")],boss:[as.imap.monster("黑暗骑士队长")],barrier:[]};
      this.ALLLIST.map_3_17 = {name:"埃及荒漠",text:"",music:"MojieBgmp3",out:14,max:8,lv:70,empty:true,send:{item:[],lv:70,gold:as.ino.create(3000),open:false},map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map18_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map18_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map18_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:340,down:550},npc:[as.imap.npc("练级狂_0")],com:[as.imap.monster("蓝火羊人")],boss:[],barrier:[]};
      this.ALLLIST.map_3_18 = {name:"埃及荒漠B",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map18_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map18_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map18_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:340,down:550},npc:[],com:[as.imap.monster("黄火羊人")],boss:[],barrier:[]};
      this.ALLLIST.map_3_19 = {name:"埃及荒漠C",text:"",music:"MojieBossMp3",out:10,max:5,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map18_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map18_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map18_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:340,down:550},npc:[],com:[as.imap.monster("蓝火羊人"),as.imap.monster("黄火羊人")],boss:[as.imap.monster("羊人将军")],barrier:[]};
      this.ALLLIST.map_3_20 = {name:"千年冰窟",text:"",music:"MojieBgmp3",out:14,max:8,lv:80,empty:true,send:{item:[],lv:80,gold:as.ino.create(3000),open:false},map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map19_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map19_scene",scale:false}],scene_y:70,sceneani:null,top:[{id:"Map19_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:320,down:480},npc:[],com:[as.imap.monster("寒冰魅魔")],boss:[],barrier:[]};
      this.ALLLIST.map_3_21 = {name:"千年冰窟B",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map19_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map19_scene",scale:false}],scene_y:70,sceneani:null,top:[{id:"Map19_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:320,down:480},npc:[],com:[as.imap.monster("火热魅魔")],boss:[],barrier:[]};
      this.ALLLIST.map_3_22 = {name:"千年冰窟C",text:"",music:"MojieBossMp3",out:10,max:5,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map19_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map19_scene",scale:false}],scene_y:70,sceneani:null,top:[{id:"Map19_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:320,down:480},npc:[],com:[as.imap.monster("寒冰魅魔"),as.imap.monster("火热魅魔")],boss:[as.imap.monster("恶魔魅魔")],barrier:[]};
      this.ALLLIST.map_3_23 = {name:"火龙乐园",text:"",music:"MojieBgmp3",out:14,max:8,lv:90,empty:true,send:{item:[],lv:90,gold:as.ino.create(3000),open:false},map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map20_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map20_scene",scale:false}],scene_y:300,sceneani:null,top:[{id:"Map20_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:90,down:250},npc:[],com:[as.imap.monster("翡翠龙")],boss:[],barrier:[]};
      this.ALLLIST.map_3_24 = {name:"火龙乐园B",text:"",music:"MojieBgmp3",out:14,max:8,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map20_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map20_scene",scale:false}],scene_y:300,sceneani:null,top:[{id:"Map20_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:90,down:250},npc:[],com:[as.imap.monster("红龙")],boss:[],barrier:[]};
      this.ALLLIST.map_3_25 = {name:"火龙乐园C",text:"",music:"MojieBossMp3",out:10,max:5,lv:0,empty:true,send:null,map:{back:[{id:"Map11_back",scale:false}],backani:"Cloud_ani_E",center:[{id:"Map20_center",scale:false}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map20_scene",scale:false}],scene_y:300,sceneani:null,top:[{id:"Map20_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:90,down:250},npc:[],com:[as.imap.monster("翡翠龙"),as.imap.monster("红龙")],boss:[as.imap.monster("黄金蓝龙")],barrier:[]};
      this.ALLLIST.map_3_26 = {name:"魔鬼殿堂",text:"",music:"DongxuebgMp3",out:1,max:1,lv:90,empty:true,send:{item:[],lv:90,gold:as.ino.create(3000),open:false},map:{back:[],backani:null,center:[{id:"Map21_center",scale:false},{id:"Map21_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map21_scene",scale:false}],scene_y:243,sceneani:null,top:[{id:"Map21_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:150,down:310},npc:[as.imap.npc("武器发光师"),as.imap.npc("翅膀发光师")],com:[],boss:[],barrier:[]};
      this.ALLLIST.map_3_27 = {name:"魔鬼殿堂门口",text:"",music:"MojieBossMp3",out:1,max:1,lv:90,empty:true,send:null,map:{back:[],backani:null,center:[{id:"Map21_center",scale:false},{id:"Map21_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map21_scene",scale:false}],scene_y:243,sceneani:null,top:[{id:"Map21_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:150,down:310},npc:[],com:[],boss:[as.imap.monster("魔鬼霸王角龙")],barrier:[]};
      this.ALLLIST.map_3_28 = {name:"魔鬼殿堂前厅",text:"",music:"MojieBossMp3",out:1,max:1,lv:0,empty:true,send:null,map:{back:[],backani:null,center:[{id:"Map21_center",scale:false},{id:"Map21_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map21_scene",scale:false}],scene_y:243,sceneani:null,top:[{id:"Map21_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:150,down:310},npc:[],com:[],boss:[as.imap.monster("魔鬼海妖巫后")],barrier:[]};
      this.ALLLIST.map_3_29 = {name:"魔鬼殿堂中庭",text:"",music:"MojieBossMp3",out:1,max:1,lv:0,empty:true,send:null,map:{back:[],backani:null,center:[{id:"Map21_center",scale:false},{id:"Map21_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map21_scene",scale:false}],scene_y:243,sceneani:null,top:[{id:"Map21_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:150,down:310},npc:[],com:[as.imap.monster("冰狼X"),as.imap.monster("火狼X")],boss:[as.imap.monster("魔鬼金刚狼")],barrier:[]};
      this.ALLLIST.map_3_30 = {name:"魔鬼殿堂祭坛",text:"",music:"MojieBossMp3",out:1,max:1,lv:0,empty:true,send:null,map:{back:[],backani:null,center:[{id:"Map21_center",scale:false},{id:"Map21_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map21_scene",scale:false}],scene_y:243,sceneani:null,top:[{id:"Map21_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:150,down:310},npc:[],com:[],boss:[as.imap.monster("魔鬼哥布林法师")],barrier:[]};
      this.ALLLIST.map_3_31 = {name:"魔鬼殿堂殿前",text:"",music:"MojieBossMp3",out:1,max:1,lv:0,empty:true,send:null,map:{back:[],backani:null,center:[{id:"Map21_center",scale:false},{id:"Map21_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map21_scene",scale:false}],scene_y:243,sceneani:null,top:[{id:"Map21_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:150,down:310},npc:[],com:[],boss:[as.imap.monster("魔鬼霸王雪魔")],barrier:[]};
      this.ALLLIST.map_3_32 = {name:"恶鬼炎魔唤",text:"",music:["DongxuebgMp3","Boss_2nd_x"],out:1,max:1,lv:99,empty:false,send:null,map:{back:[],backani:null,center:[{id:"Map21_center",scale:false},{id:"Map21_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map21_scene",scale:false}],scene_y:243,sceneani:null,top:[{id:"Map21_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:150,down:310},npc:[],com:[as.imap.monster("恶鬼炎魔唤")],boss:[],barrier:[]};
      this.ALLLIST.map_3_33 = {name:"魔界恶魔沉睡地",text:"",music:"BigBoss2ndBGM",out:1,max:1,lv:0,empty:true,lock:true,send:null,map:{back:[],backani:null,center:[{id:"Map21_center",scale:false},{id:"Map21_center",scale:true}],center_y:0,centerani:null,centerani_y:0,centerani_z:0,scene:[{id:"Map22_scene",scale:false}],scene_y:0,sceneani:null,top:[{id:"Map21_top",scale:false}],top_y:0,topani:null},rect:{left:20,right:1480,up:400,down:560},npc:[as.imap.npc("传送门_1")],com:[],boss:[as.imap.monster("恶鬼炎魔")],barrier:[]};
   }
   function get x()
   {
      return this.SITE[0];
   }
   function set x($x)
   {
      this.SITE[0] = $x;
   }
   function get y()
   {
      return this.SITE[1];
   }
   function set y($y)
   {
      this.SITE[1] = $y;
   }
   function §get§($id)
   {
      return $id != "all" ? this.ALLLIST[$id] : this.ALLLIST;
   }
   function create($vertical, $row)
   {
      var _loc3_ = new Array();
      var _loc2_ = 0;
      var _loc1_ = 0;
      _loc2_ = 0;
      while(_loc2_ < $row)
      {
         _loc3_[_loc2_] = new Array();
         _loc1_ = 0;
         while(_loc1_ < $vertical)
         {
            _loc3_[_loc2_][_loc1_] = {up:false,down:false,left:false,right:false};
            if(_loc2_ > 0 && _loc2_ < $row - 1 && _loc1_ > 0 && _loc1_ < $vertical - 1)
            {
               if(!_loc3_[_loc2_][_loc1_].up)
               {
                  if(Math.random() * 9 < 3)
                  {
                     _loc3_[_loc2_][_loc1_].up = true;
                     _loc3_[_loc2_ - 1][_loc1_].down = true;
                  }
               }
               if(!_loc3_[_loc2_][_loc1_].down)
               {
                  if(Math.random() * 9 < 3)
                  {
                     _loc3_[_loc2_][_loc1_].down = true;
                     _loc3_[_loc2_ + 1][_loc1_].up = true;
                  }
               }
               if(!_loc3_[_loc2_][_loc1_].left)
               {
                  if(Math.random() * 9 < 3)
                  {
                     _loc3_[_loc2_][_loc1_].left = true;
                     _loc3_[_loc2_][_loc1_ - 1].right = true;
                  }
               }
               if(!_loc3_[_loc2_][_loc1_].right)
               {
                  if(Math.random() * 9 < 3)
                  {
                     _loc3_[_loc2_][_loc1_].right = true;
                     _loc3_[_loc2_][_loc1_ + 1].left = true;
                  }
               }
            }
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      false;
      false;
      return _loc3_;
   }
   function copyfill($bitmapdata, $width, $height)
   {
      var _loc3_ = new flash.display.BitmapData($width,$height);
      var _loc4_ = Math.ceil($width / $bitmapdata.width);
      var _loc1_ = 0;
      while(_loc1_ < _loc4_)
      {
         _loc3_.copyPixels($bitmapdata,new flash.geom.Rectangle(0,0,$bitmapdata.width,$bitmapdata.height),new flash.geom.Point(_loc1_ * $bitmapdata.width,0));
         _loc1_ = _loc1_ + 1;
      }
      false;
      false;
      return _loc3_;
   }
   function getsend($y)
   {
      var _loc3_ = new Array();
      var _loc2_ = undefined;
      var _loc4_ = !isNaN($y) ? $y : 0;
      for(var _loc5_ in this.ALLLIST)
      {
         if(_loc5_.indexOf("map_" + _loc4_) > -1 && this.ALLLIST[_loc5_].send.open)
         {
            _loc2_ = _loc5_.toString().split("_");
            _loc3_.push({id:_loc5_,x:_loc2_[2],y:_loc2_[1]});
         }
      }
      if(_loc4_ > 3)
      {
         _loc3_.push({id:"map_3_0",x:0,y:3});
      }
      if(_loc4_ > 0 && this.x == 0)
      {
         _loc3_.push({id:"map_0_8",x:8,y:0});
      }
      false;
      false;
      return _loc3_;
   }
   function gethome()
   {
      var _loc5_ = new Array();
      var _loc3_ = undefined;
      for(var _loc8_ in this.ALLLIST)
      {
         if(_loc8_.indexOf("map_" + this.SITE[1]) > -1 && this.ALLLIST[_loc8_].been && this.ALLLIST[_loc8_].home && this.ALLLIST[_loc8_].send.open)
         {
            _loc3_ = _loc8_.toString().split("_");
            _loc5_.push({id:_loc8_,x:_loc3_[2],y:_loc3_[1]});
            false;
            break;
         }
      }
      _loc5_.sort();
      if(_loc5_.length == 0)
      {
         if(this.SITE[1] == _global.oldmapy)
         {
            this.SITE[1] = 0;
         }
         else
         {
            this.SITE[1] = _global.oldmapy;
         }
         _loc5_ = this.gethome();
      }
      return _loc5_;
   }
   function send($id)
   {
      var _loc1_ = new Object();
      _loc1_.传送点 = {item:[{id:"飞艇票",max:1}],lv:0,gold:as.ino.create(9),open:true};
      return $id != "all" ? _loc1_[$id] : _loc1_;
   }
   function obstacle($id)
   {
      var _loc1_ = new Object();
      _loc1_.第一个障碍 = {load:"",type:"",x:0,y:0,lose:[{name:"物品0",pc:10}]};
      return $id != "all" ? _loc1_[$id] : _loc1_;
   }
   static function monster($id)
   {
      var _loc2_ = new Object();
      var _loc1_ = new String();
      _loc1_ = "三角龙";
      _loc2_[_loc1_] = {name:"三角龙",lv:0,scale:0,exp:10,lose:[{name:"金钱5",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"便便",pc:20},{name:"动物头骨",pc:5},{name:"练习剑",pc:5},{name:"猎户手套",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "大角龙";
      _loc2_[_loc1_] = {name:"大角龙",lv:2,scale:0,exp:15,lose:[{name:"金钱5",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"便便",pc:20},{name:"动物头骨",pc:5},{name:"新兵肩甲",pc:5},{name:"猎户皮靴",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "蝠猴";
      _loc2_[_loc1_] = {name:"蝠猴",lv:4,scale:0,exp:20,lose:[{name:"金钱10",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"便便",pc:5},{name:"动物头骨",pc:5},{name:"新兵披风",pc:5},{name:"猎户发型",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "飞跃兽";
      _loc2_[_loc1_] = {name:"飞跃兽",lv:6,scale:0,exp:25,lose:[{name:"金钱10",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"便便",pc:5},{name:"动物头骨",pc:5},{name:"勇士手套",pc:5},{name:"猎户肩甲",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "雷头兽";
      _loc2_[_loc1_] = {name:"雷头兽",lv:8,scale:0,exp:30,lose:[{name:"金钱10",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"便便",pc:5},{name:"动物头骨",pc:5},{name:"黑铁剑",pc:5},{name:"勇士皮靴",pc:5},{name:"猎户皮甲",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "伊卡兰";
      _loc2_[_loc1_] = {name:"伊卡兰",lv:10,scale:0,exp:35,lose:[{name:"金钱10",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"便便",pc:5},{name:"动物头骨",pc:5},{name:"勇士发型",pc:5},{name:"勇士护肩",pc:5},{name:"白银弓",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "闪雷兽";
      _loc2_[_loc1_] = {name:"闪雷兽",lv:20,scale:30,exp:5000,lose:[{name:"金钱100",pc:100},{name:"小型治疗药剂",pc:100},{name:"小型魔法药剂",pc:100},{name:"便便",pc:20},{name:"动物头骨",pc:20},{name:"勇士之衣",pc:30},{name:"勇士披风",pc:30},{name:"青钢剑",pc:30},{name:"星座手套",pc:30}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:1000,pc:false}}};
      _loc1_ = "哥布林";
      _loc2_[_loc1_] = {name:"哥布林",lv:14,scale:0,exp:40,lose:[{name:"金钱20",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"红宝石",pc:7},{name:"铁戒指",pc:5},{name:"石料",pc:10},{name:"星座皮靴",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "铁甲哥布林";
      _loc2_[_loc1_] = {name:"铁甲哥布林",lv:16,scale:0,exp:50,lose:[{name:"金钱20",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"红宝石",pc:7},{name:"铁项链",pc:1},{name:"石料",pc:10},{name:"星座发型",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "哥布林酋长";
      _loc2_[_loc1_] = {name:"哥布林酋长",lv:30,scale:0,exp:200,lose:[{name:"金钱200",pc:100},{name:"小型治疗药剂",pc:100},{name:"小型魔法药剂",pc:100},{name:"助融剂",pc:20},{name:"锻造铁",pc:20},{name:"红宝石",pc:100},{name:"红莲武士手套",pc:30},{name:"黄铜剑",pc:30},{name:"石料",pc:20},{name:"星座护肩",pc:30}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:3000,pc:false}}};
      _loc1_ = "山羊人";
      _loc2_[_loc1_] = {name:"山羊人",lv:20,scale:0,exp:60,lose:[{name:"金钱30",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"红宝石",pc:10},{name:"红莲武士鞋",pc:5},{name:"木料",pc:10},{name:"星座之衣",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "铁羊人";
      _loc2_[_loc1_] = {name:"铁羊人",lv:22,scale:0,exp:70,lose:[{name:"金钱30",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"红宝石",pc:10},{name:"红莲武士头",pc:5},{name:"木料",pc:10},{name:"青翅弓",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "战羊人";
      _loc2_[_loc1_] = {name:"战羊人",lv:24,scale:0,exp:80,lose:[{name:"金钱30",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"红宝石",pc:10},{name:"红莲武士肩",pc:5},{name:"木料",pc:10},{name:"水仙手套",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "火焰鱼人";
      _loc2_[_loc1_] = {name:"火焰鱼人",lv:41,scale:0,exp:400,lose:[{name:"金钱300",pc:100},{name:"小型治疗药剂",pc:100},{name:"小型魔法药剂",pc:100},{name:"助融剂",pc:100},{name:"锻造铁",pc:100},{name:"红宝石",pc:100},{name:"武士刀",pc:30},{name:"红莲武士衣",pc:30},{name:"石料",pc:20},{name:"魔",pc:100},{name:"水仙鞋",pc:30}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:120000,pc:false}}};
      _loc1_ = "银白人马";
      _loc2_[_loc1_] = {name:"银白人马",lv:28,scale:0,exp:100,lose:[{name:"金钱40",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"蓝宝石",pc:7},{name:"铜戒指",pc:5},{name:"麻绳",pc:10},{name:"水仙头",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "红岩人马";
      _loc2_[_loc1_] = {name:"红岩人马",lv:30,scale:0,exp:110,lose:[{name:"金钱40",pc:50},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"蓝宝石",pc:7},{name:"铜项链",pc:5},{name:"麻绳",pc:10},{name:"水仙肩",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "黑暗人马";
      _loc2_[_loc1_] = {name:"黑暗人马",lv:57,scale:0,exp:5000,lose:[{name:"金钱400",pc:100},{name:"小型治疗药剂",pc:100},{name:"小型魔法药剂",pc:100},{name:"助融剂",pc:100},{name:"锻造铁",pc:100},{name:"蓝宝石",pc:100},{name:"红莲武士披风",pc:30},{name:"麻绳",pc:100},{name:"水仙衣",pc:30}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:7000,pc:false}}};
      _loc1_ = "狼人";
      _loc2_[_loc1_] = {name:"狼人",lv:39,scale:0,exp:150,lose:[{name:"金钱50",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"黄宝石",pc:5},{name:"杰克牛仔手套",pc:5},{name:"动物毛皮",pc:3},{name:"精金弓",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "变异狼人";
      _loc2_[_loc1_] = {name:"变异狼人",lv:41,scale:0,exp:120,lose:[{name:"金钱50",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"黄宝石",pc:5},{name:"杰克牛仔鞋",pc:5},{name:"动物毛皮",pc:3},{name:"印弟安手套",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "狼人战士";
      _loc2_[_loc1_] = {name:"狼人战士",lv:43,scale:0,exp:130,lose:[{name:"金钱50",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"黄宝石",pc:5},{name:"杰克牛仔头",pc:5},{name:"动物毛皮",pc:3},{name:"印弟安鞋",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "狼人统领";
      _loc2_[_loc1_] = {name:"狼人统领",lv:65,scale:0,exp:700,lose:[{name:"金钱500",pc:100},{name:"中型治疗药剂",pc:100},{name:"中型魔法药剂",pc:100},{name:"助融剂",pc:100},{name:"锻造铁",pc:100},{name:"黄宝石",pc:100},{name:"杰克牛仔肩",pc:30},{name:"钢戒指",pc:30},{name:"钢项链",pc:30},{name:"镶金剑",pc:30},{name:"封",pc:100},{name:"印弟安头",pc:30},{name:"印弟安肩",pc:30}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:140000,pc:false}}};
      _loc1_ = "雪人";
      _loc2_[_loc1_] = {name:"雪人",lv:47,scale:0,exp:140,lose:[{name:"金钱60",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"晶矿",pc:3},{name:"杰克牛仔衣",pc:5},{name:"黄铜",pc:10},{name:"印弟安衣",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "雪怪";
      _loc2_[_loc1_] = {name:"雪怪",lv:49,scale:0,exp:150,lose:[{name:"金钱60",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"晶矿",pc:3},{name:"杰克牛仔披风",pc:5},{name:"黄铜",pc:10},{name:"精金弓",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "雪巨兽";
      _loc2_[_loc1_] = {name:"雪巨兽",lv:76,scale:0,exp:10000,lose:[{name:"金钱600",pc:100},{name:"中型治疗药剂",pc:100},{name:"中型魔法药剂",pc:100},{name:"助融剂",pc:100},{name:"锻造铁",pc:100},{name:"晶矿",pc:100},{name:"大骑士手套",pc:30},{name:"大骑士护脚",pc:30},{name:"猎魔剑",pc:30},{name:"雅典娜手套",pc:30}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:60000,pc:false}}};
      _loc1_ = "海妖卫士";
      _loc2_[_loc1_] = {name:"海妖卫士",lv:53,scale:0,exp:160,lose:[{name:"金钱70",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"钻石",pc:1},{name:"大骑士头盔",pc:5},{name:"布匹",pc:10},{name:"雅典娜护脚",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "海妖猎手";
      _loc2_[_loc1_] = {name:"海妖猎手",lv:55,scale:0,exp:170,lose:[{name:"金钱70",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"钻石",pc:1},{name:"大骑士铠肩",pc:5},{name:"布匹",pc:10},{name:"雅典娜头盔",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "海妖女王";
      _loc2_[_loc1_] = {name:"海妖女王",lv:57,scale:0,exp:180,lose:[{name:"金钱70",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"钻石",pc:1},{name:"银戒指",pc:5},{name:"布匹",pc:10},{name:"雅典娜铠肩",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "牛巨怪";
      _loc2_[_loc1_] = {name:"牛巨怪",lv:79,scale:0,exp:15000,lose:[{name:"金钱700",pc:100},{name:"中型治疗药剂",pc:100},{name:"中型魔法药剂",pc:100},{name:"助融剂",pc:100},{name:"锻造铁",pc:100},{name:"钻石",pc:100},{name:"大骑士披风",pc:30},{name:"大骑士剑",pc:30},{name:"银项链",pc:30},{name:"解",pc:100},{name:"雅典娜盔甲",pc:30},{name:"雅典娜弓",pc:30}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:180000,pc:false}}};
      _loc1_ = "魔封解";
      _loc2_[_loc1_] = {name:"魔封解",lv:0,scale:0,exp:0,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{}};
      _loc1_ = "巨岩魔王";
      _loc2_[_loc1_] = {name:"巨岩魔王",lv:85,scale:0,exp:30000,lose:[{name:"金钱1000",pc:5},{name:"大型治疗药剂5",pc:5},{name:"大型魔法药剂5",pc:5},{name:"十字架10",pc:5},{name:"助融剂5",pc:1},{name:"锻造铁5",pc:1},{name:"红宝石5",pc:20},{name:"黄宝石5",pc:20},{name:"蓝宝石5",pc:20},{name:"钻石5",pc:20},{name:"晶矿5",pc:20},{name:"金项链",pc:5},{name:"金戒指",pc:5},{name:"火龙刀",pc:5},{name:"飞艇票",pc:5},{name:"幸运石",pc:1},{name:"霸王弓",pc:1},{name:"大骑士盔甲",pc:1},{name:"恶魔猎人手套",pc:5},{name:"恶魔猎人鞋",pc:5},{name:"恶魔猎人头盔",pc:5},{name:"恶魔猎人肩",pc:5},{name:"恶魔猎人盔甲",pc:5},{name:"恶魔猎人翅膀",pc:20},{name:"恶魔猎人项链",pc:20},{name:"恶魔猎人之戒",pc:80},{name:"魔王刀",pc:5},{name:"霸王手套",pc:20},{name:"霸王鞋",pc:20},{name:"霸王头盔",pc:20},{name:"霸王肩",pc:20},{name:"霸王盔甲",pc:20},{name:"霸王弓",pc:20}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:30},value:{hp:{value:300000,pc:false}}};
      _loc1_ = "霸王角龙";
      _loc2_[_loc1_] = {name:"霸王角龙",lv:50,scale:0,exp:500,lose:[{name:"金钱500",pc:100},{name:"中型治疗药剂",pc:50},{name:"中型魔法药剂",pc:50},{name:"红宝石5",pc:20},{name:"黄宝石5",pc:20},{name:"蓝宝石5",pc:20},{name:"晶矿",pc:15},{name:"钻石",pc:10},{name:"幸运石",pc:10},{name:"青竹篓",pc:15},{name:"小可爱翅",pc:11},{name:"冰晶之灵",pc:5},{name:"死神队长",pc:5},{name:"娜娜的护身符",pc:3},{name:"飞艇票",pc:25}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:100000,pc:false}}};
      _loc1_ = "海妖巫后";
      _loc2_[_loc1_] = {name:"海妖巫后",lv:60,scale:0,exp:500,lose:[{name:"金钱500",pc:100},{name:"中型治疗药剂",pc:50},{name:"中型魔法药剂",pc:50},{name:"红宝石5",pc:20},{name:"黄宝石5",pc:20},{name:"蓝宝石5",pc:20},{name:"晶矿",pc:15},{name:"钻石",pc:10},{name:"幸运石",pc:10},{name:"金骨蝠翅",pc:11},{name:"蝴蝶仙翅",pc:11},{name:"浮云之灵",pc:5},{name:"假面一护",pc:11},{name:"斩月",pc:11},{name:"玩偶熊装",pc:11},{name:"娜娜的护身符",pc:3},{name:"飞艇票",pc:25}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:200000,pc:false}}};
      _loc1_ = "冰狼";
      _loc2_[_loc1_] = {name:"冰狼",lv:59,scale:0,exp:500,lose:[{name:"金钱100",pc:80}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "火狼";
      _loc2_[_loc1_] = {name:"火狼",lv:59,scale:0,exp:500,lose:[{name:"金钱100",pc:80}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "金刚狼";
      _loc2_[_loc1_] = {name:"金刚狼",lv:70,scale:0,exp:500,lose:[{name:"金钱500",pc:100},{name:"中型治疗药剂",pc:50},{name:"中型魔法药剂",pc:50},{name:"助融剂5",pc:50},{name:"锻造铁5",pc:50},{name:"红宝石5",pc:20},{name:"黄宝石5",pc:20},{name:"蓝宝石5",pc:20},{name:"晶矿",pc:15},{name:"钻石",pc:10},{name:"幸运石",pc:10},{name:"黑色羽翼",pc:11},{name:"斑",pc:11},{name:"骷髅之灵",pc:11},{name:"卡卡西",pc:11},{name:"少年佐助",pc:10},{name:"玩偶鸡装",pc:10},{name:"娜娜的护身符",pc:3},{name:"飞艇票",pc:25}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:300000,pc:false}}};
      _loc1_ = "哥布林法师";
      _loc2_[_loc1_] = {name:"哥布林法师",lv:79,scale:0,exp:500,lose:[{name:"金钱500",pc:100},{name:"中型治疗药剂",pc:50},{name:"中型魔法药剂",pc:50},{name:"助融剂5",pc:50},{name:"锻造铁5",pc:50},{name:"红宝石5",pc:20},{name:"黄宝石5",pc:20},{name:"蓝宝石5",pc:20},{name:"晶矿",pc:15},{name:"钻石",pc:10},{name:"幸运石",pc:5},{name:"白色羽翼",pc:10},{name:"蓝炎之灵",pc:5},{name:"自来也",pc:10},{name:"大蛇佐助",pc:10},{name:"娜娜的护身符",pc:3},{name:"飞艇票",pc:25}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:400000,pc:false}}};
      _loc1_ = "霸王雪魔";
      _loc2_[_loc1_] = {name:"霸王雪魔",lv:89,scale:0,exp:500,lose:[{name:"金钱500",pc:100},{name:"中型治疗药剂",pc:50},{name:"中型魔法药剂",pc:50},{name:"助融剂5",pc:50},{name:"锻造铁5",pc:50},{name:"红宝石5",pc:20},{name:"黄宝石5",pc:20},{name:"蓝宝石5",pc:20},{name:"晶矿",pc:15},{name:"钻石",pc:10},{name:"幸运石",pc:10},{name:"超现代钢甲翅",pc:10},{name:"蓝炎之灵",pc:5},{name:"冰晶之灵",pc:5},{name:"沙之葫",pc:10},{name:"骷髅之灵",pc:5},{name:"我爱罗",pc:10},{name:"寓言之子鸣人",pc:10},{name:"浮云之灵",pc:5},{name:"娜娜的护身符",pc:3},{name:"飞艇票",pc:25}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:500000,pc:false}}};
      _loc1_ = "魅魔";
      _loc2_[_loc1_] = {name:"魅魔",lv:100,scale:0,exp:2500,lose:[{name:"金钱1400",pc:50},{name:"中型治疗药剂",pc:10},{name:"中型魔法药剂",pc:10},{name:"助融剂",pc:10},{name:"锻造铁",pc:10},{name:"月饼",pc:30},{name:"三角龙变身卡",pc:10},{name:"大角龙变身卡",pc:10},{name:"蝠猴变身卡",pc:10},{name:"飞跃兽变身卡",pc:10},{name:"雷头兽变身卡",pc:10},{name:"伊卡兰变身卡",pc:10},{name:"闪雷兽变身卡",pc:10},{name:"哥布林变身卡",pc:10},{name:"哥布林酋长变身卡",pc:10},{name:"山羊人变身卡",pc:10},{name:"铁羊人变身卡",pc:10}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:900000,pc:false}}};
      _loc1_ = "火龙";
      _loc2_[_loc1_] = {name:"火龙",lv:105,scale:0,exp:2600,lose:[{name:"金钱1500",pc:50},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"助融剂",pc:5},{name:"锻造铁",pc:5},{name:"月饼",pc:30},{name:"战羊人变身卡",pc:10},{name:"狼人变身卡",pc:10},{name:"变异狼人变身卡",pc:10},{name:"狼人战士变身卡",pc:10},{name:"海妖卫士变身卡",pc:10},{name:"海妖猎手变身卡",pc:10},{name:"海妖女王变身卡",pc:10},{name:"银白人马变身卡",pc:10},{name:"红岩人马变身卡",pc:10},{name:"黑暗人马变身卡",pc:10},{name:"雪人变身卡",pc:10},{name:"雪怪变身卡",pc:10},{name:"雪巨兽变身卡",pc:10}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:1000000,pc:false}}};
      _loc1_ = "魔鬼霸王角龙";
      _loc2_[_loc1_] = {name:"魔鬼霸王角龙",lv:90,scale:0,exp:1000,lose:[{name:"金钱500",pc:100},{name:"恶鬼炎魔唤(恶)",pc:100}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{hp:{value:600000,pc:false}}};
      _loc1_ = "魔鬼海妖巫后";
      _loc2_[_loc1_] = {name:"魔鬼海妖巫后",lv:90,scale:0,exp:1000,lose:[{name:"金钱500",pc:100},{name:"恶鬼炎魔唤(鬼)",pc:100}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{hp:{value:600000,pc:false}}};
      _loc1_ = "冰狼X";
      _loc2_[_loc1_] = {name:"冰狼X",lv:80,scale:0,exp:1000,lose:[{name:"金钱500",pc:80}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "火狼X";
      _loc2_[_loc1_] = {name:"火狼X",lv:80,scale:0,exp:1000,lose:[{name:"金钱500",pc:80}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "魔鬼金刚狼";
      _loc2_[_loc1_] = {name:"魔鬼金刚狼",lv:90,scale:0,exp:1000,lose:[{name:"金钱500",pc:100},{name:"恶鬼炎魔唤(炎)",pc:100}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{hp:{value:600000,pc:false}}};
      _loc1_ = "魔鬼哥布林法师";
      _loc2_[_loc1_] = {name:"魔鬼哥布林法师",lv:90,scale:0,exp:1000,lose:[{name:"金钱500",pc:100},{name:"恶鬼炎魔唤(魔)",pc:100}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{hp:{value:600000,pc:false}}};
      _loc1_ = "魔鬼霸王雪魔";
      _loc2_[_loc1_] = {name:"魔鬼霸王雪魔",lv:90,scale:0,exp:1000,lose:[{name:"金钱500",pc:100},{name:"恶鬼炎魔唤(唤)",pc:100}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{hp:{value:600000,pc:false}}};
      as.imap.monsterx(_loc2_);
      false;
      return $id != "all" ? _loc2_[$id] : _loc2_;
   }
   static function monsterx($list)
   {
      var _loc2_ = $list;
      var _loc1_ = undefined;
      _loc1_ = "魔蝎兵";
      _loc2_[_loc1_] = {name:"魔蝎兵",lv:60,scale:0,exp:200,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱140",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"暗黑狮王手套",pc:5},{name:"暗黑鹰王手套",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "魔蝎卫士";
      _loc2_[_loc1_] = {name:"魔蝎卫士",lv:63,scale:0,exp:220,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱140",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"暗黑狮王鞋",pc:5},{name:"暗黑鹰王鞋",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "魔蝎队长";
      _loc2_[_loc1_] = {name:"魔蝎队长",lv:83,scale:0,exp:10000,lose:[{name:"钻石5",pc:10},{name:"晶矿5",pc:10},{name:"黄宝石5",pc:10},{name:"蓝宝石5",pc:10},{name:"金钱800",pc:100},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"暗黑狮王头盔",pc:15},{name:"暗黑鹰王头盔",pc:15}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:5},value:{hp:{value:300000,pc:false}}};
      _loc1_ = "恶灵术士";
      _loc2_[_loc1_] = {name:"恶灵术士",lv:66,scale:0,exp:240,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱140",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"暗黑狮王肩",pc:5},{name:"暗黑鹰王肩",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "恶灵法师";
      _loc2_[_loc1_] = {name:"恶灵法师",lv:69,scale:0,exp:260,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱140",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"暗黑狮王盔甲",pc:5},{name:"暗黑鹰王盔甲",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "恶灵法王";
      _loc2_[_loc1_] = {name:"恶灵法王",lv:85,scale:0,exp:20000,lose:[{name:"金钱900",pc:100},{name:"钻石5",pc:10},{name:"晶矿5",pc:10},{name:"黄宝石5",pc:10},{name:"蓝宝石5",pc:10},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"狮王刀",pc:15},{name:"鹰王弓",pc:15},{name:"暗黑之翅",pc:15},{name:"科多兽坐骑",pc:15}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:300000,pc:false}}};
      _loc1_ = "僵尸";
      _loc2_[_loc1_] = {name:"僵尸",lv:74,scale:0,exp:280,lose:[{name:"金钱100",pc:50},{name:"中型治疗药剂",pc:11},{name:"中型魔法药剂",pc:11},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"钻石",pc:15},{name:"黄宝石",pc:15},{name:"蓝宝石",pc:15}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "僵尸屠夫";
      _loc2_[_loc1_] = {name:"僵尸屠夫",lv:77,scale:0,exp:300,lose:[{name:"金钱100",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:25},{name:"锻造铁",pc:25},{name:"晶矿",pc:25},{name:"黄宝石",pc:25},{name:"蓝宝石",pc:15}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "僵尸队长";
      _loc2_[_loc1_] = {name:"僵尸队长",lv:87,scale:0,exp:21000,lose:[{name:"金钱1000",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:25},{name:"锻造铁",pc:25},{name:"钻石",pc:21},{name:"紫晶项链",pc:15},{name:"紫晶之戒",pc:15}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:400000,pc:false}}};
      _loc1_ = "小恶魔";
      _loc2_[_loc1_] = {name:"小恶魔",lv:80,scale:0,exp:320,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱140",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"紫龙手套",pc:3},{name:"紫蛟手套",pc:3}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "恶魔";
      _loc2_[_loc1_] = {name:"恶魔",lv:83,scale:0,exp:340,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱140",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"紫龙鞋子",pc:3},{name:"紫蛟鞋子",pc:3}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "恶魔骑士";
      _loc2_[_loc1_] = {name:"恶魔骑士",lv:89,scale:0,exp:22000,lose:[{name:"金钱1100",pc:50},{name:"钻石5",pc:10},{name:"晶矿5",pc:10},{name:"黄宝石5",pc:10},{name:"蓝宝石5",pc:10},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"紫龙头盔",pc:10},{name:"紫蛟头盔",pc:12}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:500000,pc:false}}};
      _loc1_ = "黑暗骑士A";
      _loc2_[_loc1_] = {name:"黑暗骑士A",lv:86,scale:0,exp:360,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱140",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"紫龙肩膀",pc:3},{name:"紫蛟肩膀",pc:3}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "黑暗骑士B";
      _loc2_[_loc1_] = {name:"黑暗骑士B",lv:89,scale:0,exp:380,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱140",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"紫龙盔甲",pc:3},{name:"紫蛟盔甲",pc:3}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{}};
      _loc1_ = "黑暗骑士队长";
      _loc2_[_loc1_] = {name:"黑暗骑士队长",lv:90,scale:0,exp:23000,lose:[{name:"金钱1200",pc:50},{name:"钻石5",pc:10},{name:"晶矿5",pc:10},{name:"黄宝石5",pc:10},{name:"蓝宝石5",pc:10},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"紫龙刀",pc:12},{name:"紫蛟弓",pc:12},{name:"卡鲁鸭坐骑",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:700000,pc:false}}};
      _loc1_ = "蓝火羊人";
      _loc2_[_loc1_] = {name:"蓝火羊人",lv:92,scale:0,exp:400,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱300",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"土龙手套",pc:1},{name:"土蛟手套",pc:1}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:10000,pc:false}}};
      _loc1_ = "黄火羊人";
      _loc2_[_loc1_] = {name:"黄火羊人",lv:95,scale:0,exp:420,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱300",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"土龙鞋子",pc:11},{name:"土蛟鞋子",pc:1}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:20000,pc:false}}};
      _loc1_ = "羊人将军";
      _loc2_[_loc1_] = {name:"羊人将军",lv:95,scale:0,exp:24000,lose:[{name:"金钱3000",pc:50},{name:"钻石5",pc:10},{name:"晶矿5",pc:10},{name:"黄宝石5",pc:10},{name:"蓝宝石5",pc:10},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"土龙头盔",pc:5},{name:"土蛟头盔",pc:5},{name:"卡鲁鸭坐骑",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:800000,pc:false}}};
      _loc1_ = "寒冰魅魔";
      _loc2_[_loc1_] = {name:"寒冰魅魔",lv:98,scale:0,exp:1440,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱300",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"土龙项链",pc:1}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:30000,pc:false}}};
      _loc1_ = "火热魅魔";
      _loc2_[_loc1_] = {name:"火热魅魔",lv:101,scale:0,exp:1040,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱300",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"土龙戒指",pc:1}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:40000,pc:false}}};
      _loc1_ = "恶魔魅魔";
      _loc2_[_loc1_] = {name:"恶魔魅魔",lv:100,scale:0,exp:25000,lose:[{name:"金钱3000",pc:50},{name:"钻石5",pc:10},{name:"晶矿5",pc:10},{name:"黄宝石5",pc:10},{name:"蓝宝石5",pc:10},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"魅魔的护身符",pc:5},{name:"卡鲁鸭坐骑",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:900000,pc:false}}};
      _loc1_ = "翡翠龙";
      _loc2_[_loc1_] = {name:"翡翠龙",lv:104,scale:0,exp:480,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱300",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"土龙肩膀",pc:1},{name:"土蛟肩膀",pc:1}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:50000,pc:false}}};
      _loc1_ = "红龙";
      _loc2_[_loc1_] = {name:"红龙",lv:110,scale:0,exp:3000,lose:[{name:"钻石",pc:10},{name:"晶矿",pc:10},{name:"黄宝石",pc:10},{name:"蓝宝石",pc:10},{name:"金钱300",pc:50},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"土龙盔甲",pc:1},{name:"土蛟盔甲",pc:1}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:60000,pc:false}}};
      _loc1_ = "黄金蓝龙";
      _loc2_[_loc1_] = {name:"黄金蓝龙",lv:105,scale:0,exp:60000,lose:[{name:"金钱3000",pc:50},{name:"钻石5",pc:10},{name:"晶矿5",pc:10},{name:"黄宝石5",pc:10},{name:"蓝宝石5",pc:10},{name:"中型治疗药剂",pc:21},{name:"中型魔法药剂",pc:21},{name:"助融剂",pc:15},{name:"锻造铁",pc:15},{name:"土龙剑",pc:5},{name:"土蛟弓",pc:5},{name:"土龙之翼",pc:5},{name:"卡鲁鸭坐骑",pc:5}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:1000000,pc:false}}};
      _loc1_ = "恶鬼炎魔唤";
      _loc2_[_loc1_] = {name:"恶鬼炎魔唤",lv:0,scale:0,exp:0,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{}};
      _loc1_ = "恶鬼炎魔";
      _loc2_[_loc1_] = {name:"恶鬼炎魔",lv:130,scale:0,exp:3000,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:1500000,pc:false}}};
      _loc1_ = "真恶鬼炎魔";
      _loc2_[_loc1_] = {name:"真恶鬼炎魔",lv:150,scale:0,exp:3000,lose:[{name:"金钱15000",pc:5},{name:"大型治疗药剂",pc:1},{name:"大型魔法药剂",pc:1},{name:"中型治疗药剂",pc:1},{name:"中型魔法药剂",pc:1},{name:"小型治疗药剂",pc:1},{name:"小型魔法药剂",pc:1},{name:"钻石5",pc:10},{name:"红宝石",pc:5},{name:"黄宝石",pc:5},{name:"蓝宝石",pc:5},{name:"晶矿",pc:5},{name:"助溶剂",pc:1},{name:"锻造铁",pc:1},{name:"幸运石",pc:5},{name:"寒铁头盔",pc:5},{name:"寒铁盔甲",pc:5},{name:"寒铁手套",pc:5},{name:"寒铁鞋子",pc:5},{name:"寒铁肩膀",pc:5},{name:"寒铁哀伤",pc:5},{name:"火热哀伤",pc:5},{name:"坚甲哀伤",pc:5},{name:"神秘哀伤",pc:5},{name:"黑妖头盔",pc:5},{name:"黑妖盔甲",pc:5},{name:"黑妖手套",pc:5},{name:"黑妖鞋子",pc:5},{name:"黑妖肩膀",pc:5},{name:"黑妖弓",pc:10},{name:"火热妖弓",pc:5},{name:"坚甲妖弓",pc:5},{name:"神秘妖弓",pc:5},{name:"白色染料",pc:5},{name:"橙色染料",pc:5},{name:"粉色染料",pc:5},{name:"红色染料",pc:5},{name:"金色染料",pc:1},{name:"蓝色染料",pc:5},{name:"绿色染料",pc:10},{name:"紫色染料",pc:10},{name:"防御宝石",pc:10},{name:"恢复宝石",pc:10},{name:"魔法宝石",pc:10},{name:"神气宝石",pc:10},{name:"生命宝石",pc:10},{name:"天界掉落的护身符",pc:50},{name:"寒铁之翼",pc:30},{name:"火热之翼",pc:30},{name:"坚甲之翼",pc:30},{name:"神秘之翼",pc:30},{name:"土龙剑",pc:5},{name:"土蛟弓",pc:5},{name:"土龙头盔",pc:5},{name:"土蛟头盔",pc:5},{name:"生命戒指",pc:10},{name:"魔法戒指",pc:10},{name:"炎魔戒指",pc:30},{name:"防御戒指",pc:10},{name:"生命戒指",pc:10},{name:"魔法戒指",pc:10},{name:"防御戒指",pc:10},{name:"生命项链",pc:10},{name:"魔法项链",pc:10},{name:"炎魔项链",pc:30},{name:"防御项链",pc:10},{name:"生命项链",pc:10},{name:"魔法项链",pc:10},{name:"防御项链",pc:10},{name:"土龙头盔",pc:5},{name:"土龙盔甲",pc:5},{name:"土龙鞋子",pc:5},{name:"土龙手套",pc:5},{name:"土龙肩膀",pc:5},{name:"土蛟头盔",pc:5},{name:"土蛟盔甲",pc:5},{name:"土蛟鞋子",pc:5},{name:"土蛟手套",pc:5},{name:"土蛟肩膀",pc:5},{name:"玩偶鸡装",pc:1},{name:"玩偶熊装",pc:1},{name:"卡卡西",pc:1},{name:"死神队长",pc:1},{name:"假面一护",pc:1},{name:"少年佐助",pc:1},{name:"斑",pc:1},{name:"大蛇佐助",pc:5},{name:"寓言之子鸣人",pc:5},{name:"我爱罗",pc:1},{name:"坚甲之翼",pc:30},{name:"金钱10000",pc:1},{name:"金钱5000",pc:1},{name:"恶灵肩膀",pc:30},{name:"恶灵手套",pc:30},{name:"恶灵盔甲",pc:30},{name:"恶灵头盔",pc:30},{name:"恶灵鞋子",pc:30},{name:"恶灵巨剑",pc:30},{name:"炎鬼肩膀",pc:30},{name:"炎鬼手套",pc:30},{name:"炎鬼盔甲",pc:30},{name:"炎鬼头盔",pc:30},{name:"炎鬼鞋子",pc:30},{name:"炎鬼之弓",pc:50},{name:"恶灵之翼",pc:50}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:3},value:{hp:{value:3000000,pc:false}}};
      _loc1_ = "钱狼";
      _loc2_[_loc1_] = {name:"钱狼",lv:0,scale:0,exp:0,lose:[{name:"金钱100",pc:100}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{}};
      _loc1_ = "宝兔";
      _loc2_[_loc1_] = {name:"宝兔",lv:0,scale:0,exp:0,lose:[{name:"金钱50",pc:100}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{}};
      _loc1_ = "欠扁的GM";
      _loc2_[_loc1_] = {name:"欠扁的GM",lv:1,scale:0,exp:0,lose:[{name:"金钱10000",pc:50},{name:"黄宝石",pc:50},{name:"幸运石",pc:50},{name:"魔石",pc:50},{name:"十字架10",pc:50},{name:"红宝石",pc:50},{name:"黄宝石",pc:50},{name:"蓝宝石",pc:50},{name:"晶矿",pc:50},{name:"钻石5",pc:50},{name:"幸运石",pc:50}],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:0},value:{hp:{value:1,pc:false}}};
      _loc1_ = "三角龙_0";
      _loc2_[_loc1_] = {name:"三角龙",lv:0,scale:0,exp:10,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "大角龙_0";
      _loc2_[_loc1_] = {name:"大角龙",lv:2,scale:0,exp:15,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "蝠猴_0";
      _loc2_[_loc1_] = {name:"蝠猴",lv:4,scale:0,exp:20,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "飞跃兽_0";
      _loc2_[_loc1_] = {name:"飞跃兽",lv:6,scale:0,exp:25,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "雷头兽_0";
      _loc2_[_loc1_] = {name:"雷头兽",lv:8,scale:0,exp:30,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "伊卡兰_0";
      _loc2_[_loc1_] = {name:"伊卡兰",lv:10,scale:0,exp:35,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "闪雷兽_0";
      _loc2_[_loc1_] = {name:"闪雷兽",lv:20,scale:30,exp:100,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:1000,pc:false}}};
      _loc1_ = "哥布林_0";
      _loc2_[_loc1_] = {name:"哥布林",lv:14,scale:0,exp:40,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "铁甲哥布林_0";
      _loc2_[_loc1_] = {name:"铁甲哥布林",lv:16,scale:0,exp:50,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "哥布林酋长_0";
      _loc2_[_loc1_] = {name:"哥布林酋长",lv:30,scale:0,exp:200,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:3000,pc:false}}};
      _loc1_ = "山羊人_0";
      _loc2_[_loc1_] = {name:"山羊人",lv:20,scale:0,exp:60,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "铁羊人_0";
      _loc2_[_loc1_] = {name:"铁羊人",lv:22,scale:0,exp:70,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "战羊人_0";
      _loc2_[_loc1_] = {name:"战羊人",lv:24,scale:0,exp:80,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "火焰鱼人_0";
      _loc2_[_loc1_] = {name:"火焰鱼人",lv:41,scale:0,exp:400,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:5000,pc:false}}};
      _loc1_ = "银白人马_0";
      _loc2_[_loc1_] = {name:"银白人马",lv:28,scale:0,exp:100,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "红岩人马_0";
      _loc2_[_loc1_] = {name:"红岩人马",lv:30,scale:0,exp:130,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:1},value:{}};
      _loc1_ = "黑暗人马_0";
      _loc2_[_loc1_] = {name:"黑暗人马",lv:57,scale:0,exp:500,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:10},value:{hp:{value:7000,pc:false}}};
      _loc1_ = "狼人_0";
      _loc2_[_loc1_] = {name:"狼人",lv:34,scale:0,exp:150,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "变异狼人_0";
      _loc2_[_loc1_] = {name:"变异狼人",lv:36,scale:0,exp:180,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "狼人战士_0";
      _loc2_[_loc1_] = {name:"狼人战士",lv:38,scale:0,exp:200,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "狼人统领_0";
      _loc2_[_loc1_] = {name:"狼人统领",lv:65,scale:0,exp:700,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:9000,pc:false}}};
      _loc1_ = "雪人_0";
      _loc2_[_loc1_] = {name:"雪人",lv:42,scale:0,exp:250,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "雪怪_0";
      _loc2_[_loc1_] = {name:"雪怪",lv:44,scale:0,exp:300,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "雪巨兽_0";
      _loc2_[_loc1_] = {name:"雪巨兽",lv:71,scale:0,exp:1000,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:12000,pc:false}}};
      _loc1_ = "海妖卫士_0";
      _loc2_[_loc1_] = {name:"海妖卫士",lv:48,scale:0,exp:400,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "海妖猎手_0";
      _loc2_[_loc1_] = {name:"海妖猎手",lv:50,scale:0,exp:400,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "海妖女王_0";
      _loc2_[_loc1_] = {name:"海妖女王",lv:52,scale:0,exp:400,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:2},value:{}};
      _loc1_ = "牛巨怪_0";
      _loc2_[_loc1_] = {name:"牛巨怪",lv:79,scale:0,exp:1500,lose:[],light:{hp:0,hpmax:0,mp:0,mpmax:0,pp:20},value:{hp:{value:15000,pc:false}}};
   }
   static function npc($id)
   {
      var _loc1_ = new Object();
      _loc1_.老国王 = {name:"老国王",x:750,y:430,aid:0};
      _loc1_.我的仓库 = {name:"我的仓库",x:965,y:430,aid:0};
      _loc1_.飞艇管理员 = {name:"飞艇管理员",x:1350,y:430,aid:0};
      _loc1_.飞艇管理员_0 = {name:"飞艇管理员",x:1050,y:430,aid:0};
      _loc1_.小厨师A = {name:"小厨师",x:500,y:430,aid:0};
      _loc1_.小厨师B = {name:"小厨师",x:150,y:430,aid:1};
      _loc1_.锻造师 = {name:"锻造师",x:1150,y:430,aid:0};
      _loc1_.小胖 = {name:"小胖",x:350,y:430,aid:2};
      _loc1_.娜娜 = {name:"娜娜",x:900,y:430,aid:0};
      _loc1_.卡鲁 = {name:"卡鲁",x:200,y:175,aid:0};
      _loc1_.游侠西斯 = {name:"游侠西斯",x:225,y:375,aid:0};
      _loc1_.夏露露 = {name:"夏露露",x:265,y:368,aid:0};
      _loc1_.商人 = {name:"商人",x:250,y:380,aid:3};
      _loc1_.练级狂 = {name:"练级狂",x:700,y:430,aid:0};
      _loc1_.练级狂_0 = {name:"财神爷",x:500,y:340,aid:0};
      _loc1_.传送门 = {name:"传送门",x:1500,y:400,aid:0};
      _loc1_.传送门_0 = {name:"传送门",x:500,y:380,aid:0};
      _loc1_.传送门_1 = {name:"传送门",x:500,y:400,aid:0};
      _loc1_.打宝狂 = {name:"打宝狂",x:550,y:430,aid:0};
      _loc1_.杂货商 = {name:"杂货商",x:220,y:460,aid:4};
      _loc1_.死神魔界导师 = {name:"死神魔界导师",x:800,y:390,aid:0};
      _loc1_.魔界导师 = {name:"魔界导师",x:1000,y:460,aid:0};
      _loc1_.仓库管理员 = {name:"仓库管理员",x:1800,y:460,aid:0};
      _loc1_.魔船管理员 = {name:"魔船管理员",x:1550,y:460,aid:0};
      _loc1_.驯兽师 = {name:"驯兽师",x:460,y:460,aid:5};
      _loc1_.杂货商x = {name:"杂货商",x:220,y:390,aid:4};
      _loc1_.仓库管理员x = {name:"仓库管理员",x:1800,y:390,aid:0};
      _loc1_.魔船管理员x = {name:"魔船管理员",x:1550,y:390,aid:0};
      _loc1_.中级驯兽师 = {name:"中级驯兽师",x:460,y:390,aid:6};
      _loc1_.勇者队长 = {name:"勇者队长",x:1000,y:390,aid:0};
      _loc1_.魔界锻造师 = {name:"魔界锻造师",x:730,y:390,aid:0};
      _loc1_.宠物转生师 = {name:"宠物转生师",x:1250,y:390,aid:0};
      _loc1_.杂货商xx = {name:"杂货商",x:220,y:390,aid:8};
      _loc1_.武器发光师 = {name:"武器发光师",x:500,y:150,aid:9};
      _loc1_.翅膀发光师 = {name:"翅膀发光师",x:1000,y:150,aid:9};
      _loc1_.充值大反馈 = {name:"充值大反馈",x:730,y:460,aid:0};
      _loc1_.充值大反馈_0 = {name:"充值大反馈",x:1250,y:440,aid:0};
      _loc1_.节日送礼包 = {name:"节日送礼包",x:1270,y:460,aid:0};
      _loc1_.节日送礼包_0 = {name:"节日送礼包",x:1400,y:440,aid:0};
      return $id != "all" ? _loc1_[$id] : _loc1_;
   }
   function formatCd()
   {
      for(var _loc2_ in this.ALLLIST)
      {
         if(this.ALLLIST[_loc2_].cd > 0)
         {
            this.ALLLIST[_loc2_].cd = 0;
         }
      }
   }
   function func()
   {
      for(var _loc2_ in this.ALLLIST)
      {
         if(this.ALLLIST[_loc2_].cd > 0)
         {
            this.ALLLIST[_loc2_].cd--;
         }
      }
   }
}
