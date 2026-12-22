"""Minimal AVM1 (SWF ActionScript 1/2) bytecode disassembler + SWF tag walker."""
import struct

OPS = {
    0x00: 'End', 0x04: 'NextFrame', 0x05: 'PrevFrame', 0x06: 'Play', 0x07: 'Stop',
    0x08: 'ToggleQuality', 0x09: 'StopSounds', 0x0A: 'Add', 0x0B: 'Subtract',
    0x0C: 'Multiply', 0x0D: 'Divide', 0x0E: 'Equals', 0x0F: 'Less', 0x10: 'And',
    0x11: 'Or', 0x12: 'Not', 0x13: 'StringEquals', 0x14: 'StringLength',
    0x15: 'StringExtract', 0x17: 'Pop', 0x18: 'ToInteger', 0x1C: 'GetVariable',
    0x1D: 'SetVariable', 0x20: 'SetTarget2', 0x21: 'StringAdd', 0x22: 'GetProperty',
    0x23: 'SetProperty', 0x24: 'CloneSprite', 0x25: 'RemoveSprite', 0x26: 'Trace',
    0x27: 'StartDrag', 0x28: 'EndDrag', 0x29: 'StringLess', 0x2A: 'Throw',
    0x2B: 'CastOp', 0x2C: 'ImplementsOp', 0x30: 'RandomNumber', 0x31: 'MBStringLength',
    0x32: 'CharToAscii', 0x33: 'AsciiToChar', 0x34: 'GetTime', 0x35: 'MBStringExtract',
    0x36: 'MBCharToAscii', 0x37: 'MBAsciiToChar', 0x3A: 'Delete', 0x3B: 'Delete2',
    0x3C: 'DefineLocal', 0x3D: 'CallFunction', 0x3E: 'Return', 0x3F: 'Modulo',
    0x40: 'NewObject', 0x41: 'DefineLocal2', 0x42: 'InitArray', 0x43: 'InitObject',
    0x44: 'TypeOf', 0x45: 'TargetPath', 0x46: 'Enumerate', 0x47: 'Add2',
    0x48: 'LessThan2', 0x49: 'Equals2', 0x4A: 'ToNumber', 0x4B: 'ToString',
    0x4C: 'PushDuplicate', 0x4D: 'StackSwap', 0x4E: 'GetMember', 0x4F: 'SetMember',
    0x50: 'Increment', 0x51: 'Decrement', 0x52: 'CallMethod', 0x53: 'NewMethod',
    0x54: 'InstanceOf', 0x55: 'Enumerate2', 0x60: 'BitAnd', 0x61: 'BitOr',
    0x62: 'BitXor', 0x63: 'BitLShift', 0x64: 'BitRShift', 0x65: 'BitURShift',
    0x66: 'StrictEquals', 0x67: 'Greater', 0x68: 'StringGreater', 0x69: 'Extends',
    0x81: 'GotoFrame', 0x83: 'GetURL', 0x84: 'GetURL2', 0x85: 'StoreRegister',
    0x88: 'ConstantPool', 0x8A: 'WaitForFrame', 0x8B: 'SetTarget', 0x8C: 'GoToLabel',
    0x8C: 'WaitForFrame2', 0x8D: 'DefineFunction2', 0x8E: 'DefineFunction',
    0x94: 'With', 0x96: 'Push', 0x99: 'Jump', 0x9A: 'GetURL2', 0x9B: 'DefineFunction',
    0x9C: 'If', 0x9D: 'Call', 0x9E: 'GotoFrame2', 0x9F: 'GoToLabel',
}


def parse_constant_pool(actions):
    """Return (strings, index_after_pool).  Only handles a leading ConstantPool op."""
    if not actions or actions[0] != 0x88:
        return [], 0
    cnt = struct.unpack('<H', actions[1:3])[0]
    p = 3
    strs = []
    for _ in range(cnt):
        try:
            e = actions.index(b'\x00', p)
        except ValueError:
            break
        strs.append(actions[p:e].decode('utf-8', 'replace'))
        p = e + 1
    return strs, p


def _read_push(actions, p, strs):
    n = actions[p]
    p += 1
    vals = []
    for _ in range(n):
        t = actions[p]
        p += 1
        if t == 0:
            e = actions.index(b'\x00', p)
            vals.append(('str', actions[p:e].decode('utf-8', 'replace')))
            p = e + 1
        elif t == 1:
            vals.append(('f32', struct.unpack('<f', actions[p:p + 4])[0])); p += 4
        elif t == 2:
            vals.append(('null', None))
        elif t == 3:
            vals.append(('undef', None))
        elif t == 4:
            vals.append(('reg', actions[p])); p += 1
        elif t == 5:
            vals.append(('bool', actions[p])); p += 1
        elif t == 6:
            vals.append(('f64', struct.unpack('<d', actions[p:p + 8])[0])); p += 8
        elif t == 7:
            vals.append(('int', struct.unpack('<i', actions[p:p + 4])[0])); p += 4
        elif t == 8:
            ix = actions[p]; p += 1
            vals.append(('c8', ix, strs[ix] if ix < len(strs) else '<oob>'))
        elif t == 9:
            ix = struct.unpack('<H', actions[p:p + 2])[0]; p += 2
            vals.append(('c16', ix, strs[ix] if ix < len(strs) else '<oob>'))
        else:
            raise ValueError('bad push type %d' % t)
    return vals, p


def disasm(actions, base=0, limit=None):
    """Yield (offset, opname, argstr, size)."""
    strs, pool_end = parse_constant_pool(actions)
    p = pool_end
    end = len(actions) if limit is None else min(len(actions), limit)
    while p < end:
        start = p
        op = actions[p]
        p += 1
        name = OPS.get(op, 'op%02x' % op)
        arg = ''
        if op == 0x00:
            yield (start, name, '', 1)
            break
        if op == 0x96:
            try:
                vals, p = _read_push(actions, p, strs)
            except Exception as e:
                yield (start, name + '!', str(e), p - start)
                break
            parts = []
            for v in vals:
                if v[0] == 'str':
                    parts.append('"%s"' % v[1])
                elif v[0] in ('c8', 'c16'):
                    parts.append('[%d]"%s"' % (v[1], v[2]))
                elif v[0] == 'reg':
                    parts.append('r%d' % v[1])
                elif v[0] in ('int', 'f32', 'f64'):
                    parts.append(str(v[1]))
                elif v[0] == 'bool':
                    parts.append('true' if v[1] else 'false')
                else:
                    parts.append(v[0])
            arg = ', '.join(parts)
        elif op in (0x99, 0x9C):
            if p + 2 > len(actions):
                yield (start, name + '!', 'truncated', p - start)
                break
            rel = struct.unpack('<h', actions[p:p + 2])[0]
            p += 2
            arg = '-> %d' % (p + rel)
        elif op == 0x81:
            arg = 'frame %d' % struct.unpack('<H', actions[p:p + 2])[0]; p += 2
        elif op == 0x8B:
            e = actions.index(b'\x00', p)
            arg = 'label %r' % actions[p:e].decode('utf-8', 'replace')
            p = e + 1
        elif op == 0x9F:
            arg = 'goto %d' % struct.unpack('<H', actions[p:p + 2])[0]; p += 2
        elif op == 0x9E:
            arg = 'flags %d' % actions[p]; p += 1
        elif op == 0x9D:
            e = actions.index(b'\x00', p)
            arg = 'url %r' % actions[p:e].decode('utf-8', 'replace')
            p = e + 1
        elif op == 0x83:
            e = actions.index(b'\x00', p)
            url = actions[p:e].decode('utf-8', 'replace')
            p = e + 1
            e2 = actions.index(b'\x00', p)
            tgt = actions[p:e2].decode('utf-8', 'replace')
            p = e2 + 1
            arg = '%r -> %r' % (url, tgt)
        elif op == 0x84:
            arg = 'flags %d' % actions[p]; p += 1
        elif op == 0x85:
            arg = 'r%d' % actions[p]; p += 1
        elif op == 0x87:
            arg = 'pool(%d)' % struct.unpack('<H', actions[p:p + 2])[0]; p += 2
        elif op == 0x8A:
            e = actions.index(b'\x00', p)
            arg = 'target %r' % actions[p:e].decode('utf-8', 'replace')
            p = e + 1
        elif op == 0x94:
            arg = 'size %d' % struct.unpack('<H', actions[p:p + 2])[0]; p += 2
        elif op in (0x8D, 0x8E, 0x9B):
            e = actions.index(b'\x00', p)
            nm = actions[p:e].decode('utf-8', 'replace')
            p = e + 1
            nparams = struct.unpack('<H', actions[p:p + 2])[0]; p += 2
            nbody = struct.unpack('<H', actions[p:p + 2])[0]; p += 2
            arg = '%r params=%d body=%d' % (nm, nparams, nbody)
            p += nbody
        yield (start, name, arg, p - start)


def find_tags(swf):
    """Walk a decompressed (FWS) SWF and yield (code, body, body_offset)."""
    nb = swf[8] >> 3
    pos = 8 + (5 + 4 * nb + 7) // 8 + 4
    while pos < len(swf) - 1:
        cl = struct.unpack('<H', swf[pos:pos + 2])[0]
        pos += 2
        code = cl >> 6
        ln = cl & 0x3f
        if ln == 0x3f:
            ln = struct.unpack('<I', swf[pos:pos + 4])[0]
            pos += 4
        yield (code, swf[pos:pos + ln], pos)
        pos += ln
        if code == 0:
            break
