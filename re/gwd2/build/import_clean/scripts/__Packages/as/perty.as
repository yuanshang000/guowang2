class as.perty extends Object
{
   var value = new Object();
   var valuex = new Object();
   function perty()
   {
      super();
      this.value.lv = [0,0,0];
      this.value.exp = [0,0,0];
      this.value.expmax = [0,0,0];
      this.value.hp = [0,0,0];
      this.value.mp = [0,0,0];
      this.value.hpmax = [0,0,0];
      this.value.mpmax = [0,0,0];
      this.value.rhp = [0,0,0];
      this.value.rmp = [0,0,0];
      this.value.atk = [0,0,0];
      this.value.def = [0,0,0];
      this.value.thump = [0,0,0];
      this.value.miss = [0,0,0];
      this.value.spx = [0,0,0];
      this.value.spy = [0,0,0];
      this.value.speed = [20,30,50];
      for(var _loc3_ in this.value)
      {
         this.valuex[_loc3_] = 0;
      }
      false;
   }
   function getvalue($perty)
   {
      return int((this.addset($perty) + this.valuex[$perty]) * 100) / 100;
   }
   function addset($perty)
   {
      return this.value[$perty][0] + this.value[$perty][1] + this.value[$perty][2];
   }
   function upset($perty, $max)
   {
      var _loc2_ = this[$perty] + $max;
      _loc2_ = _loc2_ >= 0 ? _loc2_ : 0;
      if($perty == "hp" && _loc2_ > 15000)
      {
         _loc2_ = 15000;
      }
      this.value[$perty][0] = int(Math.random() * _loc2_);
      this.value[$perty][1] = int(Math.random() * (_loc2_ - this.value[$perty][0]));
      this.value[$perty][2] = int((_loc2_ - this.value[$perty][0] - this.value[$perty][1]) * 100) / 100;
      false;
   }
   function get lv()
   {
      return this.addset("lv");
   }
   function set lv($max)
   {
      this.upset("lv",$max);
   }
   function get exp()
   {
      return this.addset("exp");
   }
   function set exp($max)
   {
      this.upset("exp",$max);
   }
   function get expmax()
   {
      return this.addset("expmax");
   }
   function set expmax($max)
   {
      this.upset("expmax",$max);
   }
   function get hp()
   {
      return this.addset("hp");
   }
   function set hp($max)
   {
      this.upset("hp",$max);
   }
   function get mp()
   {
      return this.addset("mp");
   }
   function set mp($max)
   {
      this.upset("mp",$max);
   }
   function get hpmax()
   {
      return this.addset("hpmax");
   }
   function set hpmax($max)
   {
      this.upset("hpmax",$max);
   }
   function get mpmax()
   {
      return this.addset("mpmax");
   }
   function set mpmax($max)
   {
      this.upset("mpmax",$max);
   }
   function get rhp()
   {
      return this.addset("rhp");
   }
   function set rhp($max)
   {
      this.upset("rhp",$max);
   }
   function get rmp()
   {
      return this.addset("rmp");
   }
   function set rmp($max)
   {
      this.upset("rmp",$max);
   }
   function get atk()
   {
      return this.addset("atk");
   }
   function set atk($max)
   {
      this.upset("atk",$max);
   }
   function get def()
   {
      return this.addset("def");
   }
   function set def($max)
   {
      this.upset("def",$max);
   }
   function get thump()
   {
      return this.addset("thump");
   }
   function set thump($max)
   {
      this.upset("thump",$max);
   }
   function get miss()
   {
      return this.addset("miss");
   }
   function set miss($max)
   {
      this.upset("miss",$max);
   }
   function get spx()
   {
      var _loc2_ = this.addset("spx") * (this.getvalue("speed") / 200);
      _loc2_ = _loc2_ >= 5 ? (_loc2_ <= 15 ? _loc2_ : 15) : 5;
      return _loc2_;
   }
   function set spx($max)
   {
      this.upset("spx",$max);
   }
   function get spy()
   {
      var _loc2_ = this.addset("spy") * (this.getvalue("speed") / 200);
      _loc2_ = _loc2_ >= 3 ? (_loc2_ <= 9 ? _loc2_ : 9) : 3;
      return _loc2_;
   }
   function set spy($max)
   {
      this.upset("spy",$max);
   }
   function get speed()
   {
      return this.addset("speed");
   }
   function set speed($max)
   {
      this.upset("speed",$max);
   }
}
