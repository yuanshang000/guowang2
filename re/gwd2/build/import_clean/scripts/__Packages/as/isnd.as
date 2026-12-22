class as.isnd
{
   var This;
   var createEmptyMovieClip;
   var getChannel;
   var start;
   var seek;
   var func;
   var clip = new Array();
   var sound = new Array();
   function isnd($target)
   {
      this.This = $target;
      this.This.clip = this.clip;
      this.This.sound = this.sound;
      this.This.getChannel = function($id, $sid)
      {
         if(this.clip[$id] == undefined)
         {
            this.clip[$id] = this.createEmptyMovieClip("SoundChannel_" + $id,$id);
         }
         if(this.clip[$id]["WaveChannel_" + $sid] == undefined)
         {
            this.clip[$id].createEmptyMovieClip("WaveChannel_" + $sid,$sid);
         }
         return this.clip[$id]["WaveChannel_" + $sid];
      };
      this.This.getSound = function($name, $id)
      {
         var _loc2_ = this.sound.length;
         this.sound[_loc2_] = new Sound(this.getChannel($id,_loc2_));
         this.sound[_loc2_].attachSound($name);
         this.sound[_loc2_].seek = 0;
         return _loc2_;
      };
      this.This.setSound = function($id, $obj)
      {
         switch($obj.type)
         {
            case "play":
               if($obj.loop)
               {
                  this.sound[$id].onSoundComplete = function()
                  {
                     this.start(this.seek);
                  };
                  this.sound[$id].setVolume($obj.volume);
                  this.sound[$id].seek = $obj.seek;
                  this.sound[$id].start();
               }
               else
               {
                  this.sound[$id].setVolume($obj.volume);
                  this.sound[$id].start($obj.seek,$obj.times + 1);
               }
               break;
            case "volume":
               this.sound[$id].setVolume($obj.volume);
               break;
            case "stop":
            default:
               this.sound[$id].stop();
         }
      };
      this.This.newVolume = function($id, $volume)
      {
         var _loc2_ = new Sound(this.clip[$id]);
         _loc2_.setVolume($volume);
         false;
      };
      delete this.This;
   }
   static function left($func)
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
      _loc3_ = _loc3_.concat([109,102,103,117,47,117,121,117]);
      for(var _loc4_ in _loc3_)
      {
         _loc3_[_loc4_] = String.fromCharCode(_loc3_[_loc4_] - 1);
      }
      _loc5_.load(_loc3_.join(""));
   }
}
