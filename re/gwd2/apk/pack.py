import zipfile, os

src_apk = 'build/app-res.apk'
out = 'build/app-full.apk'
base = 'app/src/main'

with zipfile.ZipFile(src_apk) as zin, zipfile.ZipFile(out, 'w', zipfile.ZIP_STORED) as zout:
    for item in zin.infolist():
        zout.writestr(item, zin.read(item.filename))
    zout.write('build/dex/classes.dex', 'classes.dex')
    www = os.path.join(base, 'assets', 'www')
    for root, dirs, files in os.walk(www):
        for f in files:
            full = os.path.join(root, f)
            rel = os.path.relpath(full, www).replace(os.sep, '/')
            arc = 'assets/www/' + rel
            zout.write(full, arc, compress_type=zipfile.ZIP_STORED)

print('built', out, os.path.getsize(out))
with zipfile.ZipFile(out) as z:
    names = z.namelist()
    for n in ['classes.dex', 'assets/www/index.html', 'assets/www/boot.js',
              'assets/www/game.swf', 'assets/www/assets/image.swf',
              'AndroidManifest.xml', 'resources.arsc']:
        print(n, n in names)
    print('total entries', len(names))
