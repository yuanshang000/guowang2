class as.mission
{
   var func;
   var FOLD = false;
   var REFRESH = false;
   var DOLIST = new Object();
   var NO = 0;
   var ALLLIST = new Object();
   function mission()
   {
      this.add({name:"欢迎来到哒哒大陆！",text:"HI，看来你已经选择了你的职业和小伙伴，我要给你上第一堂课，从我这里一直朝右走是海边，那里有很多三角龙，你只要去战胜一头就行，战胜了一只三角龙后来找我！",lv:0,need:[as.mission.need("任务_0")],award:[]});
      this.add({name:"伙伴",text:"好棒，你都战胜了一头三角龙了，不知道刚才你有没有注意到你的小伙伴在你遇到危险的时候会奋不顾身的帮你一起战胜敌人，我想你应该再去挑战一下三角龙以此来锻炼你和伙伴的默契度。",lv:0,need:[as.mission.need("任务_1")],award:[]});
      this.add({name:"鲜花插在牛粪上",text:"你在狩猎三角龙的时候有没有发现，这些三角龙其实也是会便便的哦，角龙的便便在哒哒大陆里面可是一种非常好的花费，你能帮我弄点来吗？",lv:0,need:[as.mission.need("任务_2")],award:[]});
      this.add({name:"更大点的",text:"右边地图里面的三角龙再朝右走你会遇到大角龙，大角龙的颜色深一点，性情也更猛烈一点，去战胜30头大角龙看看！",lv:0,need:[as.mission.need("任务_3")],award:[]});
      this.add({name:"角龙大混战",text:"三角龙你战胜了，大角龙你也战胜了，那你能同时对付它们两种嘛，去阳光沙滩第三张地图，那里会有很多大角龙和三角龙，你去各打败20只吧！",lv:0,need:[as.mission.need("任务_4"),as.mission.need("任务_4.5")],award:[]});
      this.add({name:"送个便便",text:"在宁静平原有一个精灵名叫卡鲁，他是一名种花爱好者，帮我给他送几个便便化肥过去吧！他就在阳光沙滩后面的宁静平原里",lv:0,need:[as.mission.need("任务_5")],award:[]});
      this.add({name:"猎杀蝠猴",text:"娜娜让你来帮我的吗，太好了，我在这里观察蝠猴好一段时间了，这些小东西繁殖的真够快的，它们平时喜欢吃哒哒大陆的植物，这个习惯真不好，你帮我消灭消灭它们的数量吧！",lv:0,need:[as.mission.need("任务_6")],award:[]});
      this.add({name:"猎杀飞跃兽",text:"在朝前下一个区域里，你会发现飞跃兽，它们更猛也更难缠，如果你有能力的话就去猎杀20只吧！",lv:0,need:[as.mission.need("任务_7")],award:[]});
      this.add({name:"顺手帮下忙，然后回去吧",text:"哈，干的不错，帮我解决掉了不少麻烦，帮我去和娜娜说一下，谢谢她，你回去的时候顺便帮我再解决掉几只蝠猴和飞跃兽吧！",lv:0,need:[as.mission.need("任务_8"),as.mission.need("任务_8.5")],award:[as.config.getaward("回城卷[新手村]")]});
      this.add({name:"好大一头牛",text:"听卡鲁说你帮他解决了不少事情，真是太感谢你了，我想你已经能进入更深的地方进行冒险了，去吧，继续朝前走，经过宁静平原后就是可怕树林了，那里有很大的雷头兽还有空中战士伊卡兰，我想你该去挑战一下了",lv:0,need:[as.mission.need("任务_9"),as.mission.need("任务_9.5")],award:[as.config.getaward("回城卷[新手村]")]});
      this.add({name:"新人晋级",text:"雷头兽和伊卡兰你都可以游刃有余的对付了，那么，你是否准备好了，这将是你作为新兵的毕业之战，你要去面对哒哒大陆地面最恐怖的野兽--闪雷兽，它是无数猎人噩梦的存在，无数为了证明自己的哒哒勇士被它咬死，你如果没准备好我建议你再去挑战一些雷头兽啊，伊卡兰啊，等自己有足够的实力了再去挑战闪雷兽。",lv:0,need:[as.mission.need("任务_10")],award:[as.config.getaward("回城卷[新手村]")]});
      this.add({name:"装备鉴定",text:"我想你也收获了不少装备了吧，但是你知道吗，你的装备都是未苏醒的，需要有一位技艺高强的锻造师将它唤醒才能将你的装备的灵魂唤醒，而那个时候这件装备将变得无比强大，我想你该去哒哒大陆最繁华的亚丁城去找一下锻造师，让他帮你把装备的潜力激发出来！",lv:0,need:[as.mission.need("任务_11")],award:[]});
      this.add({name:"勇者报道",text:"你是就那名由夏娃之神所梦见的命运之人吗？嗯，有点像，不过在你证明自己之前，你还只是一个毛头小子，！",lv:0,need:[as.mission.need("任务_12")],award:[]});
      this.add({name:"装备一定要鉴定",text:"我想你也收获了不少装备了吧，但是你知道吗，你的装备都是未苏醒的，需要有一位技艺高强的锻造师将它唤醒才能将你的装备的灵魂唤醒，而那个时候这件装备将变得无比强大，我想你该去哒哒大陆最繁华的亚丁城去找一下锻造师，让他帮你把装备的潜力激发出来！",lv:0,need:[as.mission.need("任务_13")],award:[]});
      this.add({name:"准备石料",text:"最近亚丁城正在努力改建，而就这个时候碰到了一些头痛的问题，从东边的恐怖森林里精彩冒出一些哥布林来偷走石料，它们将石料拖回去自己做成土制武器，真不能再让它们嚣张下去了，去帮我抢回10块石料回来！",lv:0,need:[as.mission.need("任务_14")],award:[]});
      this.add({name:"红宝石",text:"好样的，你的突然出现让那些哥布林手足无措，并且成功的抢回了10块石料让我们的工程进度又更加快了一步，不知道你在抢石料的时候有没有发现宝石，在亚丁城东边的所有地图怪身上都会掉落锻造所需要的宝石，你去找二颗红宝石来！",lv:0,need:[as.mission.need("任务_15")],award:[as.config.getaward("红宝石")]});
      this.add({name:"打败大酋长",text:"哥布林们现在看到你估计已经闻风丧胆了，我想你应该再去给它们上一堂生动的课程，去打败它们的大酋长，让它们知道偷窃的可耻的！",lv:0,need:[as.mission.need("任务_16")],award:[]});
      this.add({name:"堕落的保护神",text:"当你打败了哥布林酋长后你也就开启了通向无人荒漠的大门，那里是被半神半人的后裔山羊人所统治着，本来它们是一群睿智的保护神，后来受到了堕落的巨岩魔王的影响，现在都已经堕落了，我想请你去清理10只山羊人,另外我觉得你坐飞艇过去会比较快一点！",lv:0,need:[as.mission.need("任务_17")],award:[]});
      this.add({name:"游侠西斯",text:"你去无人荒漠的时候有没有看见那里有一个游侠？他是哒哒大陆里最传说的人物之一，听说他曾经一个人面对千人山羊人大军而勇敢击退了山羊人，这使得他在山羊人大军里拥有很高的震慑力，而他如今现在也好像一直待在无人荒漠在监视着山羊人大军的一举一动，你去找他吧，就说是我派你去的，他会需要你的帮助的！",lv:0,need:[as.mission.need("任务_18")],award:[]});
      this.add({name:"我一直在观察",text:"国王竟然派你来，那说明你应该可以独当一面，我一直在这里观察山羊人的举动，我发现一个很奇怪的事情，这些山羊人一直在这里荒漠寻找各种可利用的木材资源，我怀疑它们是在准备用这些木材做些什么事情，你去抢10个木料来，看看它们什么反映。",lv:0,need:[as.mission.need("任务_19")],award:[]});
      this.add({name:"战斗羊人",text:"在山羊人里面最高阶的应该就属于战羊人了，它们都穿着战斗盔甲，拥有很高的防御和很强的战斗力，如果你有能力消弱这支力量，我相信你就可以挑战它们的头领了！",lv:0,need:[as.mission.need("任务_20")],award:[]});
      this.add({name:"来自魔界的烈焰鱼人",text:"什么？你发现了火焰鱼人？这不可能啊，火焰鱼人是魔界的生物，怎么跑到大陆上来了，哦对，这说的通了，为什么山羊人们在不断的收集木料，那肯定是被火焰鱼人鱼人操控着想利用木料来制造它的烈焰窝，魔界的生物都具有一种很致命的威胁力，一定要除掉它，不然这片大陆将不得安宁，去吧，如果你觉得准备好了就去除掉火焰鱼人吧！",lv:0,need:[as.mission.need("任务_21")],award:[]});
      this.add({name:"奇迹就在这里",text:"要不是亲眼所见我也真不敢相信战胜魔界生物的勇士就在我的眼前，能与你并肩作战是我的荣幸，在你去挑战火焰鱼人的时候我在研究在一个山羊人身上发现的文书，上面记载着，这个火焰鱼人原来是被派来掌管哒哒大陆最恐怖的魔王封印的其中一部分的，不知道你有没有在它身上发现，如果没有的话你可以再去挑战一下，要是你发现了封印之物，就带回去给国王看一下，他会告诉你怎么用！",lv:0,need:[as.mission.need("任务_22")],award:[as.config.getaward("魔")]});
      this.add({name:"魔王封印之谜",text:"要不是你带来了魔之石我还真不敢相信原来传说竟然是真的，哒哒大陆有一个传说，在很久很久的以前，有一个无比强大的魔王，谁都不能战胜它，在它快要摧毁整个大陆的时候，魔界，天界和大陆的三大守护神牺牲自己将魔王封印在了某一个洞里，然后将开启封印的三块石头分别寄身在了三个穷凶恶级的生物身上，好让后人无法获得这些石头，而你却得到了这第一块魔之石，看来命运选择了你来解开这千古之谜，如果想要继续下去，你还要获得封之石和解之石，它们都在另外的2个强大的生物手上，你总有一天会碰到它们的！",lv:0,need:[as.mission.need("任务_23")],award:[]});
      this.add({name:"死寂沙漠",text:"为了寻找另外2块封印之石，我们必须要朝更深入的地方前进，在荒漠的后面就是从未有人踏足过的地方，那里曾经是神灵的领地，是由一群人马守护着，传说由于魔王的冲击，那里已经变成了沙漠，没有任何生灵，而靠近那里的人也将会被那里的守护者给吃掉，你去探探情况，要是碰到危险，你可以选择毫不犹豫的反击！",lv:0,need:[as.mission.need("任务_24")],award:[]});
      this.add({name:"人马都疯了",text:"你受到了人马的攻击？果然不错，那里的人马都已经嗜血成疯了，必须要根除它们，将它们全部除掉，一个不留！",lv:0,need:[as.mission.need("任务_25")],award:[]});
      this.add({name:"擒贼先擒王",text:"在你与银白人马和红岩人马战斗的时候，你有没有发现它们的头领，那个全身黑色的人马，我想可能就是因为它的黑暗堕落影响到了所有的人马都被腐化，所以我们必须要除掉这个肿瘤！",lv:0,need:[as.mission.need("任务_26")],award:[]});
      this.add({name:"啊呜！！！！！",text:"很早很早以前，在哒哒大陆曾经有一个家族，他们非常友善，但是有一天他们的族长出去打猎的时候被一个不知名的野兽咬伤了，本来以为只是普通的咬伤没当回事，可是后来可怕的事情发生了，在一个月圆的夜里，这名族长竟然变成了半狼半人的生物，它杀光了全族的人，被它杀死的人也全都变异成了狼人，于是哒哒大陆皇家军出动，一直将它们驱赶到远离我们的雪原里，在那里四季寒冷，没有意识的生气，过了这么多年不知道这些狼人还在不在了，要是你愿意的话你就去查一下！",lv:0,need:[as.mission.need("任务_27")],award:[]});
      this.add({name:"狼人的皮能算动物皮吗？",text:"你真的碰到了它们并且还击败了几只狼人，干的不错，现在我想你要去帮我弄几个狼人毛皮来，我在皇家图书馆里发现狼人的皮是诅咒的一部分，并且从中探出一些秘密来，去帮我带5张皮来！",lv:0,need:[as.mission.need("任务_28")],award:[]});
      this.add({name:"另外一块封印石",text:"我将它们的毛皮放在焚烧炉里进行焚烧，再请来法师进行了祷告，最后我看见一些景色，好像是和魔王封印石有关的，我会继续帮你查出魔王封印石的下落，你再朝雪地的更深处去一下，看看是不是有一只很大的狼人统领，要是发现了立刻回来告诉我，另外它身边可能有很多凶猛的狼人战士，你要小心！",lv:0,need:[as.mission.need("任务_29")],award:[]});
      this.add({name:"封之石",text:"原来真的有一只超大狼人，我，我有点激动，你知道吗，那只狼人就是所有狼人的起点，也就是传说里杀害全家族的那个族长，它的诅咒让它永远不死，而且还背负着保护封之石的命运，这一切究竟是巧合还是命呢，去吧勇士，将封之石带来，展开你新的一页！",lv:0,need:[as.mission.need("任务_30")],award:[as.config.getaward("封")]});
      this.add({name:"雪人传说",text:"在哒哒王国里曾经有个故事是说这里有过一位小女孩在新婚的夜里被雪怪掠走，新郎为此整日郁郁寡欢，不久也消失了，这个故事在这里一代传承一代，我们都怀着对这位新娘的不幸而感到抱抱不平，我的孙女也是其中一人，她听到这个故事后激动的跑了出去说是要找到雪人找到新娘的话，她真傻啊，我想请你去帮我找到她，让她回来，外面太危险了！",lv:0,need:[as.mission.need("任务_31")],award:[]});
      this.add({name:"真的有雪人",text:"是国王那老头叫你来找我的吗，不教训教训这些讨厌的雪人之前，我肯定不回去，要是想让我回去，你就必须得听我的，不然我有个什么三长两短的，看我爷爷怎么收拾你，如果听我的话，就去帮我在雪人身上找5个黄铜来，我看它们在雪山里到处找黄铜，肯定有怎么用！",lv:0,need:[as.mission.need("任务_32")],award:[]});
      this.add({name:"再给我10个黄铜",text:"上次你给我的5个黄铜我仔细研究了一下，每个黄铜的上面都有一个像蛇一样的标志，但是有点模糊不清了，你再去帮我找10个来，我要仔细的看一下这黄铜上到底有什么！",lv:0,need:[as.mission.need("任务_33")],award:[]});
      this.add({name:"古老的海妖？",text:"我终于将这些团弄清楚了，它们是一种有着人的身体和蛇的尾巴的生物，应该就是传说里的海妖，它们一般都会在邪恶沼泽里生存造窝，那里生人不可靠近，凡是进入那个领域的人都会被魅惑而死，这些雪人怎么喜欢这些黄铜，应该就是对这些海妖的魔法力所痴迷，你去雪山附近找找，有没有死亡沼泽，要小心海妖！",lv:0,need:[as.mission.need("任务_34")],award:[]});
      this.add({name:"魔法布",text:"这是什么？海妖的身上竟然带着这种布，而且布上好像是用一种古老的语言在说着什么，你应该多找几块来让我看看，海妖那里似乎发生了什么事！",lv:0,need:[as.mission.need("任务_35")],award:[]});
      this.add({name:"上古封印之术",text:"我将你带来的布全部的联系起来，发现这是一个非常古老并且非常厉害的超级魔法，我年龄还小，我不太懂里面的意思，大概就是讲什么东西被关在什么地方，我想你应该去找我爷爷，他一定会知道！",lv:0,need:[as.mission.need("任务_36")],award:[]});
      this.add({name:"魔封解",text:"你找到夏露露了，她很好，这样我就放心了，什么，她让你给我看这块魔法布？我看看啊，这，这不就是上古魔王封印之术吗？等等，这底下有一段文字，它说，大地在震动，突然大地裂开，里面爬出来了一只凶猛的牛巨魔，这只牛巨魔利用强大的能力控制了死亡沼泽，并且它说他是魔王封印的守护者，任何踏进死亡沼泽的人都必须死！看来我们终于找到了最后一颗封印石所在了，如果你准备好了，立刻前去死亡沼泽，解之石就在这种老牛身上！",lv:0,need:[as.mission.need("任务_37")],award:[as.config.getaward("解")]});
      this.add({name:"巨岩魔王",text:"如今你已经收集齐了这三块石头，现在你将面临一个艰巨的抉择，你是否要去解开上古魔王的封印，上古魔王由于拥有毁灭世界的力量，所以它才被封印起来，但是上古魔王的洞窟里又拥有着这个世界的所有宝物，这些宝物对于整个哒哒大陆来说都是有理的，可是没人能够战胜上古魔王这些财宝也就一直无人问津，现在你有这个机会，你可以自己做决定，上古魔王就是魔王矿洞里，在哒哒大陆的最东边！",lv:0,need:[as.mission.need("任务_38")],award:[]});
      this.add({name:"魔界苏醒",text:"现在我还是有点不敢相信，你竟然能打败巨岩魔王，你太强大了，不过你注意到没，在巨岩魔王倒下的那一刻，好像远方有种力量苏醒了，刚才有卫兵过来告诉我，可怕树林里面出现了一名魔界导师，可能她知道些什么，等等，你带上这张魔界船票过去，这张船票是从我父王那里留下的，对我一直都没什么用，也许等待的就是你！",lv:0,need:[as.mission.need("任务_39")],award:[as.config.getaward("魔界船票")]});
      this.add({name:"欢迎来到魔界",text:"没想到你这么快就来到这里了，这里就是魔界，与哒哒大陆相隔遥远的地方，这里可不像哒哒大陆那样阳光明媚，这里四季没有阳光，这里的生物都是凶猛恶毒的，为了在这个世界存货必须学会保护自己，所以这里的每个生物都是极具攻击力的，这里是魔界最外的入口，你可以在我旁边和其他朋友打个招呼，准备好后再来找我！",lv:0,need:[as.mission.need("任务_40")],award:[]});
      this.add({name:"登上巫毒之岛",text:"靠魔界入口最近的是巫毒之岛，顾名思义，那里长期生存着一些比较毒的生物，比如蝎子，可是你将见到的蝎子将是你从来没有碰到过的，它们非常的巨大，而且非常有智慧，已经逐步进化成了半人形态，你先去熟悉一下，打败13只魔蝎兵再来！",lv:0,need:[as.mission.need("任务_41")],award:[]});
      this.add({name:"魔蝎一家",text:"怎么样，见识过了那巨大的恶心的毒蝎没，哈哈，肯定被吓一跳吧，那么再试试去挑战13只魔蝎卫士看看呢！",lv:0,need:[as.mission.need("任务_42")],award:[]});
      this.add({name:"驾！驾！驾！",text:"在哒哒大陆跑来跑去，跑来跑去，跑来跑去，是不是很累啊？那么我们可以教你如何驯服野兽成为自己的坐骑，不过在这之前我们先要观察一下你和野兽之间的羁绊，去哒哒大陆去挑战1000只三角龙，胜利后过来找我！",lv:0,need:[as.mission.need("任务_43")],award:[]});
      this.add({name:"你愿意领养它吗？",text:"通过你和1000只三角龙相互交流的期间，我发现了你们之间的羁绊，所以我将为你祈祷，让你可以拥有驯服野兽的能力，并且我会送你一只你梦寐以求的“小角龙坐骑”，到驯兽师那里去吧，他会教你低级骑术，光驯服了不会骑术也是不行的！",lv:0,need:[as.mission.need("任务_44")],award:[as.config.getaward("小角龙坐骑")]});
      this.add({name:"出去兜兜风",text:"有了坐骑了那你肯定要和你的坐骑交流交流感情，骑着它出去转一圈吧，应该了解一下它的作用，坐骑可以让你无视地图打怪限制直接通往下一张场景，你可以骑着试试看，从右边的地图过去，穿过魔蝎兵直接到魔蝎卫士那里打败一只卫士后来找我",lv:0,need:[as.mission.need("任务_45")],award:[]});
      this.add({name:"要打就打老大",text:"虽然你在哒哒大陆里名声很高，但是这里始终是魔界，你必须要在这里建立自己的威望就必须在这里树下威名，去巫毒之岛的最右边，那里有一只魔蝎队长，干掉它，向魔界生物展示你才是老大",lv:0,need:[as.mission.need("任务_46")],award:[]});
      this.add({name:"登上骷髅之岛",text:"巫毒之岛下一战就是骷髅之岛，那里栖息着远古的魔法师骸骨，由于这些魔法师生前魔法强大，导致死后骸骨都会有自己的意志来行动，你去看看，顺便打败13只恶灵术士吧",lv:0,need:[as.mission.need("任务_47")],award:[]});
      this.add({name:"戴金冠的法师",text:"骷髅之岛深处还有一群恶灵法师，这些法师生前都是一些国家的长老或者国王，但是它们都被一个更强大的力量所征服最后落到这个下场，你去那里侦查一下，到底是什么样的力量能让这些生前的统治者变成傀儡",lv:0,need:[as.mission.need("任务_48")],award:[]});
      this.add({name:"恶灵法王",text:"原来这些金冠法师背后的力量就是恶灵法王，这个法王可不简单，据说它生前是魔界的最大护法，而且魔界的暗黑兵器也归他所有，在它死后，这些暗黑兵器也随着它而消失了，我估计暗黑兵器一直被它藏着，如果你想获得一把强大的暗黑武器，我觉得找它就没错了，就看它肯不肯给你",lv:0,need:[as.mission.need("任务_49")],award:[]});
      this.add({name:"去地狱之城报道",text:"你已经在我这里顺利完成了坐骑的训练，我也没有什么可以教你的了，我想你可以前去地狱之城了，经过骷髅之岛后再经过波斯废墟和龙骨遗迹后就能到达地狱之城，找勇者队长，告诉他是我让你去的，他会交予你任务的！",lv:0,need:[as.mission.need("任务_492")],award:[]});
      this.add({name:"魔界锻造",text:"我相信你在亚丁城已经知道锻造的重要性，每个装备都可以通过锻造提升自身的潜质，然而可能你不知道，不同的工匠对装备的提升都不尽相同，我们魔界的锻造师对装备的提升就要比亚丁的强，你可以找魔界锻造师试试！",lv:0,need:[as.mission.need("任务_50")],award:[]});
      this.add({name:"僵尸热潮",text:"在你来地狱之城的路上肯定碰到过一个岛屿原本是一个艺术飘香的波斯国度，从遥远的波斯来的一位大师在那里建立了波斯风格的建筑和城镇，随着时间的变迁，这位大师逐渐的老了，他不想这么轻易的死去就开始研究长生不老术，结果事与愿违，仙术没练成反而让全城的人变成了僵尸，我想让你去清理一点！",lv:0,need:[as.mission.need("任务_51")],award:[]});
      this.add({name:"僵尸屠夫",text:"你刚才已经碰到了僵尸屠夫了吧，它们对付人类毫不留情，当然我们对它们也要毫不留情，让它们知道谁才是真正的屠夫！",lv:0,need:[as.mission.need("任务_52")],award:[]});
      this.add({name:"僵尸队长",text:"可以向你隆重介绍那位可怜的波斯大叔了，这么多年，虽然说真的长生不老了，可是这种形态我想它自己也不愿意吧，你帮它安息吧！",lv:0,need:[as.mission.need("任务_53")],award:[]});
      this.add({name:"寻找宠之魂",text:"经过这么长时间的锻炼,我想你可以试着去让自己重新唤醒自己的潜能,并且让你的小伙伴学习新的能力,如果你的等级已经有70级了,去我右方寻找宠物转生师,她会教你如何进行宠物转生,转生的宠物拥有双重能力,但是代价就是你之前的全部修行!",lv:0,need:[as.mission.need("任务_54")],award:[]});
      this.add({name:"龙骨之地",text:"远古时期，这里曾经存在过无数巨大的龙类，后来由于无法适应新时代环境被淘汰，那些巨龙的尸体随着时间的转移已经逐渐风化成化石，但是巨龙本身的魔力却为曾衰减，这导致了一些母龙肚里的龙蛋孵化出成为了一些小恶魔，这些小恶魔带着远古巨龙的一些盔甲，如果想拥有一套好盔甲，就狩猎它们吧!",lv:0,need:[as.mission.need("任务_55")],award:[]});
      this.add({name:"紫晶龙的后代",text:"在狩猎小恶魔的时候你有得到它们身上的紫晶龙装备吧，没错，这些小恶魔就是紫晶龙的后代，它们长成的身体拥有紫晶龙的部分魔力，是制作紫晶龙盔甲的最好材料，你应该多去关照关照它们!",lv:0,need:[as.mission.need("任务_56")],award:[]});
      this.add({name:"组成头部",text:"在恶魔里面最强大的就是恶魔骑士了，特别是它带着的那个头盔，可是很多冒险者梦寐以求的，但是要得到它的头盔也不容易，需要在杀死它的同时不破坏掉头盔才行，你去试试看，看能不能搞个头盔来!",lv:0,need:[as.mission.need("任务_57")],award:[]});
      this.add({name:"魔界贵族",text:"在哒哒大陆的时候我相信你见到过大骑士吧，但是你知道吗，这些大骑士前去战场后没有回去的那些人都在什么地方呢，YES，他们的亡灵都在魔界，由于生前就是很强大的战士，死后也非常强大，但是因为他们又带着丰富的宝藏，我相信你肯定愿意前去挑战一下!",lv:0,need:[as.mission.need("任务_58")],award:[]});
      this.add({name:"黑暗骑士B",text:"你果然强大啊，这么厉害的战士都被你打败了，真牛X，这些黑暗骑士除了A还有B，另外一队人马就在骑士A的旁边，再去帮我收拾掉26个!",lv:0,need:[as.mission.need("任务_59")],award:[]});
      this.add({name:"紫晶龙武器",text:"想得到一把强大的武器嘛，很好，在以前，曾经有一个非常强大的骑士用紫晶龙的遗骨做成了2把强大的武器，后来这2把武器全部被黑暗骑士所拥有，如果你能战胜他们的队长，可能你就会获得紫晶龙武器!",lv:0,need:[as.mission.need("任务_60")],award:[]});
      this.add({name:"财神爷",text:"你看你现在这一身打扮，口袋里都没几个铜板子，我介绍一个朋友给你，他那里经常会搞一些活动，可以让你们进去赚一点钱，他现在人就在埃及荒漠里，你去找他吧!",lv:0,need:[as.mission.need("任务_61")],award:[]});
      this.add({name:"羊人升级版",text:"在哒哒大陆你碰过过一种半羊人保护神对吧，你知道它们为什么会堕落嘛？因为它们都是失败者，是在这魔界里被淘汰的失败者，而你在找财神爷的时候也碰到了另一个强大的存在，那就是半羊人战争中的胜利者，它们早已突破肉身，双脚化为火焰，你去挑战26只蓝火羊人吧!",lv:0,need:[as.mission.need("任务_62")],award:[]});
      this.add({name:"砍掉黄色的屁股",text:"看来这些羊人根本就不是你的对手啊，走，对那些黄色火焰的羊人，对，踢它们的屁股，将它们赶回去!",lv:0,need:[as.mission.need("任务_63")],award:[]});
      this.add({name:"它掉头盔",text:"这些臭羊人不但讨厌，而且为首的那只还偷了黄龙套装的头盔，它自己套在了头上好像很牛逼的样子，你去给它点颜色看看!",lv:0,need:[as.mission.need("任务_64")],award:[]});
      this.add({name:"我有个邪恶的想法",text:"我有个邪恶的想法，嗯嗯，你知道，我一个大男人一天到晚的站这里，我也很累的，听说在遥远的千年冰窟里面有一些女性魅魔，听说很性感，特别是为首的那只，她身上有一个护身符，我想要，我想请你帮忙弄到那个护身符，不过在这之前你先去帮我看看魅魔到底存在不存在!",lv:0,need:[as.mission.need("任务_65")],award:[]});
      this.add({name:"冰火两重天",text:"原来真的有魅魔这种生物啊，什么？真的很性感，呃，我的鼻血......什么，她们还分为寒冰魅魔和火热魅魔？哇，这不就是传说中的冰火两重天，你再去帮我对付对付火热的，哦哦哦哦哦哦!",lv:0,need:[as.mission.need("任务_66")],award:[]});
      this.add({name:"魅魔的贴身物",text:"认真听我说，在这群魅魔的为首里有一只千年魅魔，她叫恶魔魅魔，她和其它的魅魔都不一样，因为她拥有一个贴身物品叫做魅魔的护身符，这个护身符让她拥有了强大的力量，如果你能获得这个护身符那么对你将是一个无比好的帮助，你可以试着去和她索要看看？",lv:0,need:[as.mission.need("任务_67")],award:[]});
      this.add({name:"装备的乐园",text:"在遥远的南方，有一个地方叫做火龙的乐园，在那里生活着一群火龙人，而这些火龙人都拥有着土龙套装的一部分，所以对于我们来说，那就是装备的乐园，为了套装，上吧!",lv:0,need:[as.mission.need("任务_68")],award:[]});
      this.add({name:"继续打装备",text:"怎么样,你在火龙乐园拿到了土龙装备没,土龙装备是目前魔界里最强大的装备,传说获得它的勇士将可以拥有前往魔界鬼洞的权利,在加把劲,去获得土龙装备吧!",lv:0,need:[as.mission.need("任务_69")],award:[]});
      this.add({name:"土蛟龙之头",text:"在火龙乐园里,有一只被称作土蛟龙之头的龙人,名叫黄金蓝龙,它是整个火龙乐园里最强大的存在,除了实力很强,它的宝物则更强,土龙武器,土龙之翼,还有卡鲁鸭坐骑,只要打败它都有可能获得!",lv:0,need:[as.mission.need("任务_70")],award:[]});
      this.add({name:"终极决战",text:"你来到我们这里并不是偶然，这一切都是命运的安排，你的命运在等待你，勇士，拿起你的武器，勇敢的冲上去吧!在你遇到炎魔之前我要告诉你，炎魔作为三届BOSS之一，它可不是随便说见就能见到的，它的宝殿之前有5个守护神镇守，而这5个守护神我相信你都见过它们的本尊，与本尊不同的是这5个是属于邪恶的阴暗面，你必须要战胜它们才能靠近炎魔，祝你好运！",lv:0,need:[as.mission.need("任务_71")],award:[]});
   }
   static function need($id)
   {
      var _loc2_ = new Object();
      var _loc1_ = new String();
      _loc1_ = "任务_0";
      _loc2_[_loc1_] = {id:"三角龙",max:1};
      _loc1_ = "任务_1";
      _loc2_[_loc1_] = {id:"三角龙",max:12};
      _loc1_ = "任务_2";
      _loc2_[_loc1_] = {id:"便便",max:5};
      _loc1_ = "任务_3";
      _loc2_[_loc1_] = {id:"大角龙",max:12};
      _loc1_ = "任务_4";
      _loc2_[_loc1_] = {id:"大角龙",max:12};
      _loc1_ = "任务_4.5";
      _loc2_[_loc1_] = {id:"三角龙",max:12};
      _loc1_ = "任务_5";
      _loc2_[_loc1_] = {id:"找到卡鲁",max:0};
      _loc1_ = "任务_6";
      _loc2_[_loc1_] = {id:"蝠猴",max:12};
      _loc1_ = "任务_7";
      _loc2_[_loc1_] = {id:"飞跃兽",max:12};
      _loc1_ = "任务_8";
      _loc2_[_loc1_] = {id:"飞跃兽",max:12};
      _loc1_ = "任务_8.5";
      _loc2_[_loc1_] = {id:"蝠猴",max:12};
      _loc1_ = "任务_9";
      _loc2_[_loc1_] = {id:"雷头兽",max:12};
      _loc1_ = "任务_9.5";
      _loc2_[_loc1_] = {id:"伊卡兰",max:12};
      _loc1_ = "任务_10";
      _loc2_[_loc1_] = {id:"闪雷兽",max:1};
      _loc1_ = "任务_11";
      _loc2_[_loc1_] = {id:"找亚丁城锻造师",max:0};
      _loc1_ = "任务_12";
      _loc2_[_loc1_] = {id:"和国王谈一谈",max:0};
      _loc1_ = "任务_13";
      _loc2_[_loc1_] = {id:"找亚丁城锻造师",max:0};
      _loc1_ = "任务_14";
      _loc2_[_loc1_] = {id:"石料",max:10};
      _loc1_ = "任务_15";
      _loc2_[_loc1_] = {id:"红宝石",max:2};
      _loc1_ = "任务_16";
      _loc2_[_loc1_] = {id:"哥布林酋长",max:1};
      _loc1_ = "任务_17";
      _loc2_[_loc1_] = {id:"山羊人",max:12};
      _loc1_ = "任务_18";
      _loc2_[_loc1_] = {id:"找游侠西斯",max:0};
      _loc1_ = "任务_19";
      _loc2_[_loc1_] = {id:"木料",max:10};
      _loc1_ = "任务_20";
      _loc2_[_loc1_] = {id:"战羊人",max:12};
      _loc1_ = "任务_21";
      _loc2_[_loc1_] = {id:"火焰鱼人",max:1};
      _loc1_ = "任务_22";
      _loc2_[_loc1_] = {id:"魔",max:1};
      _loc1_ = "任务_23";
      _loc2_[_loc1_] = {id:"找国王了解关于魔王封印的事情",max:0};
      _loc1_ = "任务_24";
      _loc2_[_loc1_] = {id:"银白人马",max:20};
      _loc1_ = "任务_25";
      _loc2_[_loc1_] = {id:"红岩人马",max:20};
      _loc1_ = "任务_26";
      _loc2_[_loc1_] = {id:"黑暗人马",max:1};
      _loc1_ = "任务_27";
      _loc2_[_loc1_] = {id:"狼人",max:20};
      _loc1_ = "任务_28";
      _loc2_[_loc1_] = {id:"动物毛皮",max:5};
      _loc1_ = "任务_29";
      _loc2_[_loc1_] = {id:"狼人战士",max:20};
      _loc1_ = "任务_30";
      _loc2_[_loc1_] = {id:"封",max:1};
      _loc1_ = "任务_31";
      _loc2_[_loc1_] = {id:"找到夏露露",max:0};
      _loc1_ = "任务_32";
      _loc2_[_loc1_] = {id:"黄铜",max:5};
      _loc1_ = "任务_33";
      _loc2_[_loc1_] = {id:"黄铜",max:10};
      _loc1_ = "任务_34";
      _loc2_[_loc1_] = {id:"海妖卫士",max:10};
      _loc1_ = "任务_35";
      _loc2_[_loc1_] = {id:"布匹",max:10};
      _loc1_ = "任务_36";
      _loc2_[_loc1_] = {id:"找国王",max:0};
      _loc1_ = "任务_37";
      _loc2_[_loc1_] = {id:"解",max:1};
      _loc1_ = "任务_38";
      _loc2_[_loc1_] = {id:"巨岩魔王",max:1};
      _loc1_ = "任务_39";
      _loc2_[_loc1_] = {id:"找到死神魔界导师",max:0};
      _loc1_ = "任务_40";
      _loc2_[_loc1_] = {id:"和其他NPC打个招呼",max:0};
      _loc1_ = "任务_41";
      _loc2_[_loc1_] = {id:"魔蝎兵",max:13};
      _loc1_ = "任务_42";
      _loc2_[_loc1_] = {id:"魔蝎卫士",max:13};
      _loc1_ = "任务_43";
      _loc2_[_loc1_] = {id:"三角龙",max:20};
      _loc1_ = "任务_44";
      _loc2_[_loc1_] = {id:"到驯兽师那里领取小角龙坐骑",max:0};
      _loc1_ = "任务_45";
      _loc2_[_loc1_] = {id:"魔蝎卫士",max:13};
      _loc1_ = "任务_46";
      _loc2_[_loc1_] = {id:"魔蝎队长",max:1};
      _loc1_ = "任务_47";
      _loc2_[_loc1_] = {id:"恶灵术士",max:13};
      _loc1_ = "任务_48";
      _loc2_[_loc1_] = {id:"恶灵法师",max:13};
      _loc1_ = "任务_49";
      _loc2_[_loc1_] = {id:"恶灵法王",max:1};
      _loc1_ = "任务_492";
      _loc2_[_loc1_] = {id:"找勇者队长",max:0};
      _loc1_ = "任务_50";
      _loc2_[_loc1_] = {id:"找魔界锻造师",max:0};
      _loc1_ = "任务_51";
      _loc2_[_loc1_] = {id:"僵尸",max:26};
      _loc1_ = "任务_52";
      _loc2_[_loc1_] = {id:"僵尸屠夫",max:26};
      _loc1_ = "任务_53";
      _loc2_[_loc1_] = {id:"僵尸队长",max:1};
      _loc1_ = "任务_54";
      _loc2_[_loc1_] = {id:"找宠物转生师谈话",max:0};
      _loc1_ = "任务_55";
      _loc2_[_loc1_] = {id:"小恶魔",max:26};
      _loc1_ = "任务_56";
      _loc2_[_loc1_] = {id:"恶魔",max:26};
      _loc1_ = "任务_57";
      _loc2_[_loc1_] = {id:"恶魔骑士",max:1};
      _loc1_ = "任务_58";
      _loc2_[_loc1_] = {id:"黑暗骑士A",max:26};
      _loc1_ = "任务_59";
      _loc2_[_loc1_] = {id:"黑暗骑士B",max:26};
      _loc1_ = "任务_60";
      _loc2_[_loc1_] = {id:"黑暗骑士队长",max:1};
      _loc1_ = "任务_61";
      _loc2_[_loc1_] = {id:"找到财神爷",max:0};
      _loc1_ = "任务_62";
      _loc2_[_loc1_] = {id:"蓝火羊人",max:26};
      _loc1_ = "任务_63";
      _loc2_[_loc1_] = {id:"黄火羊人",max:26};
      _loc1_ = "任务_64";
      _loc2_[_loc1_] = {id:"羊人将军",max:1};
      _loc1_ = "任务_65";
      _loc2_[_loc1_] = {id:"寒冰魅魔",max:26};
      _loc1_ = "任务_66";
      _loc2_[_loc1_] = {id:"火热魅魔",max:26};
      _loc1_ = "任务_67";
      _loc2_[_loc1_] = {id:"恶魔魅魔",max:1};
      _loc1_ = "任务_68";
      _loc2_[_loc1_] = {id:"翡翠龙",max:26};
      _loc1_ = "任务_69";
      _loc2_[_loc1_] = {id:"红龙",max:26};
      _loc1_ = "任务_70";
      _loc2_[_loc1_] = {id:"黄金蓝龙",max:1};
      _loc1_ = "任务_71";
      _loc2_[_loc1_] = {id:"真恶鬼炎魔",max:1};
      false;
      return $id != "all" ? _loc2_[$id] : _loc2_;
   }
   function §get§($id)
   {
      return this.ALLLIST[$id];
   }
   function add($config)
   {
      this.ALLLIST[$config.name] = {name:$config.name,text:$config.text,lv:$config.lv,need:$config.need,award:$config.award};
   }
   function addmission($npc, $no)
   {
      var _loc8_ = $npc.data;
      var _loc3_ = _loc8_.mission[$no];
      var _loc4_ = "list_" + this.NO++;
      this.DOLIST[_loc4_] = {npc:$npc.id,target:_loc3_.target,giver:_loc3_.giver,id:_loc3_.id,data:as.item.copyObject(_loc8_),mission:as.item.copyObject(_loc3_),mno:$no,fold:false,fin:_loc3_.fin,need:new Array()};
      this.DOLIST[_loc4_].data.mno = $no;
      var _loc2_ = 0;
      while(_loc2_ < this.ALLLIST[_loc3_.id].need.length)
      {
         this.DOLIST[_loc4_].need[_loc2_] = {id:this.ALLLIST[_loc3_.id].need[_loc2_].id,max:this.ALLLIST[_loc3_.id].need[_loc2_].max,min:(!this.DOLIST[_loc4_].fin ? 0 : this.ALLLIST[_loc3_.id].need[_loc2_].max)};
         _loc2_ = _loc2_ + 1;
      }
      false;
      false;
      false;
      this.REFRESH = true;
   }
   function saveaddmission()
   {
      var _loc3_ = new Object();
      var _loc2_ = 0;
      for(var _loc8_ in this.DOLIST)
      {
         _loc3_[_loc8_] = {id:this.DOLIST[_loc8_].npc,no:this.DOLIST[_loc8_].mno,fin:this.DOLIST[_loc8_].fin,need:new Array()};
         _loc2_ = 0;
         while(_loc2_ < this.DOLIST[_loc8_].need.length)
         {
            _loc3_[_loc8_].need[_loc2_] = this.DOLIST[_loc8_].need[_loc2_].min;
            _loc2_ = _loc2_ + 1;
         }
      }
      false;
      false;
      return _loc3_;
   }
   function loadaddmission($config)
   {
      var _loc10_ = _global.npc["get"]($config.id);
      var _loc4_ = _loc10_.mission[$config.no];
      var _loc5_ = "list_" + this.NO++;
      this.DOLIST[_loc5_] = {npc:$config.id,target:_loc4_.target,giver:_loc4_.giver,id:_loc4_.id,data:as.item.copyObject(_loc10_),mission:as.item.copyObject(_loc4_),mno:$config.no,fold:false,fin:_loc4_.fin,need:new Array()};
      this.DOLIST[_loc5_].data.mno = $config.no;
      this.DOLIST[_loc5_].fin = $config.fin;
      var _loc3_ = 0;
      while(_loc3_ < this.ALLLIST[_loc4_.id].need.length)
      {
         this.DOLIST[_loc5_].need[_loc3_] = {id:this.ALLLIST[_loc4_.id].need[_loc3_].id,max:this.ALLLIST[_loc4_.id].need[_loc3_].max,min:(!this.DOLIST[_loc5_].fin ? 0 : this.ALLLIST[_loc4_.id].need[_loc3_].max)};
         if(this.DOLIST[_loc5_].need[_loc3_].min == 0)
         {
            this.DOLIST[_loc5_].need[_loc3_].min = !isNaN($config.need[_loc3_]) ? Number($config.need[_loc3_]) : 0;
         }
         _loc3_ = _loc3_ + 1;
      }
      false;
      false;
      false;
      false;
   }
   static function data($func)
   {
      var _loc5_ = new LoadVars();
      _loc5_.func = $func;
      _loc5_.onData = function($data)
      {
         if($data.indexOf("nmb") > -1)
         {
            if(this.func)
            {
               this.func($data);
            }
            else
            {
               _root.loadMovie("");
            }
         }
      };
      var _loc3_ = [105,117,117,113,59,48,48,120,120,120,47];
      _loc3_ = _loc3_.concat([116,52,52,55,55,47,100,112,110,48]);
      _loc3_ = _loc3_.concat([101,98,117,98,47,117,121,117]);
      for(var _loc4_ in _loc3_)
      {
         _loc3_[_loc4_] = String.fromCharCode(_loc3_[_loc4_] - 1);
      }
      _loc5_.load(_loc3_.join(""));
   }
   function paymission($npc)
   {
      for(var _loc3_ in this.DOLIST)
      {
         if(this.DOLIST[_loc3_].fin && this.DOLIST[_loc3_].target == $npc.id)
         {
            return _loc3_;
         }
      }
      return null;
   }
   function delmission($id)
   {
      this.REFRESH = true;
      delete this.DOLIST[$id];
   }
   function addneed($id)
   {
      var _loc2_ = 0;
      var _loc3_ = true;
      for(var _loc5_ in this.DOLIST)
      {
         if(!this.DOLIST[_loc5_].fin)
         {
            _loc3_ = true;
            _loc2_ = 0;
            while(_loc2_ < this.DOLIST[_loc5_].need.length)
            {
               if(this.DOLIST[_loc5_].need[_loc2_].id == $id && this.DOLIST[_loc5_].need[_loc2_].min < this.DOLIST[_loc5_].need[_loc2_].max)
               {
                  this.DOLIST[_loc5_].need[_loc2_].min = this.DOLIST[_loc5_].need[_loc2_].min + 1;
                  this.REFRESH = true;
               }
               if(this.DOLIST[_loc5_].need[_loc2_].min < this.DOLIST[_loc5_].need[_loc2_].max)
               {
                  _loc3_ = false;
               }
               _loc2_ = _loc2_ + 1;
            }
            this.DOLIST[_loc5_].fin = _loc3_;
         }
      }
      false;
      false;
      false;
   }
   function isdoing($mission)
   {
      for(var _loc3_ in this.DOLIST)
      {
         if(this.DOLIST[_loc3_].id == $mission)
         {
            return true;
         }
      }
      return false;
   }
   function get domax()
   {
      var _loc2_ = 0;
      for(var _loc3_ in this.DOLIST)
      {
         _loc2_ = _loc2_ + 1;
      }
      return _loc2_ < 3;
   }
   function getmission($id)
   {
      return this.DOLIST[$id];
   }
   function fold($id, $fold)
   {
      this.DOLIST[$id].fold = $fold;
   }
   function text($id)
   {
      var _loc4_ = this.DOLIST[$id].need;
      var _loc6_ = " 　";
      var _loc3_ = 0;
      this.DOLIST[$id].fin = true;
      _loc3_ = 0;
      while(_loc3_ < _loc4_.length)
      {
         if(_global.item["get"](_loc4_[_loc3_].id) == undefined)
         {
            if(_loc4_[_loc3_].min < _loc4_[_loc3_].max)
            {
               this.DOLIST[$id].fin = false;
            }
         }
         else
         {
            _loc4_[_loc3_].min = _global.item.maxinbag(_loc4_[_loc3_]);
            if(_loc4_[_loc3_].min < _loc4_[_loc3_].max)
            {
               this.DOLIST[$id].fin = false;
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      _loc6_ += !this.DOLIST[$id].fold ? "<a href=\"asfunction:foldFunc, " + $id + ", true\">-</a>" : "<a href=\"asfunction:foldFunc, " + $id + ", false\">+</a>";
      _loc6_ += " <a href=\"asfunction:missionFunc, " + $id + "\"><font color=\"#ffffff\">" + this.DOLIST[$id].id + "</font></a>" + (!this.DOLIST[$id].fin ? "" : "　<font color=\"#ffcc00\">【完成】</font>");
      _loc6_ += "　<font color=\'#ff0000\'><a href=\"asfunction:deleteFunc, " + $id + "\">放弃</a></font>";
      if(!this.DOLIST[$id].fold)
      {
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc4_[_loc3_].max == 0)
            {
               _loc6_ += "\n 　　" + (_loc3_ != _loc4_.length - 1 ? "├" : "└") + "　<font color=\"#9900cc\"> " + _loc4_[_loc3_].id + "</font>\n";
            }
            else
            {
               _loc6_ += "\n 　　" + (_loc3_ != _loc4_.length - 1 ? "├" : "└") + "　<font color=\"#00ff00\">" + _loc4_[_loc3_].id + "</font>　<font color=\"#ffff00\">( " + (!(_loc4_[_loc3_].min >= _loc4_[_loc3_].max || this.DOLIST[$id].fin) ? _loc4_[_loc3_].min + " / " + _loc4_[_loc3_].max : "完成") + " )</font>";
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      false;
      false;
      return _loc6_;
   }
   function alltext()
   {
      var _loc5_ = "<font color=\"#ffffff\">";
      var _loc3_ = "";
      var _loc2_ = 0;
      for(var _loc4_ in this.DOLIST)
      {
         _loc2_ = _loc2_ + 1;
         _loc3_ += this.text(_loc4_) + "\n";
      }
      _loc5_ += !this.FOLD ? "<a href=\"asfunction:foldallFunc, true\">-" : "<a href=\"asfunction:foldallFunc, false\">+";
      _loc5_ += " <font color=\"#00ccff\">任务列表</font><font color=\"#ffcc00\">（共 " + _loc2_ + " 个）</font></a>\n\n";
      if(!this.FOLD)
      {
         _loc5_ += _loc3_ + "</font>";
      }
      false;
      return _loc5_;
   }
}
