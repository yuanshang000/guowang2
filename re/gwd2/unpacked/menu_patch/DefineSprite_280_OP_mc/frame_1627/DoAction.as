stop();
delete this.onMouseDown;
M.gotoAndStop(1);
M.onRollOver = function()
{
   _global.playSound("SelectMp3");
   this.gotoAndStop(2);
};
M.onRollOut = function()
{
   this.gotoAndStop(1);
};
M.onPress = function()
{
   _global.player.select = 0;
   enterbtn._x = this._x;
   enterbtn._visible = true;
   this.gotoAndStop(3);
   this.enabled = false;
   G.gotoAndStop(1);
   G.enabled = true;
};
G.gotoAndStop(1);
G.onRollOver = function()
{
   _global.playSound("SelectMp3");
   this.gotoAndStop(2);
};
G.onRollOut = function()
{
   this.gotoAndStop(1);
};
G.onPress = function()
{
   _global.player.select = 1;
   enterbtn._x = this._x;
   enterbtn._visible = true;
   this.gotoAndStop(3);
   this.enabled = false;
   M.gotoAndStop(1);
   M.enabled = true;
};
enterbtn._visible = false;
enterbtn.onRollOver = function()
{
   _global.playSound("OverMp3");
};
enterbtn.onPress = function()
{
   _global.playSound("ClickMp3");
   nextFrame();
};
