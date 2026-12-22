play();
_global.stopSound("MenuMp3");
// 离线版：点击跳过标题动画
this.onMouseDown = function()
{
   this.onMouseDown = null;
   this.gotoAndStop(this._totalframes);
};
