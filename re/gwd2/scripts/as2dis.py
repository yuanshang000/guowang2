import struct,sys
def parse_pool(acts):
    i=acts.find(b'\x88')
    cnt=struct.unpack('<H',acts[i+1:i+3])[0]
    z=i+3; strs=[]
    for _ in range(cnt):
        e=acts.index(b'\x00',z); strs.append(acts[z:e].decode('latin1')); z=e+1
    return strs,z
def dis(code,strs,start=0,end=None):
    p=start; out=[]
    end=len(code) if end is None else end
    while p<end:
        op=code[p]; off=p; p+=1
        name='%02x'%op
        extra=''
        if op==0x96:
            n=code[p]; p+=1
            vals=[]
            for _ in range(n):
                t=code[p]; p+=1
                if t==0:
                    e=code.index(b'\x00',p); vals.append('str:'+code[p:e].decode('latin1')); p=e+1
                elif t==1: vals.append('f32:%g'%struct.unpack('<f',code[p:p+4])[0]); p+=4
                elif t==2: vals.append('null'); 
                elif t==3: vals.append('undef')
                elif t==4: vals.append('reg%d'%code[p]); p+=1
                elif t==5: vals.append('bool:%d'%code[p]); p+=1
                elif t==6: vals.append('f64:%g'%struct.unpack('<d',code[p:p+8])[0]); p+=8
                elif t==7: vals.append('int:%d'%struct.unpack('<i',code[p:p+4])[0]); p+=4
                elif t==8: vals.append('c8[%d]=%r'%(code[p], strs[code[p]] if code[p]<len(strs) else '?')); p+=1
                elif t==9:
                    ix=struct.unpack('<H',code[p:p+2])[0]; vals.append('c16[%d]=%r'%(ix,strs[ix] if ix<len(strs) else '?')); p+=2
                else: vals.append('t%d'%t)
            extra=' '.join(vals); name='Push'
        elif op==0x9d: extra='%d'%struct.unpack('<h',code[p:p+2])[0]; p+=2; name='Jump'
        elif op==0x99: extra='%d'%struct.unpack('<h',code[p:p+2])[0]; p+=2; name='JumpIfTrue'
        elif op==0x9a: extra='%d'%struct.unpack('<h',code[p:p+2])[0]; p+=2; name='JumpIfFalse'
        elif op==0x9b: extra='reg%d'%code[p]; p+=1; name='GetRegister'
        elif op==0x87: extra='reg%d'%code[p]; p+=1; name='StoreRegister'
        elif op==0x8c: extra='reg%d'%code[p]; p+=1; name='SetRegister'
        elif op==0x52: name='CallMethod'
        elif op==0x4f: name='CallFunction'
        elif op==0x4e: name='GetMember'
        elif op==0x50: name='SetMember'
        elif op==0x43: name='InitObject'
        elif op==0x42: name='InitArray'
        elif op==0x17: name='Pop'
        elif op==0x12: name='Not'
        elif op==0x1d: name='Duplicate'
        elif op==0x25: name='Trace'
        elif op==0x26: name='SetTarget2' if False else 'Trace2'
        elif op==0x3d: name='DefineLocal'
        elif op==0x1c: name='GetVariable'
        elif op==0x3a: name='Delete'
        elif op==0x0a: name='Add'
        elif op==0x0b: name='Subtract'
        elif op==0x0c: name='Multiply'
        elif op==0x0d: name='Divide'
        elif op==0x1e: name='Return'
        elif op==0x07: name='Stop'
        elif op==0x06: name='Play'
        elif op==0x8b: name='SetTarget'
        elif op==0x8e: name='DefineFunction'
        elif op==0x8f: name='DefineFunction2'
        elif op==0x8a: name='WaitForFrame'
        elif op==0x94: name='With'
        elif op==0x9e: name='If'
        elif op==0x81: name='GotoFrame'
        elif op==0x83: name='GetURL'
        elif op==0x84: name='GetURL2'
        elif op==0x9f: name='GotoLabel'
        elif op==0x20: name='ToggleQuality'
        elif op==0x21: name='StopSounds'
        elif op==0x2a: name='WaitForFrame2'
        elif op==0x9c: name='PushDuplicate'
        elif op==0xa0: name='Add2'
        elif op==0xa1: name='LessThan2'
        elif op==0xa2: name='Equals2'
        elif op==0xa3: name='ToNumber'
        elif op==0xa4: name='ToString'
        elif op==0x82: name='SetTarget2'
        elif op==0x22: name='Call'
        elif op==0x00: name='End'
        out.append((off,name,extra))
        if op==0: break
    return out
if __name__=='__main__':
    b=open(sys.argv[1],'rb').read()
    acts=b[2:]
    strs,z=parse_pool(acts)
    code=acts[z:]
    lo=int(sys.argv[2]) if len(sys.argv)>2 else 0
    hi=int(sys.argv[3]) if len(sys.argv)>3 else len(code)
    for off,n,e in dis(code,strs,lo,hi):
        print('%6d %-16s %s'%(off,n,e))
