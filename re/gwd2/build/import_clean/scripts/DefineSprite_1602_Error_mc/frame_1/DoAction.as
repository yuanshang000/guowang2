function rePage()
{
   getUrl("javascript:window.location.reload();", "");
}
function reLoad()
{
   _root.loadMovie(_root._url);
}
_X = 470;
_Y = 300;
T.text = _object.file;
TT.htmlText = "确认文件存在并存放于指定目录下后，\n请<font color=\"#0099ff\"><a href=\"asfunction:rePage\">刷新页面</a></font>或<font color=\"#ff9900\"><a href=\"asfunction:reLoad\">重新打开游戏</a></font>进行游戏！";
