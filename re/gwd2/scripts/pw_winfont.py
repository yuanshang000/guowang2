import asyncio
from playwright.async_api import async_playwright
JS = r"""
(function(){
  function m(fam, txt, size){ var c=document.createElement('canvas'); var x=c.getContext('2d'); x.font=(size||12)+'px "'+fam+'"'; var r=x.measureText(txt); return {w:+(r.width).toFixed(2), asc:r.actualBoundingBoxAscent, desc:r.actualBoundingBoxDescent, fAsc:r.fontBoundingBoxAscent, fDesc:r.fontBoundingBoxDescent}; }
  var txt='4399小勇士 职业：游侠 等级：60';
  var out={};
  for (var f of ['SimHei','SimSun','SimSun_12pt_st','Times New Roman','_sans','Arial','Arial Black','sans-serif','serif']) out[f]=m(f,txt,12);
  return JSON.stringify(out);
})()
"""
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True)
        page=await b.new_page()
        await page.goto("http://127.0.0.1:8777/index.html")
        print(await page.evaluate(JS))
        await b.close()
asyncio.run(main())
