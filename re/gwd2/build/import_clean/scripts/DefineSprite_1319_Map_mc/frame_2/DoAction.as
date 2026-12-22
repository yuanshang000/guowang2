for(var z in this)
{
   if(this[z] != This && this[z]._name.indexOf("_") > -1)
   {
      this[z].gotoAndStop(!_global.imap["get"](this[z]._name).been ? 2 : 1);
   }
}
mc._visible = _global.imap.y == 0;
mc.gotoAndStop(_global.imap.x + 1);
