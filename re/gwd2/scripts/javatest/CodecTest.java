import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.zip.*;

public class CodecTest {
    static void writeU29(ByteArrayOutputStream out, int v) {
        if (v < 0x80) { out.write(v); }
        else if (v < 0x4000) { out.write(((v >> 7) & 0x7F) | 0x80); out.write(v & 0x7F); }
        else if (v < 0x200000) { out.write(((v >> 14) & 0x7F) | 0x80); out.write(((v >> 7) & 0x7F) | 0x80); out.write(v & 0x7F); }
        else { out.write(((v >> 21) & 0x7F) | 0x80); out.write(((v >> 14) & 0x7F) | 0x80); out.write(((v >> 7) & 0x7F) | 0x80); out.write(v & 0x7F); }
    }
    static int readU29(byte[] raw, int[] posRef) {
        int pos = posRef[0], u = 0, count = 0;
        while (pos < raw.length && count < 4) {
            int b = raw[pos++] & 0xFF;
            u = (u << 7) | (b & 0x7F);
            count++;
            if ((b & 0x80) == 0) break;
        }
        posRef[0] = pos;
        return u;
    }
    static String encodeData(String data) throws Exception {
        byte[] utf = data.getBytes(StandardCharsets.UTF_8);
        ByteArrayOutputStream amf = new ByteArrayOutputStream();
        amf.write(0x06);
        writeU29(amf, (utf.length << 1) | 1);
        amf.write(utf);
        byte[] raw = amf.toByteArray();
        Deflater def = new Deflater();
        def.setInput(raw); def.finish();
        ByteArrayOutputStream z = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        while (!def.finished()) { int n = def.deflate(buf); if (n > 0) z.write(buf, 0, n); }
        def.end();
        return Base64.getEncoder().encodeToString(z.toByteArray());
    }
    static String decodeData(String b64) throws Exception {
        byte[] comp = Base64.getDecoder().decode(b64);
        Inflater inf = new Inflater();
        inf.setInput(comp);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        while (!inf.finished()) {
            int n = inf.inflate(buf);
            if (n == 0) { if (inf.needsInput() || inf.needsDictionary()) break; }
            else out.write(buf, 0, n);
        }
        inf.end();
        byte[] raw = out.toByteArray();
        if (raw.length < 2 || (raw[0] & 0xFF) != 0x06) return "";
        int[] posRef = new int[]{1};
        int u = readU29(raw, posRef);
        if ((u & 1) == 0) return "";
        int len = u >>> 1;
        int pos = posRef[0];
        if (pos + len > raw.length) len = raw.length - pos;
        return new String(raw, pos, len, StandardCharsets.UTF_8);
    }
    public static void main(String[] a) throws Exception {
        // args: mode, file
        // mode dec: file contains b64, outputs decoded string to stdout file
        // mode enc: file contains utf8 string, outputs b64
        byte[] in = java.nio.file.Files.readAllBytes(java.nio.file.Paths.get(a[1]));
        if (a[0].equals("dec")) {
            String s = decodeData(new String(in, StandardCharsets.UTF_8).trim());
            java.nio.file.Files.write(java.nio.file.Paths.get(a[2]), s.getBytes(StandardCharsets.UTF_8));
            System.out.println("decoded chars=" + s.length());
        } else {
            String s = new String(in, StandardCharsets.UTF_8);
            String b = encodeData(s);
            java.nio.file.Files.write(java.nio.file.Paths.get(a[2]), b.getBytes(StandardCharsets.UTF_8));
            System.out.println("encoded b64 len=" + b.length() + " head=" + b.substring(0, 12));
        }
    }
}
