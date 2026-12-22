(function(){
  if (!window.__dbg) {
    window.__dbg = [];
    ['focusin','focusout'].forEach(function(t){
      document.addEventListener(t, function(e){
        var a=document.activeElement;
        window.__dbg.push([t, (e.target&&e.target.tagName)+'#'+(e.target&&e.target.id)+'.'+(e.target&&e.target.className), (e.relatedTarget&&e.relatedTarget.tagName)||'', 'active='+(a&&a.tagName)+'#'+(a&&a.id)+'.'+(a&&a.className)]);
      }, true);
    });
    ['keydown','keyup'].forEach(function(t){
      window.addEventListener(t, function(e){
        window.__dbg.push([t, e.key, e.code, e.keyCode, 'active='+(document.activeElement&&document.activeElement.tagName)]);
      }, true);
    });
  }
  var a=document.activeElement;
  var out={active: a? (a.tagName+'#'+a.id+'.'+a.className):null,
           hasFocus: (function(){ try{ return window.__player && window.__player.instance ? window.__player.instance.has_focus() : 'n/a'; }catch(e){ return 'err '+e; } })(),
           ruffleTab: (function(){ var p=document.querySelector('ruffle-player'); return p? {tab:p.getAttribute('tabindex'), tabIndex:p.tabIndex, shadow:!!p.shadowRoot, hostTab: p.shadowRoot && p.shadowRoot.querySelector('[tabindex]') ? p.shadowRoot.querySelector('[tabindex]').getAttribute('tabindex') : null} : null; })()};
  return JSON.stringify(out);
})()
