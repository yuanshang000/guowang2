#!/usr/bin/env python3
"""从 4399 外壳 SWF（百分百橙装2.0.swf）的 DefineBinaryData 标签中导出内嵌游戏 SWF。

用法:
    python3 extract_embedded.py <外壳.swf> <输出.swf> [--id 3] [--raw] [--sha256 <期望值>]

外壳是 AS3 的 4399 启动壳，真正的游戏本体以 CWS（zlib 压缩）SWF 的形式放在
DefineBinaryData(id=3) 里。默认输出解压后的 FWS 形式（即 mod_game.swf，FFDec
importScript 的基底）；--raw 则原样输出内嵌的 CWS 字节。
"""
import argparse
import hashlib
import struct
import sys
import zlib


def swf_body(raw: bytes) -> bytes:
    """把 CWS 解压成 FWS，返回完整 SWF 字节（头部 FileLength 保持原值）。"""
    sig = raw[:3]
    if sig == b'FWS':
        return raw
    if sig == b'CWS':
        return b'FWS' + raw[3:4] + raw[4:8] + zlib.decompress(raw[8:])
    if sig == b'ZWS':
        raise ValueError('不支持 LZMA 压缩的 ZWS 外壳')
    raise ValueError('不是 SWF 文件: 签名 %r' % sig)


def iter_tags(data: bytes):
    pos = 8
    nbits = data[pos] >> 3
    pos = 8 + (5 + 4 * nbits + 7) // 8 + 4  # RECT + frameRate(2) + frameCount(2)
    while pos + 2 <= len(data):
        header = struct.unpack('<H', data[pos:pos + 2])[0]
        pos += 2
        code = header >> 6
        length = header & 0x3F
        if length == 0x3F:
            if pos + 4 > len(data):
                return
            length = struct.unpack('<I', data[pos:pos + 4])[0]
            pos += 4
        yield code, data[pos:pos + length]
        pos += length


def main() -> int:
    ap = argparse.ArgumentParser(description='导出 4399 外壳 SWF 中内嵌的游戏 SWF')
    ap.add_argument('shell', help='外壳 SWF（百分百橙装2.0.swf）')
    ap.add_argument('out', help='输出文件（mod_game.swf）')
    ap.add_argument('--id', type=int, default=3, help='DefineBinaryData 的 CharacterID，默认 3')
    ap.add_argument('--raw', action='store_true', help='输出内嵌的原始 CWS 字节，不做解压')
    ap.add_argument('--sha256', help='若指定，则校验输出哈希并失败退出')
    args = ap.parse_args()

    with open(args.shell, 'rb') as fp:
        data = swf_body(fp.read())

    blob = None
    for code, body in iter_tags(data):
        # 87 = DefineBinaryData: UI16 CharacterID + UI32 reserved + 数据
        if code != 87 or len(body) < 6:
            continue
        if struct.unpack('<H', body[:2])[0] != args.id:
            continue
        blob = body[6:]
        break

    if blob is None:
        print('[x] 未找到 DefineBinaryData id=%d: %s' % (args.id, args.shell), file=sys.stderr)
        return 1
    if blob[:3] not in (b'FWS', b'CWS', b'ZWS'):
        print('[x] id=%d 的数据不是 SWF（magic=%r）' % (args.id, blob[:3]), file=sys.stderr)
        return 1

    out = blob if args.raw else swf_body(blob)
    digest = hashlib.sha256(out).hexdigest()
    if args.sha256 and digest != args.sha256.lower():
        print('[x] SHA-256 不匹配: 期望 %s，实际 %s' % (args.sha256.lower(), digest), file=sys.stderr)
        return 1

    with open(args.out, 'wb') as fp:
        fp.write(out)
    print('extracted id=%d -> %s (%d bytes, sha256=%s)' % (args.id, args.out, len(out), digest))
    return 0


if __name__ == '__main__':
    sys.exit(main())
