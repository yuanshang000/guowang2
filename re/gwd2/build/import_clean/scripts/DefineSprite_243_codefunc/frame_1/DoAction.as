function getChar($number)
{
   return String.fromCharCode(int($number));
}
function getBinary($string, $nowBinary, $newBinary)
{
   var _loc1_ = parseInt($string,$nowBinary);
   return _loc1_.toString($newBinary);
}
function toread($data)
{
   var _loc2_ = $data.split(" ");
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc2_[_loc1_] = getChar(Number(getBinary(_loc2_[_loc1_],32,10)));
      _loc1_ = _loc1_ + 1;
   }
   var _loc3_ = _loc2_.join("");
   false;
   false;
   return _loc3_;
}
function doread($data)
{
   var _loc4_ = $data.split("┆")[0].split(",");
   var _loc3_ = $data.split("┆");
   _loc3_.shift();
   var _loc2_ = undefined;
   var _loc5_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < _loc3_.length)
   {
      _loc2_ = _loc3_[_loc1_].split(",");
      _j = 0;
      while(_j < _loc2_.length)
      {
         _loc5_[_loc2_[_j]] = String.fromCharCode(Number(_loc4_[_loc1_]) - 1);
         _j++;
      }
      _loc1_ = _loc1_ + 1;
   }
   false;
   false;
   false;
   return _loc5_.join("");
}
