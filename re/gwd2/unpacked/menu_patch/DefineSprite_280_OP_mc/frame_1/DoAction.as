play();
// 离线版：开场动漫任意点击跳过到 1609 帧（原版停顿点）
this.onMouseDown = function()
{
   this.onMouseDown = null;
   this.gotoAndStop(1609);
};
