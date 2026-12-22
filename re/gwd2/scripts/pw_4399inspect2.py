import asyncio, json, re, io
from playwright.async_api import async_playwright
async def main():
    async with async_playwright() as p:
        b=await p.chromium.launch(headless=True)
        ctx=await b.new_context(viewport={"width":800,"height":1200})
        page=await ctx.new_page()
        scripts=[]
        async def on_resp(r):
            if r.url.endswith(".js") or ".js?" in r.url:
                try:
                    t = await r.text()
                    if "Pauth" in t or "pauth" in t or "document.cookie" in t or "cookie" in t.lower():
                        scripts.append((r.url, t))
                except Exception: pass
        page.on("response", lambda r: asyncio.create_task(on_resp(r)))
        await page.goto("https://my.4399.com/account/login", wait_until="domcontentloaded", timeout=45000)
        await asyncio.sleep(6)
        for f in page.frames:
            try:
                h = await f.content()
                if "账号密码登录" in h:
                    print("FRAME with tab:", f.url[:150])
                    for m in re.finditer(r'.{80}账号密码登录.{80}', h):
                        print("  CTX:", m.group(0).replace("\n"," ")[:220])
            except Exception as e: pass
        for u,t in scripts:
            idxs=[m.start() for m in re.finditer("Pauth", t)]
            if idxs:
                print("JS", u[:100], "Pauth x", len(idxs), "sample:", t[max(0,idxs[0]-100):idxs[0]+150].replace("\n"," ")[:260])
            else:
                for m in re.finditer(r'cookie\s*=\s*["\'][^"\']+', t):
                    s = m.group(0)
                    if "=" in s: print("JS", u[:100], "cookie set:", s[:160])
        await b.close()
asyncio.run(main())
