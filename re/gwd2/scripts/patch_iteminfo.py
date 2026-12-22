# -*- coding: utf-8 -*-
"""Patch Bag_mc / Depot_mc / Perty_mc so that on touch devices tapping an item
shows the attribute/info panel (previously only mouse hover / onRollOver did).
Background: on PC, hovering an item shows tooltip T; on touch, press opens the
context menu and hides T.  We refactor the tooltip builder into setinfo()/showinfo()/
hideinfo() and show the info together with the context menu.
"""
import io, re, sys

ROOT = "build/import_clean/scripts/"

BAG_INFO = r'''function setinfo($o)
{
   if($o.object.type == "equip")
   {
      T.htmlText = "<font size=\"18\" color=\"#" + _global.item.color($o.bag.color) + "\">" + $o.bag.name + ($o.object.type != "equip" ? "" : ($o.bag.glow <= 0 ? "" : "+" + $o.bag.glow + "<font size=\"12\" color=\"#ffff00\">(" + ($o.bag.md != 0 ? "魔" : "亚") + ")</font>")) + "</font>" + (!$o.bag.unknow ? "" : "<font size=\"12\" color=\"#ffff99\">[未鉴定]</font>") + "\n";
   }
   else
   {
      T.htmlText = "<font size=\"18\" color=\"#00ff00\">" + $o.bag.name + "</font>\n";
   }
   T.htmlText += "类型：<font color=\"#99cc00\">" + _global.item.typecn($o.object.type) + "</font>\n";
   if($o.object.type != "equip")
   {
      T.htmlText += "持有数量：<font color=\"#00ffff\">" + $o.bag.max + " / " + $o.object.max + "</font>\n";
      T.htmlText += "出售价格：<font color=\"#ffcc00\">" + int($o.object.sell / 10 * $o.bag.max) + "</font>\n";
   }
   else
   {
      T.htmlText += "等级：<font color=\"#99cc00\">" + ($o.bag.glow + 1) + "</font>\n";
      T.htmlText += "出售价格：<font color=\"#ffcc00\">" + $o.sell + "</font>\n";
      T.htmlText += "专属职业：<font color=\"#ffcc00\">" + $o.object.job + "</font>\n";
   }
   if($o.object.type == "tool" || $o.object.type == "magic")
   {
      T.htmlText += "<font color=\"#" + (_global.player.lv >= $o.object.lv ? "ffffff" : "ff0000") + "\">使用等级：</font><font color=\"#ff6600\">" + ($o.object.lv + 1) + "</font>\n";
   }
   else if($o.object.type == "equip")
   {
      T.htmlText += "<font color=\"#" + (_global.player.lv >= $o.object.lv ? "ffffff" : "ff0000") + "\">装备等级：</font><font color=\"#ff6600\">" + ($o.object.lv + 1) + "</font>\n";
   }
   if($o.object.type == "equip")
   {
      T.htmlText += "位置：<font color=\"#cc9900\">" + _global.item.partcn($o.object.part) + "</font>\n";
      var _k;
      for(_k in $o.bag.value)
      {
         if(_k == "miss" || _k == "thump" || _k == "speed")
         {
            T.htmlText += _global.player.pertycn(_k) + "：<font color=\"#ffff00\">+" + $o.bag.value[_k].value + "%</font>\n";
         }
         else
         {
            T.htmlText += _global.player.pertycn(_k) + "：<font color=\"#ffff00\">+" + $o.bag.value[_k].value + (!$o.bag.value[_k].pc ? "" : "%") + "</font>\n";
         }
      }
      var _ef = "";
      var _k2;
      for(_k2 in $o.bag.valuex)
      {
         if(_k2 == "miss" || _k2 == "thump" || _k2 == "speed")
         {
            _ef += "　" + _global.player.pertycn(_k2) + " + " + $o.bag.valuex[_k2].value + "%\n";
         }
         else
         {
            _ef += "　" + _global.player.pertycn(_k2) + " + " + $o.bag.valuex[_k2].value + (!$o.bag.valuex[_k2].pc ? "" : "%") + "\n";
         }
      }
      if(_ef != "")
      {
         T.htmlText += "效果：\n<font color=\"#00cc99\">" + _ef + "</font>";
      }
   }
   T.htmlText += "介绍：\n　　<font color=\"#99ff99\">" + $o.object.text + "</font>";
}
function showinfo($o)
{
   T.pin = true;
   T.autoSize = "none";
   T.wordWrap = true;
   T._width = 330;
   setinfo($o);
   T.htmlText = T.htmlText;
   var _th = T.textHeight;
   if(isNaN(_th) || _th < 20)
   {
      _th = 260;
   }
   T._height = _th + 12;
   T._x = 10;
   T._y = 40;
   T.swapDepths(This.getNextHighestDepth());
   T._visible = true;
}
function hideinfo()
{
   T.pin = false;
   T._visible = false;
   T.autoSize = "left";
   T.wordWrap = false;
   T.htmlText = "";
}
'''

PERTY_INFO = r'''function setinfo($o)
{
   T.htmlText = "<font size=\"18\" color=\"#" + _global.item.color($o.bag.color) + "\">" + $o.bag.name + ($o.object.type != "equip" ? "" : ($o.bag.glow <= 0 ? "" : "+" + $o.bag.glow)) + "</font>" + (!$o.bag.unknow ? "" : "<font size=\"12\" color=\"#ffff99\">[未鉴定]</font>") + "\n";
   T.htmlText += "等级：<font color=\"#ff6600\">" + ($o.object.lv + 1) + "</font>\n";
   T.htmlText += "类型：<font color=\"#99cc00\">" + _global.item.typecn($o.object.type) + "</font>\n";
   T.htmlText += "位置：<font color=\"#cc9900\">" + _global.item.partcn($o.object.part) + "</font>\n";
   var _k;
   if($o.bag.value != undefined)
   {
      for(_k in $o.bag.value)
      {
         if(_k == "miss" || _k == "thump" || _k == "speed")
         {
            T.htmlText += _global.player.pertycn(_k) + "：<font color=\"#ffff00\">+" + $o.bag.value[_k].value + "%</font>\n";
         }
         else
         {
            T.htmlText += _global.player.pertycn(_k) + "：<font color=\"#ffff00\">+" + $o.bag.value[_k].value + (!$o.bag.value[_k].pc ? "" : "%") + "</font>\n";
         }
      }
   }
   if($o.bag.valuex != undefined)
   {
      var _ef = "";
      var _k2;
      for(_k2 in $o.bag.valuex)
      {
         if(_k2 == "miss" || _k2 == "thump" || _k2 == "speed")
         {
            _ef += "　" + _global.player.pertycn(_k2) + " + " + $o.bag.valuex[_k2].value + "%\n";
         }
         else
         {
            _ef += "　" + _global.player.pertycn(_k2) + " + " + $o.bag.valuex[_k2].value + (!$o.bag.valuex[_k2].pc ? "" : "%") + "\n";
         }
      }
      if(_ef != "")
      {
         T.htmlText += "效果：\n<font color=\"#00cc99\">" + _ef + "</font>";
      }
   }
   T.htmlText += "介绍：\n　　<font color=\"#99ff99\">" + $o.object.text + "</font>";
}
function showinfo($o)
{
   T.pin = true;
   T.autoSize = "none";
   T.wordWrap = true;
   T._width = 330;
   setinfo($o);
   T.htmlText = T.htmlText;
   var _th = T.textHeight;
   if(isNaN(_th) || _th < 20)
   {
      _th = 260;
   }
   T._height = _th + 12;
   T._x = 10;
   T._y = 40;
   T.swapDepths(This.getNextHighestDepth());
   T._visible = true;
}
function hideinfo()
{
   T.pin = false;
   T._visible = false;
   T.autoSize = "left";
   T.wordWrap = false;
   T.htmlText = "";
}
'''

def replace_rollover(s, anchor, end_anchor, new_body):
    i = s.find(anchor)
    if i < 0:
        raise SystemExit("anchor not found: " + anchor)
    j = s.find(end_anchor, i)
    if j < 0:
        raise SystemExit("end anchor not found: " + end_anchor)
    return s[:i] + new_body + s[j:]

def patch_bag(s, info):
    # 1) helpers + menu depth
    old = 'function openmenu($id)\n{\n   This.createEmptyMovieClip("menumc",37);'
    if old not in s:
        raise SystemExit("bag openmenu header not found")
    s = s.replace(old, info + 'function openmenu($id)\n{\n   This.createEmptyMovieClip("menumc",This.getNextHighestDepth());', 1)
    # 2) onRollOver -> setinfo
    s = replace_rollover(s, '         _loc3_.onRollOver = function()', '         _loc3_.onRollOut = function()',
        '         _loc3_.onRollOver = function()\n         {\n            this.gotoAndStop(2);\n            T._visible = true;\n            setinfo(this);\n         };\n')
    # 3) onRollOut / onPress
    old = '''         _loc3_.onRollOut = function()
         {
            this.gotoAndStop(1);
            T._visible = false;
         };
         _loc3_.onPress = function()
         {
            this.gotoAndStop(1);
            T._visible = false;
            openmenu(this.id);
         };'''
    new = '''         _loc3_.onRollOut = function()
         {
            this.gotoAndStop(1);
            if(!T.pin)
            {
               T._visible = false;
            }
         };
         _loc3_.onPress = function()
         {
            this.gotoAndStop(1);
            T._visible = false;
            showinfo(this);
            openmenu(this.id);
         };'''
    if old not in s:
        raise SystemExit("bag rollOut block not found")
    s = s.replace(old, new, 1)
    # 4) onMouseMove guard
    old = '''This.onMouseMove = function()
{
   T._x = This._xmouse + 20;
   T._y = This._ymouse;
};'''
    new = '''This.onMouseMove = function()
{
   if(!T.pin)
   {
      T._x = This._xmouse + 20;
      T._y = This._ymouse;
   }
};'''
    if old not in s:
        raise SystemExit("bag onMouseMove not found")
    s = s.replace(old, new, 1)
    # 5) close menu -> hideinfo
    s = re.sub(r'(?m)^(\s*)removeMovieClip\(this\._parent\);', r'\1hideinfo();\n\1removeMovieClip(this._parent);', s)
    s = re.sub(r'(?m)^(\s*)removeMovieClip\(this\);', r'\1hideinfo();\n\1removeMovieClip(this);', s)
    return s

def patch_perty(s, info):
    old = 'function openmenu($id)\n{\n   This.createEmptyMovieClip("menumc",49);'
    if old not in s:
        raise SystemExit("perty openmenu header not found")
    s = s.replace(old, info + 'function openmenu($id)\n{\n   This.createEmptyMovieClip("menumc",This.getNextHighestDepth());', 1)
    s = replace_rollover(s, '   This[i].onRollOver = function()', '   This[i].onRollOut = function()',
        '   This[i].onRollOver = function()\n   {\n      this.gotoAndStop(2);\n      T._visible = true;\n      setinfo(this);\n   };\n')
    old = '''   This[i].onRollOut = function()
   {
      this.gotoAndStop(1);
      T.htmlText = "";
      T._visible = false;
   };
   This[i].onPress = function()
   {
      this.gotoAndStop(1);
      T.htmlText = "";
      T._visible = false;
      openmenu(this.id);
   };'''
    new = '''   This[i].onRollOut = function()
   {
      this.gotoAndStop(1);
      if(!T.pin)
      {
         T.htmlText = "";
         T._visible = false;
      }
   };
   This[i].onPress = function()
   {
      this.gotoAndStop(1);
      T.htmlText = "";
      T._visible = false;
      showinfo(this);
      openmenu(this.id);
   };'''
    if old not in s:
        raise SystemExit("perty rollOut block not found")
    s = s.replace(old, new, 1)
    old = '''This.onMouseMove = function()
{
   T._x = This._xmouse + 20;
   T._y = This._ymouse;
};'''
    new = '''This.onMouseMove = function()
{
   if(!T.pin)
   {
      T._x = This._xmouse + 20;
      T._y = This._ymouse;
   }
};'''
    if old not in s:
        raise SystemExit("perty onMouseMove not found")
    s = s.replace(old, new, 1)
    s = re.sub(r'(?m)^(\s*)removeMovieClip\(this\._parent\);', r'\1hideinfo();\n\1removeMovieClip(this._parent);', s)
    s = re.sub(r'(?m)^(\s*)removeMovieClip\(this\);', r'\1hideinfo();\n\1removeMovieClip(this);', s)
    return s

def main():
    files = [
        ("DefineSprite_423_Bag_mc/frame_1/DoAction.as", patch_bag, BAG_INFO),
        ("DefineSprite_478_Depot_mc/frame_1/DoAction.as", patch_bag, BAG_INFO),
        ("DefineSprite_625_Perty_mc/frame_1/DoAction.as", patch_perty, PERTY_INFO),
    ]
    for rel, fn, info in files:
        p = ROOT + rel
        s = io.open(p, encoding="utf-8").read()
        if "function showinfo" in s:
            print("already patched:", rel)
            continue
        s2 = fn(s, info)
        io.open(p, "w", encoding="utf-8", newline="\n").write(s2)
        print("patched:", rel, len(s), "->", len(s2))

if __name__ == "__main__":
    main()
