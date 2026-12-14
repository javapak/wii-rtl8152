#!/usr/bin/env python3
"""Build a fakesigned WAD of a (modified) IOS from decrypted contents.

Usage:
  mkwad.py --tmd title.tmd --tik ticket.tik --certs cert.sys --keys keys.bin \
           --contents DIR --replace 17=module.app --slot 248 --out IOS248.wad

DIR holds the decrypted contents as NN_cccccccc.app (content index NN).
The ticket's title key is re-encrypted for the new title ID with the console's
common key (from the BootMii keys.bin). The TMD and ticket are fakesigned
(zeroed RSA signature, padding bytes brute-forced until SHA-1 starts with 00),
which only installs on an IOS with ES signature patches, such as d2x cIOS.
"""
import argparse, ctypes, ctypes.util, glob, hashlib, os, struct, sys

_cc = ctypes.CDLL(ctypes.util.find_library("System"))


def aes_cbc(encrypt, key, iv, data):
    assert len(data) % 16 == 0
    out = ctypes.create_string_buffer(len(data))
    moved = ctypes.c_size_t(0)
    rc = _cc.CCCrypt(0 if encrypt else 1, 0, 0, key, 16, iv, data, len(data),
                     out, len(data), ctypes.byref(moved))
    if rc != 0:
        raise RuntimeError(f"CCCrypt {rc}")
    return out.raw[:moved.value]


def align(n, a=0x40):
    return (n + a - 1) // a * a


def pad(b, a=0x40):
    return b + b"\0" * (align(len(b), a) - len(b))


def fakesign(blob, body_off, scratch_off):
    """Zero the RSA signature, then vary 2 scratch bytes until SHA-1(body)[0] == 0."""
    b = bytearray(blob)
    b[4:4 + 0x100] = b"\0" * 0x100
    for i in range(0x10000):
        b[scratch_off:scratch_off + 2] = struct.pack(">H", i)
        if hashlib.sha1(b[body_off:]).digest()[0] == 0:
            return bytes(b)
    raise RuntimeError("fakesign failed")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tmd", required=True)
    ap.add_argument("--tik", required=True)
    ap.add_argument("--certs", required=True)
    ap.add_argument("--keys", required=True)
    ap.add_argument("--contents", required=True)
    ap.add_argument("--replace", action="append", default=[], help="INDEX=file")
    ap.add_argument("--slot", type=lambda x: int(x, 0), required=True)
    ap.add_argument("--version", type=lambda x: int(x, 0))
    ap.add_argument("--out", required=True)
    a = ap.parse_args()

    tmd = bytearray(open(a.tmd, "rb").read())
    tik = bytearray(open(a.tik, "rb").read())
    certs = open(a.certs, "rb").read()
    common_key = open(a.keys, "rb").read()[0x114:0x124]
    replace = {int(k): v for k, v in (r.split("=") for r in a.replace)}

    old_tid = bytes(tik[0x1dc:0x1e4])
    new_tid = struct.pack(">II", 1, a.slot)
    if tik[0x1f1] != 0:
        sys.exit("only common-key index 0 tickets are supported")

    # title key: decrypt with the old title ID as IV, re-encrypt with the new one
    title_key = aes_cbc(False, common_key, old_tid + b"\0" * 8, bytes(tik[0x1bf:0x1cf]))
    tik[0x1bf:0x1cf] = aes_cbc(True, common_key, new_tid + b"\0" * 8, title_key)
    tik[0x1dc:0x1e4] = new_tid
    tmd[0x18c:0x194] = new_tid
    if a.version is not None:
        tmd[0x1dc:0x1de] = struct.pack(">H", a.version)
        tik[0x1e6:0x1e8] = struct.pack(">H", a.version)

    n = struct.unpack(">H", tmd[0x1de:0x1e0])[0]
    data = b""
    for i in range(n):
        o = 0x1e4 + i * 0x24
        cid, idx, typ, size = struct.unpack(">IHHQ", tmd[o:o + 16])
        if idx in replace:
            c = open(replace[idx], "rb").read()
            typ = 0x0001                       # modified: no longer a shared content
            print(f"content {idx:2}: replaced with {replace[idx]} ({len(c)} bytes)")
        else:
            c = open(glob.glob(os.path.join(a.contents, f"{idx:02}_*.app"))[0], "rb").read()
            if len(c) != size or hashlib.sha1(c).digest() != bytes(tmd[o + 16:o + 36]):
                sys.exit(f"content {idx} does not match the TMD")
        struct.pack_into(">IHHQ", tmd, o, cid, idx, typ, len(c))
        tmd[o + 16:o + 36] = hashlib.sha1(c).digest()
        iv = struct.pack(">H", idx) + b"\0" * 14
        enc = aes_cbc(True, title_key, iv, pad(c, 16))
        data += pad(enc)

    tmd = fakesign(bytes(tmd), 0x140, 0x1c6)   # 0x1c6: reserved bytes in the TMD header
    tik = fakesign(bytes(tik), 0x140, 0x1f2)   # 0x1f2: unused bytes in the ticket

    hdr = struct.pack(">IHHIIIIII", 0x20, 0x4973, 0, len(certs), 0, len(tik), len(tmd),
                      len(data), 0)
    wad = pad(hdr) + pad(certs) + pad(tik) + pad(tmd) + data
    open(a.out, "wb").write(wad)
    print(f"{a.out}: {len(wad)} bytes, title {new_tid.hex()}, {n} contents")


if __name__ == "__main__":
    main()
