(function(){
  var p = window.__player; if (!p) return "noplayer";
  function mk(t){
    var ev = new KeyboardEvent(t, {key:"p", code:"KeyP", keyCode:80, which:80, bubbles:true, cancelable:true});
    try { Object.defineProperty(ev, "keyCode", {get:function(){return 80;}}); } catch(e) {}
    try { Object.defineProperty(ev, "which", {get:function(){return 80;}}); } catch(e) {}
    return ev;
  }
  p.dispatchEvent(mk("keydown"));
  setTimeout(function(){ p.dispatchEvent(mk("keyup")); }, 90);
  return "sent";
})()
