var gvalObj = new Object();
gvalObj.obj;
gvalObj.ok;
gvalObj.error;
gvalObj.run = function(target, _obj)
{
   this.obj = _obj;
   var _loc2_ = new Object();
   _loc2_.owner = this;
   _loc2_.onLoadInit = function(clip)
   {
      this.owner.adRequest(clip);
      this.mlder.removeListener(this);
      false;
   };
   _loc2_.onLoadError = function()
   {
   };
   var _loc3_ = new MovieClipLoader();
   _loc2_.mlder = _loc3_;
   _loc3_.addListener(_loc2_);
   _loc3_.loadClip(this.adFile(),target);
};
gvalObj.delegate = function(scope, handler)
{
   return function()
   {
      return handler.apply(scope,arguments);
   };
};
gvalObj.adRequest = function(clip)
{
   clip.requestAds(this.obj,this.delegate(this,this.onAdResult));
};
gvalObj.adFile = function()
{
   var _loc3_ = "kwws=22sdjhdg51jrrjohv|qglfdwlrq1frp2sdjhdg2jrrjohylghrdgvoleudu|1vzi";
   var _loc2_ = _loc3_.split("");
   _loc3_ = "";
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_ += String.fromCharCode(_loc2_[_loc1_].charCodeAt(0) - 3);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
};
gvalObj.onAdResult = function(callbackObj)
{
   if(callbackObj.success)
   {
      var _loc2_ = callbackObj.ads[0].getAdPlayerMovieClip();
      _loc2_.setX(0);
      _loc2_.setY(0);
      _loc2_.load();
      _loc2_.onAdEvent = mx.utils.Delegate.create(this,this.doOnAdEvent);
      _loc2_.playAds();
      this.ok();
   }
   else
   {
      this.error();
   }
};
gvalObj.doOnAdEvent = function(e)
{
};
