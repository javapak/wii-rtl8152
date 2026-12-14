#!/usr/bin/env python3
"""Minimal reader for a BootMii NAND dump (nand.bin + keys.bin).

Usage:
  sffs.py ls   <nand.bin> <keys.bin> [path]
  sffs.py get  <nand.bin> <keys.bin> <nand path> <out file>
"""
import ctypes, ctypes.util, struct, sys

PAGE, SPARE = 2048, 64
PAGE_RAW = PAGE + SPARE
CLUSTER_PAGES = 8
CLUSTER = PAGE * CLUSTER_PAGES
SB_FIRST, SB_COUNT, SB_CLUSTERS = 0x7F00, 16, 16

_cc = ctypes.CDLL(ctypes.util.find_library("System"))


def aes_cbc_decrypt(key, iv, data):
    out = ctypes.create_string_buffer(len(data))
    moved = ctypes.c_size_t(0)
    # CCCrypt(op=decrypt 1, alg=AES 0, options=0 (CBC, no padding))
    rc = _cc.CCCrypt(1, 0, 0, key, len(key), iv, data, len(data),
                     out, len(data), ctypes.byref(moved))
    if rc != 0:
        raise RuntimeError(f"CCCrypt failed: {rc}")
    return out.raw[:moved.value]


class Nand:
    def __init__(self, nand_path, keys_path):
        self.f = open(nand_path, "rb")
        keys = open(keys_path, "rb").read()
        self.key = keys[0x158:0x168]
        self._load_superblock()

    def raw_cluster(self, c):
        data = bytearray()
        for p in range(CLUSTER_PAGES):
            self.f.seek((c * CLUSTER_PAGES + p) * PAGE_RAW)
            data += self.f.read(PAGE)
        return bytes(data)

    def _load_superblock(self):
        best = None
        for i in range(SB_COUNT):
            first = SB_FIRST + i * SB_CLUSTERS
            head = self.raw_cluster(first)[:8]
            if head[:4] != b"SFFS":
                continue
            gen = struct.unpack(">I", head[4:8])[0]
            if best is None or gen > best[0]:
                best = (gen, first)
        if best is None:
            raise RuntimeError("no SFFS superblock found")
        sb = b"".join(self.raw_cluster(best[1] + k) for k in range(SB_CLUSTERS))
        self.gen = best[0]
        self.fat = struct.unpack(">32768H", sb[0x0C:0x0C + 0x10000])
        self.fst = sb[0x1000C:]

    def entry(self, i):
        e = self.fst[i * 0x20:(i + 1) * 0x20]
        name = e[:12].split(b"\0")[0].decode("latin-1")
        mode, attr, sub, sib, size, uid, gid = struct.unpack(">BBHHIIH", e[12:28])
        return dict(idx=i, name=name, mode=mode, sub=sub, sib=sib, size=size, uid=uid, gid=gid)

    def children(self, i):
        e = self.entry(i)
        c = e["sub"]
        while c != 0xFFFF:
            ce = self.entry(c)
            yield ce
            c = ce["sib"]

    def lookup(self, path):
        cur = self.entry(0)
        for part in [p for p in path.split("/") if p]:
            for ch in self.children(cur["idx"]):
                if ch["name"] == part:
                    cur = ch
                    break
            else:
                raise FileNotFoundError(path)
        return cur

    def read(self, e):
        out = bytearray()
        c = e["sub"]
        while len(out) < e["size"]:
            if c >= 0xFFF0:
                raise RuntimeError(f"broken FAT chain at {c:#x}")
            out += aes_cbc_decrypt(self.key, b"\0" * 16, self.raw_cluster(c))
            c = self.fat[c]
        return bytes(out[:e["size"]])


def main():
    cmd, nand, keys = sys.argv[1:4]
    n = Nand(nand, keys)
    if cmd == "ls":
        path = sys.argv[4] if len(sys.argv) > 4 else "/"
        d = n.lookup(path)
        for ch in n.children(d["idx"]):
            kind = "d" if ch["mode"] & 3 == 2 else "f"
            print(f"{kind} {ch['size']:>10} {ch['name']}")
    elif cmd == "get":
        e = n.lookup(sys.argv[4])
        open(sys.argv[5], "wb").write(n.read(e))
        print(f"wrote {e['size']} bytes")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main()
