(function(){
window.__evts=[]; window.__cc=[];
['pointerdown','pointerup','mousedown','mouseup','click'].forEach(function(t){document.addEventListener(t,function(e){try{window.__evts.push([t,Math.round(e.clientX),Math.round(e.clientY),(e.target&&(e.target.id||e.target.tagName))||'']);}catch(x){}},true);});
if(!window.__wrapped){window.__wrapped=1;
var a=window.gwd2CloudList, b=window.gwd2CloudGet, c=window.gwd2CloudSave;
window.gwd2CloudList=function(){var r=a?a.apply(window,arguments):''; window.__cc.push(['list', (r||'').length]); return r;};
window.gwd2CloudGet=function(i){var r=b?b.apply(window,arguments):''; window.__cc.push(['get', String(i), (r||'').length]); return r;};
window.gwd2CloudSave=function(i,t,d){var r=c?c.apply(window,arguments):'0'; window.__cc.push(['save', String(i), String(t), (d||'').length, String(r)]); return r;};
}
return {wrapped:!!window.__wrapped, list: typeof window.gwd2CloudList};
})()
