(function(){
  var p = window.__player;
  if (!p) return 'no __player';
  var out={};
  try{ out.inst = typeof p.instance; if(p.instance){ var pr=Object.getPrototypeOf(p.instance); out.instKeys = pr?Object.getOwnPropertyNames(pr).slice(0,120):null; } }catch(e){ out.e1=String(e); }
  try{ out.has = typeof p.has_focus === 'function' ? p.has_focus() : 'no'; }catch(e){ out.e2=String(e); }
  try{ out.instHas = p.instance && typeof p.instance.has_focus==='function' ? p.instance.has_focus() : 'no'; }catch(e){ out.e3=String(e); }
  return JSON.stringify(out);
})()
