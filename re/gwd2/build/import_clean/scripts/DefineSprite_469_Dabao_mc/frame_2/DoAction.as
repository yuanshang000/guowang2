function func()
{
   textT.text = no + 1 + ".<font color=\"#" + (_global.gold.getvalue() < mon[no] ? "cccccc" : "007800") + "\">" + arr[no] + "</font><font size=\"12\"> <font color=\"#ff9900\">$" + mon[no] + "</font> " + (_global.imap["get"]("map_2_" + no).cd <= 0 ? "</font>" : "<font color=\"#9900ff\">冷却[<font color=\"#0066ff\">" + dater(_global.imap["get"]("map_2_" + no).cd) + "</font>]</font></font>");
   textT.text += "\n\n介绍：\n　　" + _global.imap["get"]("map_2_" + no).text;
}
stop();
yesbtn._visible = _global.imap["get"]("map_2_" + no).cd == 0;
yesbtn.onPress = function()
{
   _global.playSound("GoldMp3");
   _global.gold.value = - mon[no];
   nextFrame();
};
nobtn.onPress = function()
{
   prevFrame();
};
