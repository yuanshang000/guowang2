for(var z in this)
{
   if(this[z] != This && this[z]._name.indexOf("_") > -1)
   {
      this[z]._visible = _global.imap["get"](this[z]._name).been == undefined;
   }
}
mc._visible = _global.imap.y == 3;
mc.gotoAndStop(_global.imap.x + 1);
