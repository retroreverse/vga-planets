#!/usr/bin/env python3
"""PKLITE v1.15 (-e, small & large model) decompressor and byte-exact compressor
with TASM-assembled decompression stubs."""

import bisect
import os
import struct
import subprocess
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EMU2 = os.path.join(ROOT, "toolchain", "bin", "emu2")
TASM = os.path.join(ROOT, "toolchain", "tasm", "TASM.EXE")
STUB_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "src", "pklite")

STD_TEXT = b"PKLITE Copr. 1990-92 PKWARE Inc. All Rights Reserved\x07"

def _b(v, n):
    return tuple((v >> (n - 1 - i)) & 1 for i in range(n))

# Large model length codes
LLEN = {2: _b(2, 2), 3: _b(3, 2), 4: _b(0, 3), 5: _b(2, 4), 6: _b(3, 4), 7: _b(4, 4),
        8: _b(10, 5), 9: _b(11, 5), 10: _b(12, 5)}
def _build_llen():
    five = {1: _b(13, 5), 2: _b(14, 5), 3: _b(15, 5)}
    A = {2: 11, 3: 12, 4: 25, 10: 13, 11: 14, 12: 15}
    B = {2: 16, 3: 17, 4: 18, 10: 19, 11: 20, 12: 21, 13: 22, 14: 23, 15: 24}
    def walk(tab, start, nxt):
        out = {}
        for r, pre in start.items():
            for b0 in (0, 1):
                x = r * 2 + b0
                p = pre + (b0,)
                if x < 5:
                    out[tab[x]] = p
                else:
                    for b1 in (0, 1):
                        y = x * 2 + b1
                        q = p + (b1,)
                        if y in tab:
                            out[tab[y]] = q
                        else:
                            nxt[y & 3] = q
        return out
    n = {}
    LLEN.update(walk(A, five, n))
    m = {}
    LLEN.update(walk(B, n, m))
_build_llen()

# Small model length codes
SLEN = {
    3: _b(0, 2), 2: _b(2, 3), 10: _b(3, 3), 4: _b(4, 3), 5: _b(5, 3),
    6: _b(12, 4), 7: _b(13, 4), 8: _b(14, 4), 9: _b(15, 4),
}

# Offset high-byte codes (shared by small and large)
OFF = {0: (1,)}
for v, x in ((1, 0), (2, 1)):
    OFF[v] = (0,) + _b(x, 3)
for v, x in ((3, 4), (4, 5), (5, 6), (6, 7)):
    OFF[v] = (0,) + _b(x, 4)
for x in range(16, 23):
    OFF[x - 9] = (0,) + _b(x, 5)
for x in range(46, 64):
    OFF[x & ~0x20] = (0,) + _b(x, 6)

ILLEN = {v: k for k, v in LLEN.items()}
ISLEN = {v: k for k, v in SLEN.items()}
IOFF = {v: k for k, v in OFF.items()}


class Bits:
    def __init__(self, d, p):
        self.d = d
        self.p = p
        self._w()

    def _w(self):
        self.w = struct.unpack_from("<H", self.d, self.p)[0]
        self.p += 2
        self.n = 16

    def bit(self):
        b = self.w & 1
        self.w >>= 1
        self.n -= 1
        if self.n == 0:
            self._w()
        return b

    def byte(self):
        self.p += 1
        return self.d[self.p - 1]

    def code(self, inv):
        c = ()
        while c not in inv:
            c += (self.bit(),)
        return inv[c]


def unpack_exe(data):
    """Unpack a PKLITE v1.15 (-e) EXE. Returns dict with img, groups, entry, tail, is_large, params."""
    mz = struct.unpack_from("<14H", data, 0)
    mz_len = mz[2] * 512 - (512 - mz[1] if mz[1] else 0)
    ver_flags = data[0x1D]
    is_large = (ver_flags == 0x31)
    soff = 0x320 if is_large else 0x260
    pad_off = 0x312 if is_large else 0x256
    total_paras = struct.unpack_from("<H", data, 0x61)[0]
    packed_paras = struct.unpack_from("<H", data, 0x64)[0]
    xor_raw = struct.unpack_from("<H", data, pad_off)[0]
    xor_seed = xor_raw ^ packed_paras

    b = Bits(data, soff)
    toks = []
    if is_large:
        while True:
            if not b.bit():
                n = b.n
                toks.append(("l", b.byte() ^ n))
                continue
            ln = b.code(ILLEN)
            if ln == 25:
                x = b.byte()
                if x == 0xFE:
                    toks.append(("s",))
                    continue
                if x == 0xFF:
                    end_pos = b.p
                    break
                ln += x
            hi = b.code(IOFF) if ln != 2 else 0
            toks.append(("m", ln, (hi << 8) | b.byte()))
    else:
        while True:
            if not b.bit():
                n = b.n
                toks.append(("l", b.byte() ^ n))
                continue
            ln = b.code(ISLEN)
            if ln == 10:
                x = b.byte()
                if x == 0xFF:
                    end_pos = b.p
                    break
                ln += x
            hi = b.code(IOFF) if ln != 2 else 0
            toks.append(("m", ln, (hi << 8) | b.byte()))

    out = bytearray()
    for t in toks:
        if t[0] == "l":
            out.append(t[1])
        elif t[0] == "m":
            for _ in range(t[1]):
                out.append(out[-t[2]])

    p = end_pos
    groups = []
    while True:
        cnt = struct.unpack_from("<H", data, p)[0]
        p += 2
        if cnt == 0xFFFF:
            break
        groups.append(list(struct.unpack_from(f"<{cnt}H", data, p)))
        p += 2 * cnt
    entry = struct.unpack_from("<4H", data, p)
    p += 8
    assert p == mz_len, f"Trailer end {p:#x} != mz_len {mz_len:#x}"
    tail = data[p:]
    return {
        "img": bytes(out),
        "groups": groups,
        "entry": entry,
        "tail": tail,
        "is_large": is_large,
        "total_paras": total_paras,
        "packed_paras": packed_paras,
        "minalloc": mz[5],
        "xor_seed": xor_seed,
    }


def parse_v115(img, is_large=True):
    WINDOW = 8191
    MAXLEN = 277 if is_large else 262
    BUF = 0xA000
    N = len(img)
    H = {}
    pos = 0
    T = []
    done = [0]
    nextseg = (BUF - 0x2000 - MAXLEN) if is_large else (N + 1)
    buf_end = BUF

    def ins(to):
        for q in range(done[0], to):
            H.setdefault(img[q : q + 2], []).append(q)
        done[0] = max(done[0], to)

    def best(p):
        ins(p)
        L = H.get(img[p : p + 2])
        if not L or p + 1 >= N:
            return 0, 0
        lo = bisect.bisect_left(L, p - WINDOW)
        bl = bo = 0
        mx = min(MAXLEN, N - p)
        for i in range(lo, len(L)):
            a = L[i]
            if bl and img[a : a + bl] != img[p : p + bl]:
                continue
            n = 2
            while n < mx and img[a + n] == img[p + n]:
                n += 1
            if n >= bl:
                bl, bo = n, p - a
            if n == MAXLEN or (n >= mx and N > BUF):
                break
        if bl == 2 and bo > 255:
            return 0, 0
        return bl, bo

    cur = best(0)
    while pos < N:
        while pos >= buf_end - MAXLEN and buf_end < N:
            buf_end += 0x8000
        l, o = cur
        did_lazy = False
        # input is read in 8K blocks: no look-ahead over the end of what has been read
        if l and ((pos + 1 + MAXLEN) % 0x2000 or pos + 1 + MAXLEN >= N if is_large else pos + 1 < buf_end - MAXLEN or buf_end >= N):
            nx = best(pos + 1)
            did_lazy = True
            if nx[0] > l + (1 if o <= 128 else 0):
                l = 0
        if l:
            T.append(("m", l, o))
            pos += l
            cur = best(pos)
        else:
            T.append(("l", img[pos]))
            pos += 1
            cur = nx if did_lazy else best(pos)
        if is_large and pos >= nextseg and pos + 0x2000 + MAXLEN < N:
            T.append(("s",))
            nextseg += BUF
    T.append(("e",))
    return T


def encode_tokens(T, is_large=True, extra=True):
    ltab = LLEN if is_large else SLEN
    esc = 25 if is_large else 10
    o = bytearray(2)
    wp = 0
    w = 0
    n = 16

    def bit(b):
        nonlocal w, n, wp
        w |= b << (16 - n)
        n -= 1
        if n == 0:
            o[wp : wp + 2] = struct.pack("<H", w)
            w = 0
            n = 16
            wp = len(o)
            o.extend(b"\x00\x00")

    for t in T:
        if t[0] == "l":
            bit(0)
            o.append(t[1] ^ n if extra else t[1])
            continue
        bit(1)
        if t[0] == "m":
            _, l, f = t
            for b in ltab[min(l, esc)]:
                bit(b)
            if l >= esc:
                o.append(l - esc)
            if l != 2:
                for b in OFF[f >> 8]:
                    bit(b)
            o.append(f & 255)
        else:
            for b in ltab[esc]:
                bit(b)
            o.append(0xFE if t[0] == "s" else 0xFF)
    o[wp : wp + 2] = struct.pack("<H", w)
    return bytes(o)


def assemble_stub(is_large, total_paras, packed_paras, xor_seed, extra=True):
    """Assemble clean PKLITE v1.15 (-e) stub via TASM 3.0 and apply backwards XOR encryption."""
    asm_name = ("STUB_L.ASM" if is_large else "STUB_S.ASM") if extra else "STUB_LN.ASM"
    with tempfile.TemporaryDirectory() as td:
        with open(os.path.join(td, "PARAMS.INC"), "w", encoding="ascii", newline="\r\n") as f:
            f.write(f"TOTALPARAS equ {total_paras:#x}h\n".replace("0x", "0"))
            f.write(f"PACKEDPARAS equ {packed_paras:#x}h\n".replace("0x", "0"))
            f.write(f"XORSEED equ {xor_seed or 0:#x}h\n".replace("0x", "0"))
        with open(os.path.join(STUB_DIR, asm_name), "rb") as src, open(os.path.join(td, asm_name), "wb") as dst:
            dst.write(src.read())
        env = os.environ.copy()
        env["EMU2_DRIVE_C"] = td
        res = subprocess.run([EMU2, TASM, asm_name, ",STUB.OBJ"], cwd=td, env=env, capture_output=True, text=True)
        if res.returncode != 0:
            raise RuntimeError(f"TASM failed:\n{res.stdout}\n{res.stderr}")
        obj_path = os.path.join(td, "STUB.OBJ")
        if not os.path.exists(obj_path):
            obj_path = os.path.join(td, "stub.obj")
        if not os.path.exists(obj_path):
            raise RuntimeError(f"No STUB.OBJ in {os.listdir(td)}:\n{res.stdout}\n{res.stderr}")
        # Extract raw code bytes from OMF LEDATA records in STUB.OBJ
        obj = open(obj_path, "rb").read()
        code = bytearray()
        p = 0
        while p < len(obj):
            rt = obj[p]
            rl = struct.unpack_from("<H", obj, p + 1)[0]
            if rt == 0xA0:  # LEDATA
                seg_idx = obj[p + 3]
                off = struct.unpack_from("<H", obj, p + 4)[0]
                dat = obj[p + 6 : p + 3 + rl - 1]
                # ORG 100h -> offset in file is off - 0x100
                rel = off - 0x100
                if rel + len(dat) > len(code):
                    code.extend(b"\x00" * (rel + len(dat) - len(code)))
                code[rel : rel + len(dat)] = dat
            p += 3 + rl

    if not extra:
        return bytes(code).ljust(0x290, b"\x00")
    # Encrypt stub backwards from stubend (0x2b2 for large, 0x1f6 for small) down to 0x48
    buf = bytearray(code)
    off = len(buf) - 2
    dx = packed_paras
    while off >= 0x48:
        plain = struct.unpack_from("<H", buf, off)[0]
        cipher = plain ^ dx
        struct.pack_into("<H", buf, off, cipher)
        dx = cipher
        off -= 2
    # Pad to paragraph boundary (0x2c0 for large, 0x200 for small)
    target_len = 0x2C0 if is_large else 0x200
    assert len(buf) <= target_len
    return bytes(buf).ljust(target_len, b"\x00")


def group_relocs(relocs):
    """Convert [(off, seg)] in link order into PKLITE's 0x0FFF-paragraph groups."""
    G = []
    for off, seg in relocs:
        linear = seg * 16 + off
        gi = linear // (0x0FFF * 16)
        rem = linear % (0x0FFF * 16)
        while len(G) <= gi:
            G.append([])
        G[gi].append(rem)
    return G


def pack_mz_exe(exe, xor_seed=None, text=STD_TEXT, reserve=0):
    """Pack a linker-made MZ EXE with PKLITE v1.15.  xor_seed None: without the "extra" (-e) option.
    text: copyright text of the header; reserve: extra paragraphs in the memory requirement."""
    mz = struct.unpack_from("<14H", exe, 0)
    e_cblp, e_cp, e_crlc, e_cparhdr, e_minalloc, e_maxalloc, e_ss, e_sp, e_csum, e_ip, e_cs, e_lfarlc = mz[1:13]
    extra = xor_seed is not None
    mz_len = e_cp * 512 - (512 - e_cblp if e_cblp else 0)
    img, tail = exe[e_cparhdr * 16:mz_len], exe[mz_len:]
    groups = group_relocs([struct.unpack_from("<HH", exe, e_lfarlc + 4 * i) for i in range(e_crlc)])
    if groups and not extra:
        raise ValueError("relocations need the -e format")
    is_large = len(img) >= 0x8000      # PKLITE picks its small method under 32K
    body = encode_tokens(parse_v115(img, is_large), is_large, extra)
    if extra:
        for g in groups:
            body += struct.pack("<H", len(g)) + struct.pack(f"<{len(g)}H", *g)
        body += b"\xff\xff"
    else:
        body += b"\0"
    body += struct.pack("<4H", e_ss, e_sp, e_cs, e_ip)

    # the header without -e also holds the original one
    head = b"" if extra else exe[2:0x1E if not e_crlc else e_lfarlc + 4 * e_crlc]
    hdr_paras = 6 if extra else (0x56 + len(head) + 15) // 16
    packed_paras = (len(body) + 15) // 16 + (0x2C if is_large else 0x20) - (0 if extra else 3)
    # memory the unpacked program needs: PSP, image, work room, the relocation data
    reloc_len = sum(2 + 2 * len(g) for g in groups) + 10
    unp_paras = (len(img) + 15) // 16
    room = max(288 + reloc_len // 16, e_minalloc - 32)
    stub = assemble_stub(is_large, 0x10 + unp_paras + room + reserve, packed_paras, xor_seed, extra)
    # e_minalloc works with the 512-byte pages of both files
    pages = lambda paras: (paras + 31) // 32 * 32
    minalloc = pages(unp_paras) + room + 32 + hdr_paras - pages(packed_paras + hdr_paras)
    mz_len = hdr_paras * 16 + len(stub) + len(body)
    hdr = struct.pack("<14H", 0x5A4D, mz_len % 512, (mz_len + 511) // 512, 1, hdr_paras, minalloc, 0xFFFF,
                      (len(body) + 15) // 16 + (0x32 if is_large else 0x26), 0x200, 0, 0x100, 0xFFF0, 0x52, 0)
    hdr += bytes([15, (0x31 if is_large else 0x11) - (0 if extra else 0x10)]) + text
    if not extra:
        hdr = hdr.ljust(0x56, b"\0") + head
    return hdr.ljust(hdr_paras * 16, b"\0") + stub + body + tail
