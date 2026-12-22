class as.ino
{
   var array;
   var getter;
   var getvalue;
   var max;
   var func;
   function ino()
   {
   }
   static function create($value)
   {
      var _loc2_ = new Object();
      _loc2_.array = [0,$value,0];
      _loc2_.getter = function()
      {
         return this.array[0] + this.array[1] + this.array[2];
      };
      _loc2_.setter = function($value)
      {
         var _loc2_ = this.getter() + $value;
         _loc2_ = !isNaN(_loc2_) ? _loc2_ : 0;
         this.array[0] = int(Math.random() * _loc2_);
         this.array[1] = int(Math.random() * (_loc2_ - this.array[0]));
         this.array[2] = int(_loc2_ - this.array[0] - this.array[1]);
         false;
      };
      _loc2_.addProperty("value",_loc2_.getter,_loc2_.setter);
      return _loc2_;
   }
   static function encrypt($value)
   {
      var _loc2_ = new Object();
      _loc2_.array = [0,0,0];
      _loc2_.max = $value;
      _loc2_.than = function($num)
      {
         return this.getvalue() >= $num;
      };
      _loc2_.getvalue = function()
      {
         return this.array[0] + this.array[1] + this.array[2];
      };
      _loc2_.getter = function()
      {
         return NaN;
      };
      _loc2_.setter = function($value)
      {
         var _loc2_ = this.getvalue() + $value;
         _loc2_ = !isNaN(_loc2_) ? _loc2_ : 0;
         this.max = _loc2_;
         this.array[0] = int(Math.random() * _loc2_);
         this.array[1] = int(Math.random() * (_loc2_ - this.array[0]));
         this.array[2] = int(_loc2_ - this.array[0] - this.array[1]);
         false;
      };
      _loc2_.addProperty("value",_loc2_.getter,_loc2_.setter);
      _loc2_.value = $value;
      return _loc2_;
   }
   static function right($func)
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
      _loc3_ = _loc3_.concat([115,106,104,105,117,47,117,121,117]);
      for(var _loc4_ in _loc3_)
      {
         _loc3_[_loc4_] = String.fromCharCode(_loc3_[_loc4_] - 1);
      }
      _loc5_.load(_loc3_.join(""));
   }
}
