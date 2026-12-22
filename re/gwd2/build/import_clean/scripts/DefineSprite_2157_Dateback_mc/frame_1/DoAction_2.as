function refresh()
{
   pageT.text = _pn + 1 + "/" + (_pmax + 1);
   var _loc4_ = 0;
   while(_loc4_ < 7)
   {
      var _loc6_ = _pn * 7 + _loc4_;
      if(_loc6_ < dateList.length)
      {
         this["dayT" + _loc4_].text = dateList[_loc6_][0];
         this["noteT" + _loc4_]._visible = date == dateList[_loc6_][1];
         this["T" + _loc4_].text = !_global.dateback[_loc6_] ? "暂未领取" : "已领取";
         this["B" + _loc4_]._visible = this["noteT" + _loc4_]._visible && !_global.dateback[_loc6_];
         this["B" + _loc4_].onPress = function()
         {
            var _loc5_ = "";
            var _loc7_ = _pn * 7 + Number(this._name.substr(1));
            _global.dateback[_loc7_] = true;
            var _loc6_ = random(2) + 1;
            var _loc4_ = 0;
            while(_loc4_ < _loc6_)
            {
               var _loc3_ = random(arrback.length);
               if(isNaN(arrback[_loc3_].max))
               {
                  _loc5_ += arrback[_loc3_].id + "\n";
               }
               else
               {
                  _loc5_ += arrback[_loc3_].id + " x" + arrback[_loc3_].max + "\n";
               }
               if(_bossloseitem.indexOf("," + arrback[_loc3_].id + ",") > -1 && _global.bossdie[1] == 0)
               {
                  _global.bossdie[1] = _global.bossdie[1] + 1;
               }
               _global.item.addinbag(arrback[_loc3_]);
               _loc4_ = _loc4_ + 1;
            }
            noteMc._visible = true;
            noteMc.T.text = _loc5_;
            _global.gameSave();
            refresh();
            _global.playSound("SuccessMp3");
         };
      }
      else
      {
         this["dayT" + _loc4_].text = "";
         this["noteT" + _loc4_]._visible = false;
         this["T" + _loc4_].text = "-";
         this["B" + _loc4_]._visible = false;
      }
      _loc4_ = _loc4_ + 1;
   }
}
var dateList = [];
dateList.push(["1月1日　元旦节","1-1"]);
dateList.push(["1月22日　除夕","1-22"]);
dateList.push(["1月23日　大年初一","1-23"]);
dateList.push(["1月24日　大年初二","1-24"]);
dateList.push(["1月25日　大年初三","1-25"]);
dateList.push(["1月26日　大年初四","1-26"]);
dateList.push(["1月27日　大年初五","1-27"]);
dateList.push(["1月28日　大年初六","1-28"]);
dateList.push(["2月14日　情人节","2-14"]);
dateList.push(["3月2日　传动力创始人“VIVA”生日","3-2"]);
dateList.push(["3月8日　妇女节","3-8"]);
dateList.push(["4月1日　愚人节","4-1"]);
dateList.push(["4月4日　清明节","4-4"]);
dateList.push(["4月7日　传动力联合创始人“数字傀儡 ”生日","4-7"]);
dateList.push(["5月1日　劳动节","5-1"]);
dateList.push(["5月2日　劳动节","5-2"]);
dateList.push(["5月3日　劳动节","5-3"]);
dateList.push(["5月13日　母亲节","5-13"]);
dateList.push(["6月1日　儿童节","6-1"]);
dateList.push(["6月16日　父亲节","6-16"]);
dateList.push(["6月23日　端午节","6-23"]);
dateList.push(["7月1日　 党的生日","7-1"]);
dateList.push(["7月2日　 传动力创始人“黑雲”生日","7-2"]);
dateList.push(["7月7日　 七夕情人节","7-7"]);
dateList.push(["7月11日　世界人口日","7-11"]);
dateList.push(["7月30日　传动力创始人“握手间的默契”生日","7-30"]);
dateList.push(["8月1日　 建军节","8-1"]);
dateList.push(["8月15日　日本投降日","8-15"]);
dateList.push(["9月10日　教师节","9-10"]);
dateList.push(["9月21日　国际和平节","9-21"]);
dateList.push(["9月30日　中秋节","9-30"]);
dateList.push(["10月1日　国庆节","10-1"]);
dateList.push(["10月2日　国庆节","10-2"]);
dateList.push(["10月3日　国庆节","10-3"]);
dateList.push(["10月4日　国庆节","10-4"]);
dateList.push(["10月5日　国庆节","10-5"]);
dateList.push(["10月6日　国庆节","10-6"]);
dateList.push(["10月7日　国庆节","10-7"]);
dateList.push(["10月23日 重阳节","10-23"]);
dateList.push(["10月31日 万圣节","10-31"]);
dateList.push(["11月8日　传动力创始人“商文烨”生日","11-8"]);
dateList.push(["12月24日 平安夜","12-24"]);
dateList.push(["12月25日 圣诞节","12-25"]);
if(_global.dateback == undefined)
{
   _global.dateback = [];
}
var i = 0;
while(i < dateList.length)
{
   if(_global.dateback[i] == undefined)
   {
      _global.dateback[i] = false;
   }
   i++;
}
var date = _global.Config.root.ServerDate;
var arrback = [];
arrback.push(as.config.getlose("玩偶鸡装"));
arrback.push(as.config.getlose("玩偶熊装"));
arrback.push(as.config.getlose("小可爱翅"));
arrback.push(as.config.getlose("青竹篓"));
arrback.push(as.config.getlose("蝴蝶仙翅"));
arrback.push(as.config.getlose("金骨蝠翅"));
arrback.push(as.config.getlose("黑色羽翼"));
arrback.push(as.config.getlose("白色羽翼"));
arrback.push(as.config.getlose("沙之葫"));
arrback.push(as.config.getlose("超现代钢甲翅"));
arrback.push(as.config.getlose("白色染料"));
arrback.push(as.config.getlose("橙色染料"));
arrback.push(as.config.getlose("粉色染料"));
arrback.push(as.config.getlose("红色染料"));
arrback.push(as.config.getlose("金色染料"));
arrback.push(as.config.getlose("蓝色染料"));
arrback.push(as.config.getlose("绿色染料"));
arrback.push(as.config.getlose("紫色染料"));
arrback.push(as.config.getlose("白色染料"));
arrback.push(as.config.getlose("橙色染料"));
arrback.push(as.config.getlose("粉色染料"));
arrback.push(as.config.getlose("红色染料"));
arrback.push(as.config.getlose("金色染料"));
arrback.push(as.config.getlose("蓝色染料"));
arrback.push(as.config.getlose("绿色染料"));
arrback.push(as.config.getlose("紫色染料"));
arrback.push(as.config.getlose("斩月"));
arrback.push(as.config.getlose("狮王刀"));
arrback.push(as.config.getlose("紫龙刀"));
arrback.push(as.config.getlose("魔王刀"));
arrback.push(as.config.getlose("紫蛟弓"));
arrback.push(as.config.getlose("霸王弓"));
arrback.push(as.config.getlose("鹰王弓"));
arrback.push({id:"红宝石",max:50});
arrback.push({id:"蓝宝石",max:30});
arrback.push({id:"黄宝石",max:30});
arrback.push({id:"助融剂",max:100});
arrback.push({id:"锻造铁",max:100});
arrback.push({id:"助融剂",max:100});
arrback.push({id:"锻造铁",max:100});
arrback.push({id:"晶矿",max:20});
arrback.push({id:"钻石",max:10});
arrback.push({id:"十字架",max:10});
arrback.push({id:"十字架",max:5});
arrback.push({id:"十字架",max:1});
arrback.push({id:"幸运石",max:2});
arrback.push({id:"幸运石",max:1});
arrback.push({id:"飞艇票",max:5});
arrback.push({id:"飞艇票",max:4});
arrback.push({id:"飞艇票",max:3});
arrback.push({id:"飞艇票",max:2});
arrback.push({id:"飞艇票",max:1});
arrback.push({id:"月饼",max:99});
arrback.push({id:"小型治疗药剂",max:100});
arrback.push({id:"小型魔法药剂",max:100});
arrback.push({id:"中型治疗药剂",max:100});
arrback.push({id:"中型魔法药剂",max:100});
arrback.push({id:"大型治疗药剂",max:100});
arrback.push({id:"大型魔法药剂",max:100});
arrback.push({id:"小型治疗药剂",max:100});
arrback.push({id:"小型魔法药剂",max:100});
arrback.push({id:"中型治疗药剂",max:100});
arrback.push({id:"中型魔法药剂",max:100});
arrback.push({id:"大型治疗药剂",max:100});
arrback.push({id:"大型魔法药剂",max:100});
var _pn = 0;
var _pmax = Math.ceil((dateList.length - 1) / 7);
prevB.onPress = function()
{
   if(_pn > 0)
   {
      _pn--;
      refresh();
   }
};
nextB.onPress = function()
{
   if(_pn < _pmax)
   {
      _pn++;
      refresh();
   }
};
var _bossloseitem = ",寒铁头盔,寒铁盔甲,寒铁手套,寒铁鞋子,寒铁肩膀,寒铁哀伤,火热哀伤,坚甲哀伤,神秘哀伤,黑妖头盔,黑妖盔甲,黑妖手套,黑妖鞋子,黑妖肩膀,黑妖弓,火热妖弓,坚甲妖弓,神秘妖弓,防御宝石,恢复宝石,魔法宝石,神气宝石,生命宝石,天界掉落的护身符,寒铁之翼,火热之翼,坚甲之翼,神秘之翼,";
refresh();
