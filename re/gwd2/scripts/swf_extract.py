import zlib,struct,os
d=open('unpacked/gwd2_raw.swf','rb').read()
pos=8
nbits=d[pos]>>3
pos=8+(5+4*nbits+7)//8
pos+=4  # frame rate + frame count
print('tags start',pos)
tags={}; abc=[]
while pos < len(d)-1:
    cl=struct.unpack('<H',d[pos:pos+2])[0]; pos+=2
    code=cl>>6; ln=cl&0x3f
    if ln==0x3f: ln=struct.unpack('<I',d[pos:pos+4])[0]; pos+=4
    body=d[pos:pos+ln]
    tags[code]=tags.get(code,0)+1
    if code in (82,83):
        p=4
        nlen=struct.unpack('<H',body[p:p+2])[0]; p+=2
        name=body[p:p+nlen].decode('utf-8','replace'); p+=nlen
        abc.append((code,name,body[p:]))
    pos+=ln
names={0:'End',1:'ShowFrame',9:'SetBackgroundColor',69:'FileAttributes',77:'Metadata',82:'DoABC',83:'DoABC2',87:'DefineBinaryData',76:'SymbolClass',56:'ExportAssets',21:'DefineBitsJPEG2',35:'DefineBitsJPEG3',20:'DefineBitsLossless',36:'DefineBitsLossless2',34:'DefineButton2',39:'DefineSprite',26:'PlaceObject2',70:'PlaceObject3',12:'DoAction',59:'DoInitAction',43:'FrameLabel',24:'Protect',65:'ScriptLimits',86:'DefineSceneAndFrameLabelData',45:'DefineSound',91:'DefineFont4'}
for k in sorted(tags): print(k,names.get(k,'?'),tags[k])
print('ABC blocks:',len(abc))
os.makedirs('unpacked/abc',exist_ok=True)
for i,(c,n,b) in enumerate(abc):
    print(i,c,repr(n),len(b))
    open(f'unpacked/abc/{i:03d}_{(n or "anon").replace("/","_")}.abc','wb').write(b)
