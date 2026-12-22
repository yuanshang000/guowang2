function adsY()
{
   var _loc1_ = new Date();
   var _loc2_ = _loc1_.getFullYear();
   false;
   return _loc2_;
}
function adsM()
{
   var _loc1_ = new Date();
   var _loc2_ = _loc1_.getMonth();
   false;
   return _loc2_ + 1;
}
function adsD()
{
   var _loc1_ = new Date();
   var _loc2_ = _loc1_.getDate();
   false;
   return _loc2_;
}
function adsT()
{
   return (adsY() > 2012 || adsY() == 2012 && adsM() > 1) && adsD() != _parent.adso.data.day;
}
