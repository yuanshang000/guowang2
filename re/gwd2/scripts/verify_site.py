"""本地渲染 docs/index.html，检查布局与图片加载（仅本地验证用）。"""
import json
import os
import pathlib
from playwright.sync_api import sync_playwright

url = pathlib.Path("docs/index.html").resolve().as_uri()
errs = []
js = """() => {
  const imgs = [...document.images].map(i => ({src: i.getAttribute('src'), w: i.naturalWidth}));
  const dl = document.getElementById('dl');
  return {
    title: document.title,
    overflowX: document.documentElement.scrollWidth - document.documentElement.clientWidth,
    h1: document.querySelector('h1').innerText,
    dlText: dl.innerText.trim(),
    dlHref: dl.getAttribute('href'),
    meta: document.getElementById('dlmeta').innerText.trim(),
    cards: document.querySelectorAll('.card').length,
    figures: document.querySelectorAll('figure').length,
    brokenImgs: imgs.filter(i => !i.w).map(i => i.src),
    imgs: imgs.length
  };
}"""

with sync_playwright() as p:
    b = p.chromium.launch()
    pg = b.new_page(viewport={"width": 1280, "height": 900})
    pg.on("console", lambda m: errs.append(m.type + ": " + m.text) if m.type == "error" else None)
    pg.on("pageerror", lambda e: errs.append("pageerror: " + str(e)))
    pg.goto(url, wait_until="load")
    pg.wait_for_timeout(1800)
    info = pg.evaluate(js)
    out = os.path.join(os.environ.get("TEMP", "/tmp"), "gwd2_site.png")
    pg.screenshot(path=out, full_page=True)
    pg.set_viewport_size({"width": 390, "height": 844})
    pg.wait_for_timeout(500)
    mobile = pg.evaluate("() => document.documentElement.scrollWidth - document.documentElement.clientWidth")
    pg.screenshot(path=os.path.join(os.environ.get("TEMP", "/tmp"), "gwd2_site_mobile.png"))
    b.close()

print(json.dumps(info, ensure_ascii=False, indent=1))
print("mobile overflowX:", mobile)
print("console errors:", errs[:5] or "none")
print("shot:", out)
