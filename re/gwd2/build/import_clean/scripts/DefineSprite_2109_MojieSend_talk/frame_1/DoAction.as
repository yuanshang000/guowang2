var This = this;
B._visible = false;
for(var z in _global.item.bag)
{
   if(_global.item.bag[z].name == "魔界船票")
   {
      B._visible = true;
      stop();
      break;
   }
}
