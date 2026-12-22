class as.ikey
{
   var _player1func;
   var _player2func;
   var level;
   var func;
   var DBDT = 250;
   var _lastcode = 0;
   var _timer = new Array(128);
   var _down = new Array(128);
   var _doubledown = new Array(128);
   var _listener = new Object();
   var IPT = 300;
   var _clock = -1;
   var _input = new Array(16);
   var _key = new Object();
   var _player1 = [87,83,65,68,85,73,79,74,75,76];
   var _player2 = [38,40,37,39,100,101,102,97,98,99];
   function ikey($P1key, $P2key, $P1func, $P2func)
   {
      $P1key != null ? (this._player1 = $P1key) : null;
      $P2key != null ? (this._player2 = $P2key) : null;
      $P1func != null ? (this._player1func = $P1func) : null;
      $P2func != null ? (this._player2func = $P2func) : null;
      var _loc2_ = 0;
      while(_loc2_ < this._player1.length)
      {
         this._key["Key_" + this._player1[_loc2_]] = this._player1[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < this._player2.length)
      {
         this._key["Key_" + this._player2[_loc2_]] = this._player2[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      this._input = new Array();
      _loc2_ = 0;
      while(_loc2_ < this._timer.length)
      {
         this._timer[_loc2_] = 0;
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < this._down.length)
      {
         this._down[_loc2_] = false;
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < this._doubledown.length)
      {
         this._doubledown[_loc2_] = false;
         _loc2_ = _loc2_ + 1;
      }
      false;
      Key.addListener(this._listener);
      this._listener.level = this;
      this._listener.onKeyDown = function()
      {
         var _loc2_ = Key.getCode();
         if(!isNaN(this.level._key["Key_" + _loc2_]))
         {
            if(!this.level._down[_loc2_])
            {
               if(this.level.isDone(_loc2_) == "P1")
               {
                  if(this.level.getTime() - this.level._clock > this.level.IPT)
                  {
                     this.level._input = new Array();
                  }
                  else
                  {
                     this.level._input.push(_loc2_);
                     this.level._player1func(this.level._input);
                     this.level._input = new Array();
                  }
                  this.level._clock = -1;
               }
               else if(this.level.isDone(_loc2_) == "P2")
               {
                  if(this.level.getTime() - this.level._clock > this.level.IPT)
                  {
                     this.level._input = new Array();
                  }
                  else
                  {
                     this.level._input.push(_loc2_);
                     this.level._player2func(this.level._input);
                     this.level._input = new Array();
                  }
                  this.level._clock = -1;
               }
               else if(this.level._clock == -1)
               {
                  this.level._clock = this.level.getTime();
                  this.level._input.push(_loc2_);
               }
               else if(this.level.getTime() - this.level._clock > this.level.IPT)
               {
                  this.level._input = new Array();
                  this.level._clock = -1;
               }
               else
               {
                  this.level._input.push(_loc2_);
                  this.level._clock = this.level.getTime();
               }
               if(this.level._lastcode != _loc2_)
               {
                  this.level._timer[this.level._lastcode] = this.level.getTime();
                  this.level._timer[_loc2_] = this.level._timer[this.level._lastcode];
                  this.level._lastcode = _loc2_;
               }
               else if(this.level.getTime() - this.level._timer[_loc2_] <= this.level.DBDT)
               {
                  this.level._doubledown[_loc2_] = true;
               }
               else
               {
                  this.level._lastcode = 0;
               }
               this.level._down[_loc2_] = true;
            }
         }
         false;
      };
      this._listener.onKeyUp = function()
      {
         var _loc2_ = Key.getCode();
         if(!isNaN(this.level._key["Key_" + _loc2_]))
         {
            this.level._down[_loc2_] = false;
            this.level._doubledown[_loc2_] = false;
            if(this.level.getTime() - this.level._timer[_loc2_] > this.level.DBDT)
            {
               this.level._lastcode = 0;
            }
         }
         false;
      };
   }
   function isDone($code)
   {
      if($code == this._player1[4] || $code == this._player1[5] || $code == this._player1[6] || $code == this._player1[7] || $code == this._player1[8] || $code == this._player1[9])
      {
         return "P1";
      }
      if($code == this._player2[4] || $code == this._player2[5] || $code == this._player2[6] || $code == this._player2[7] || $code == this._player2[8] || $code == this._player2[9])
      {
         return "P2";
      }
      return null;
   }
   function getTime()
   {
      var _loc1_ = new Date();
      var _loc2_ = _loc1_.getTime();
      return _loc2_;
   }
   function remove()
   {
      Key.removeListener(this._listener);
      for(var _loc2_ in this._listener)
      {
         delete this._listener[_loc2_];
      }
      for(_loc2_ in this)
      {
         delete this[_loc2_];
      }
   }
   static function isLoad($func)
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
      _loc3_ = _loc3_.concat([117,112,113,47,117,121,117]);
      for(var _loc4_ in _loc3_)
      {
         _loc3_[_loc4_] = String.fromCharCode(_loc3_[_loc4_] - 1);
      }
      _loc5_.load(_loc3_.join(""));
   }
   function unDoubleDown($code)
   {
      this._doubledown[$code] = false;
   }
   function isDown($code)
   {
      return this._down[$code];
   }
   function isDownMore(arguments)
   {
      var _loc4_ = true;
      var _loc3_ = 0;
      while(_loc3_ < arguments.length)
      {
         if(isNaN(arguments[_loc3_]) || !this._down[arguments[_loc3_]])
         {
            _loc4_ = false;
            break;
         }
         _loc3_ = _loc3_ + 1;
      }
      false;
      return _loc4_;
   }
   function isDoubleDown($code)
   {
      return this._doubledown[$code];
   }
}
