function fashion()
{
   var _loc1_ = String("玩偶鸡装，玩偶熊装，卡卡西，死神队长，小可爱翅，青竹篓，假面一护，蝴蝶仙翅，金骨蝠翅，少年佐助，斑，黑色羽翼，自来也，大蛇佐助，白色羽翼，寓言之子鸣人，我爱罗，沙之葫，超现代钢甲翅").split("，");
   return as.config.getlose(_loc1_[random(_loc1_.length)]);
}
function paiback(ret)
{
   if(!isNaN(ret.balance))
   {
      if(ret.balance >= 10)
      {
         B0._visible = !_global.ddbback[0];
      }
      if(ret.balance >= 100)
      {
         B1._visible = !_global.ddbback[1];
      }
      if(ret.balance >= 1000)
      {
         B2._visible = !_global.ddbback[2];
      }
      if(ret.balance >= 3000)
      {
         B3._visible = !_global.ddbback[3];
      }
      if(ret.balance >= 5000)
      {
         B4._visible = !_global.ddbback[4];
      }
      if(ret.balance >= 7000)
      {
         B5._visible = !_global.ddbback[5];
      }
      if(ret.balance >= 10000)
      {
         B6._visible = !_global.ddbback[6];
      }
   }
}
var arrback = [];
arrback[0] = [{id:"幸运石",max:1},fashion()];
arrback[1] = [{id:"幸运石",max:2},{id:"双倍经验",max:1}];
arrback[2] = [{id:"幸运石",max:5},{id:"钻石",max:10},{id:"晶矿",max:20},{id:"十字架",max:10},{id:"双倍经验",max:1},{id:"改名卷",max:1}];
arrback[3] = [{id:"幸运石",max:10},as.config.getlose("霸王弓"),as.config.getlose("魔王刀"),as.config.getlose("娜娜的护身符"),{id:"十字架",max:20},{id:"双倍经验",max:2}];
arrback[4] = [as.config.getlose("小勇士称号"),{id:"幸运石",max:20},{id:"钻石",max:50},{id:"晶矿",max:100},{id:"十字架",max:30},{id:"双倍经验",max:3},{id:"改名卷",max:1}];
arrback[5] = [as.config.getlose("紫龙刀"),as.config.getlose("紫蛟弓"),{id:"钱袋",max:1},{id:"灵魂药剂",max:1},{id:"魔石",max:10},{id:"改名卷",max:1},{id:"十字架",max:40},{id:"幸运石",max:20},{id:"钻石",max:50},{id:"晶矿",max:100}];
arrback[6] = [as.config.getlose("铁杆粉丝称号"),as.config.getlose("火龙剑"),as.config.getlose("火蛟弓"),{id:"钱袋",max:1},{id:"灵魂药剂",max:1},{id:"魔石",max:10},{id:"改名卷",max:1},{id:"十字架",max:40},{id:"幸运石",max:20},{id:"钻石",max:50},{id:"晶矿",max:100},as.config.getlose("天界掉落的护身符")];
var _bossloseitem = ",寒铁头盔,寒铁盔甲,寒铁手套,寒铁鞋子,寒铁肩膀,寒铁哀伤,火热哀伤,坚甲哀伤,神秘哀伤,黑妖头盔,黑妖盔甲,黑妖手套,黑妖鞋子,黑妖肩膀,黑妖弓,火热妖弓,坚甲妖弓,神秘妖弓,防御宝石,恢复宝石,魔法宝石,神气宝石,生命宝石,天界掉落的护身符,寒铁之翼,火热之翼,坚甲之翼,神秘之翼,";
var _i = 0;
while(_i < 7)
{
   this["T" + _i].text = !_global.ddbback[_i] ? "暂未领取" : "已领取";
   this["B" + _i]._visible = false;
   this["B" + _i].onPress = function()
   {
      var _loc4_ = Number(this._name.substr(1));
      var _loc5_ = arrback[_loc4_].length;
      var _loc3_ = 0;
      while(_loc3_ < _loc5_)
      {
         _global.item.addinbag(arrback[_loc4_][_loc3_]);
         if(_bossloseitem.indexOf("," + arrback[_loc4_][_loc3_].id + ",") > -1 && _global.bossdie[1] == 0)
         {
            _global.bossdie[1] = _global.bossdie[1] + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      This["T" + this._name.substr(1)].text = "已领取";
      _global.ddbback[_loc4_] = true;
      _global.gameSave();
      this._visible = false;
   };
   _i++;
}
_global.bridge.getTotalPaiedFun(this,paiback,null);
