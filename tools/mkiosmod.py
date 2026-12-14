#!/usr/bin/env python3
"""Turn a linked big-endian ARM ELF into an IOS module ELF.

Mirrors the layout of IOS58's own modules: OSABI 0x61, e_flags 0x606, five program
headers (PHDR, NOTE, header LOAD, code LOAD, bss LOAD) and a module note with
process ID, entry point, priority and stack.

Usage: mkiosmod.py <in.elf> <out.elf> --pid 8 --prio 0x40 --stack main_stack:0x1000
"""
import argparse, struct, sys


def read_elf(path):
    d = open(path, "rb").read()
    assert d[:4] == b"\x7fELF" and d[5] == 2, "need a big-endian ELF32"
    entry, phoff, shoff = struct.unpack(">III", d[0x18:0x24])
    shentsize, shnum, shstrndx = struct.unpack(">HHH", d[0x2e:0x34])
    secs = []
    for i in range(shnum):
        s = struct.unpack(">10I", d[shoff + i * shentsize: shoff + i * shentsize + 40])
        secs.append(s)
    strtab = secs[shstrndx]
    names = d[strtab[4]: strtab[4] + strtab[5]]
    out = {}
    symtab = None
    for s in secs:
        name = names[s[0]: names.index(b"\0", s[0])].decode()
        out[name] = s
        if s[1] == 2:
            symtab = s
    syms = {}
    if symtab:
        strs = secs[symtab[6]]
        sd = d[strs[4]: strs[4] + strs[5]]
        for off in range(symtab[4], symtab[4] + symtab[5], 16):
            n, val, size, info, other, shndx = struct.unpack(">IIIBBH", d[off: off + 16])
            if n:
                syms[sd[n: sd.index(b"\0", n)].decode()] = val
    return d, entry, out, syms


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("inp")
    ap.add_argument("out")
    ap.add_argument("--pid", type=lambda x: int(x, 0), required=True)
    ap.add_argument("--prio", type=lambda x: int(x, 0), required=True)
    ap.add_argument("--stack", required=True, help="symbol:size")
    a = ap.parse_args()

    d, entry, secs, syms = read_elf(a.inp)
    text = secs[".text"]
    bss = secs[".bss"]
    if ".data" in secs and secs[".data"][5]:
        sys.exit(".data must be empty")
    code = d[text[4]: text[4] + text[5]]
    text_addr, bss_addr, bss_size = text[3], bss[3], bss[5]
    stack_sym, stack_size = a.stack.split(":")
    stack_base = syms[stack_sym]
    stack_size = int(stack_size, 0)

    note_desc = struct.pack(">10I",
                            0x0b, a.pid,
                            0x09, entry,
                            0x7d, a.prio,
                            0x7e, stack_size,
                            0x7f, stack_base)
    note = struct.pack(">III", 0, len(note_desc), 6) + note_desc  # 0x34 bytes

    ehsize, phnum = 0x34, 5
    phdrs_off = ehsize
    note_off = phdrs_off + phnum * 0x20          # 0xd4
    code_off = note_off + len(note)              # 0x108
    bss_off = code_off + len(code)

    def ph(t, off, va, sz, msz, fl, al):
        return struct.pack(">8I", t, off, va, va, sz, msz, fl, al)

    phdrs = b"".join([
        ph(6, phdrs_off, 0, phnum * 0x20, phnum * 0x20, 0xf00000, 4),
        ph(4, note_off, phnum * 0x20, len(note), len(note), 0xf00000, 4),
        ph(1, phdrs_off, 0, code_off - phdrs_off, code_off - phdrs_off, 0xf00000, 0x4000),
        ph(1, code_off, text_addr, len(code), len(code), 0xf00005, 4),
        ph(1, bss_off, bss_addr, 0, bss_size, 0xf00006, 0x20),
    ])
    ident = b"\x7fELF" + bytes([1, 2, 1, 0x61, 1]) + b"\0" * 7
    ehdr = ident + struct.pack(">HHIIIIIHHHHHH", 2, 0x28, 1, entry, phdrs_off, 0,
                               0x606, ehsize, 0x20, phnum, 0, 0, 0)
    out = ehdr + phdrs + note + code
    open(a.out, "wb").write(out)
    print(f"{a.out}: entry {entry:#x}, code {len(code):#x} @ {text_addr:#x}, "
          f"bss {bss_size:#x} @ {bss_addr:#x}, stack {stack_size:#x} @ {stack_base:#x}")


if __name__ == "__main__":
    main()
