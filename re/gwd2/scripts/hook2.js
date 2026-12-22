(function(){
window.__ev=[]; window.__cc2=[];
if(!window.__h2){window.__h2=1;
var a=window.gwd2CloudList, b=window.gwd2CloudGet, c=window.gwd2CloudSave;
window.gwd2CloudList=function(){window.__cc2.push('>list'); var r=a?a.apply(window,arguments):''; window.__cc2.push('<list:'+(r||'').length); return r;};
window.gwd2CloudGet=function(i){window.__cc2.push('>get'+i); var r=b?b.apply(window,arguments):''; window.__cc2.push('<get'+i+':'+(r||'').length); return r;};
window.gwd2CloudSave=function(i,t,d){window.__cc2.push('>save'+i+':'+String(t)+':'+(d?String(d).length:0)); var r=c?c.apply(window,arguments):'0'; window.__cc2.push('<save'+i+':'+String(r).slice(0,40)); return r;};
}
return 'ok';
})()
