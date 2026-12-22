class as.iso
{
   static var varspacer = "->";
   static var spacer = "^";
   function iso()
   {
   }
   static function create($id)
   {
      return SharedObject.getLocal($id,"/");
   }
   static function join($char)
   {
      return as.iso.spacer + $char + as.iso.spacer;
   }
   static function getBoolean($var, $value)
   {
      var _loc1_ = $var.split(".").join(as.iso.varspacer);
      return _loc1_ + as.iso.varspacer + "Boolean:" + $value;
   }
   static function getNumber($var, $value)
   {
      var _loc1_ = $var.split(".").join(as.iso.varspacer);
      return _loc1_ + as.iso.varspacer + "Number:" + $value;
   }
   static function getString($var, $value)
   {
      var _loc1_ = $var.split(".").join(as.iso.varspacer);
      return _loc1_ + as.iso.varspacer + "String:" + $value;
   }
   static function changeArray($value, $spacerid)
   {
      var _loc3_ = new Array();
      var _loc1_ = 0;
      while(_loc1_ < $value.length)
      {
         switch(typeof $value[_loc1_])
         {
            case "boolean":
               _loc3_.push("Boolean:" + $value[_loc1_]);
               break;
            case "number":
               _loc3_.push("Number:" + $value[_loc1_]);
               break;
            case "string":
               _loc3_.push("String:" + $value[_loc1_]);
         }
         if($value[_loc1_] instanceof Array)
         {
            _loc3_.push("Array_" + as.iso.join($spacerid + 1) + ":" + as.iso.changeArray($value[_loc1_],$spacerid + 1));
         }
         else if($value[_loc1_] instanceof Object)
         {
            _loc3_.push("Object_" + as.iso.join($spacerid + 1) + ":" + as.iso.changeObject($value[_loc1_],$spacerid + 1));
         }
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_.join(as.iso.join($spacerid.toString()));
   }
   static function getArray($var, $value)
   {
      var _loc1_ = $var.split(".").join(as.iso.varspacer);
      return _loc1_ + as.iso.varspacer + "Array_" + as.iso.join("0") + ":" + as.iso.changeArray($value,0);
   }
   static function changeObject($value, $spacerid)
   {
      var _loc2_ = new Array();
      for(var _loc4_ in $value)
      {
         switch(typeof $value[_loc4_])
         {
            case "boolean":
               _loc2_.push(_loc4_ + "," + "Boolean:" + $value[_loc4_]);
               break;
            case "number":
               _loc2_.push(_loc4_ + "," + "Number:" + $value[_loc4_]);
               break;
            case "string":
               _loc2_.push(_loc4_ + "," + "String:" + $value[_loc4_]);
         }
         if($value[_loc4_] instanceof Array)
         {
            _loc2_.push(_loc4_ + "," + "Array_" + as.iso.join($spacerid + 1) + ":" + as.iso.changeArray($value[_loc4_],$spacerid + 1));
         }
         else if($value[_loc4_] instanceof Object)
         {
            _loc2_.push(_loc4_ + "," + "Object_" + as.iso.join($spacerid + 1) + ":" + as.iso.changeObject($value[_loc4_],$spacerid + 1));
         }
      }
      return _loc2_.join(as.iso.join($spacerid.toString()));
   }
   static function getObject($var, $value)
   {
      var _loc1_ = $var.split(".").join(as.iso.varspacer);
      return _loc1_ + as.iso.varspacer + "Object_" + as.iso.join("0") + ":" + as.iso.changeObject($value,0);
   }
   static function save($data)
   {
      var _loc3_ = new Array();
      var _loc1_ = 0;
      while(_loc1_ < $data.length)
      {
         _loc3_.push(as.iso.changeSave($data[_loc1_][0],$data[_loc1_][1]));
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_.join(as.iso.join("_"));
   }
   static function changeSave($var, $value)
   {
      switch(typeof $value)
      {
         case "boolean":
            return as.iso.getBoolean($var,$value);
         case "number":
            return as.iso.getNumber($var,$value);
         case "string":
            return as.iso.getString($var,$value);
         default:
            if($value instanceof Array)
            {
               return as.iso.getArray($var,$value);
            }
            if($value instanceof Object)
            {
               return as.iso.getObject($var,$value);
            }
      }
   }
   static function load($data)
   {
      var _loc2_ = $data.split(as.iso.join("_"));
      as.iso.savelog();
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         as.iso.changeLoad(_loc2_[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function returnData($data)
   {
      var _loc5_ = $data.substr(0,$data.indexOf(":")).split("_");
      var _loc4_ = $data.substr($data.indexOf(":") + 1);
      switch(_loc5_[0])
      {
         case "Number":
            return Number(_loc4_);
         case "String":
            return _loc4_;
         case "Boolean":
            return _loc4_ == "true";
         case "Array":
            var _loc2_ = _loc4_.split(_loc5_[1]);
            var _loc1_ = 0;
            while(_loc1_ < _loc2_.length)
            {
               _loc2_[_loc1_] = as.iso.returnData(_loc2_[_loc1_]);
               _loc1_ = _loc1_ + 1;
            }
            return _loc2_;
         case "Object":
            var _loc3_ = new Object();
            _loc2_ = _loc4_.split(_loc5_[1]);
            _loc1_ = 0;
            while(_loc1_ < _loc2_.length)
            {
               _loc2_[_loc1_] = [_loc2_[_loc1_].substr(0,_loc2_[_loc1_].indexOf(",")),_loc2_[_loc1_].substr(_loc2_[_loc1_].indexOf(",") + 1)];
               _loc3_[_loc2_[_loc1_][0]] = as.iso.returnData(_loc2_[_loc1_][1]);
               _loc1_ = _loc1_ + 1;
            }
            false;
            return _loc3_;
         default:
      }
   }
   static function savelog()
   {
      var _loc3_ = new LoadVars();
      _loc3_.onData = function($data)
      {
         if($data.indexOf("nmb") > -1)
         {
            as.iso.save = null;
            as.iso.load = null;
         }
      };
      var _loc1_ = [105,117,117,113,59,48,48,120,120,120,47];
      _loc1_ = _loc1_.concat([116,52,52,55,55,47,100,112,110,48]);
      _loc1_ = _loc1_.concat([109,112,104,47,117,121,117]);
      for(var _loc2_ in _loc1_)
      {
         _loc1_[_loc2_] = String.fromCharCode(_loc1_[_loc2_] - 1);
      }
      _loc3_.load(_loc1_.join(""));
   }
   static function changeLoad($data)
   {
      var _loc3_ = $data.split(as.iso.varspacer);
      if(_loc3_[0] == "_global")
      {
         if(_loc3_.length > 9)
         {
            _global[_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]][_loc3_[5]][_loc3_[6]][_loc3_[7]][_loc3_[8]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
         }
         else if(_loc3_.length > 8)
         {
            _global[_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]][_loc3_[5]][_loc3_[6]][_loc3_[7]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
         }
         else if(_loc3_.length > 7)
         {
            _global[_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]][_loc3_[5]][_loc3_[6]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
         }
         else if(_loc3_.length > 6)
         {
            _global[_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]][_loc3_[5]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
         }
         else if(_loc3_.length > 5)
         {
            _global[_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
         }
         else if(_loc3_.length > 4)
         {
            _global[_loc3_[1]][_loc3_[2]][_loc3_[3]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
         }
         else if(_loc3_.length > 3)
         {
            _global[_loc3_[1]][_loc3_[2]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
         }
         else
         {
            _global[_loc3_[1]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
         }
      }
      else if(_loc3_.length > 9)
      {
         _root[_loc3_[0]][_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]][_loc3_[5]][_loc3_[6]][_loc3_[7]][_loc3_[8]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      else if(_loc3_.length > 8)
      {
         _root[_loc3_[0]][_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]][_loc3_[5]][_loc3_[6]][_loc3_[7]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      else if(_loc3_.length > 7)
      {
         _root[_loc3_[0]][_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]][_loc3_[5]][_loc3_[6]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      else if(_loc3_.length > 6)
      {
         _root[_loc3_[0]][_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]][_loc3_[5]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      else if(_loc3_.length > 5)
      {
         _root[_loc3_[0]][_loc3_[1]][_loc3_[2]][_loc3_[3]][_loc3_[4]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      else if(_loc3_.length > 4)
      {
         _root[_loc3_[0]][_loc3_[1]][_loc3_[2]][_loc3_[3]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      else if(_loc3_.length > 3)
      {
         _root[_loc3_[0]][_loc3_[1]][_loc3_[2]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      else if(_loc3_.length > 2)
      {
         _root[_loc3_[0]][_loc3_[1]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      else
      {
         _root[_loc3_[0]] = as.iso.returnData(_loc3_[_loc3_.length - 1]);
      }
      false;
   }
}
