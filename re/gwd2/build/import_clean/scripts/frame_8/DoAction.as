stop();
if(Net)
{
   islogFunc({type:"shop_get",callbackfunc:shopcallback});
}
if(Formatting)
{
   switch(_global.player.select)
   {
      case 0:
         _global.item.addinbag(as.config.getlose("木剑"));
         _global.item.addinbag(as.config.getlose("新兵发型"));
         _global.item.addinbag(as.config.getlose("新兵皮靴"));
         _global.item.addinbag(as.config.getlose("新兵手套"));
         _global.item.addinbag(as.config.getlose("新兵皮甲"));
         _global.player.equip.weapon = "木剑_0";
         _global.player.equip.head = "新兵发型_0";
         _global.player.equip.gloves = "新兵手套_0";
         _global.player.equip.shoes = "新兵皮靴_0";
         _global.player.equip.coat = "新兵皮甲_0";
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.weapon],false);
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.head],false);
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.gloves],false);
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.shoes],false);
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.coat],false);
         _global.player.hp = _global.player.getvalue("hpmax") - _global.player.hp;
         _global.player.mp = _global.player.getvalue("mpmax") - _global.player.mp;
         break;
      case 1:
         _global.item.addinbag(as.config.getlose("猎户弓"));
         _global.item.addinbag(as.config.getlose("猎户发型"));
         _global.item.addinbag(as.config.getlose("猎户皮靴"));
         _global.item.addinbag(as.config.getlose("猎户手套"));
         _global.item.addinbag(as.config.getlose("猎户皮甲"));
         _global.player.equip.weapon = "猎户弓_0";
         _global.player.equip.head = "猎户发型_0";
         _global.player.equip.gloves = "猎户手套_0";
         _global.player.equip.shoes = "猎户皮靴_0";
         _global.player.equip.coat = "猎户皮甲_0";
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.weapon],false);
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.head],false);
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.gloves],false);
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.shoes],false);
         _global.item.merge(_global.player,_global.item.bag[_global.player.equip.coat],false);
         _global.player.hp = _global.player.getvalue("hpmax") - _global.player.hp;
         _global.player.mp = _global.player.getvalue("mpmax") - _global.player.mp;
   }
   _global.item.addinbag({id:"小型治疗药剂",max:10});
   _global.item.addinbag({id:"小型魔法药剂",max:10});
   _global.item.addinbag({id:"回城卷[新手村]",max:5});
   _global.item.addinbag({id:"红宝石",max:50});
   _global.item.addinbag({id:"锻造铁",max:30});
   _global.item.addinbag({id:"助融剂",max:30});
   _global.item.addinbag({id:"十字架",max:10});
   attachNote("NewNote")._x = -8;
   if(_global.player.pet.select == 0)
   {
      _global.player.hpmax *= 0.05;
      _global.player.hp = _global.player.getvalue("hpmax");
   }
   else if(_global.player.pet.select == 1)
   {
      _global.player.speed = 20;
   }
   else if(_global.player.pet.select == 2)
   {
      _global.player.mpmax *= 0.05;
      _global.player.mp = _global.player.getvalue("mpmax");
   }
   else if(_global.player.pet.select == 3)
   {
      _global.player.def = 10;
   }
}
_global.gold.max = _global.gold.getvalue();
_global.place.max = _global.place.getvalue();
