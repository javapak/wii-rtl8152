#!/usr/bin/env python3
"""Wrap raw big-endian ARM code in a minimal ELF with a .text section and
optional mapping symbols ($a / $t / $d) so llvm-objdump can disassemble it.

Usage: wrapelf.py <in.bin> <out.o> <load addr hex> [sym=addr ...]
  sym can be $a, $t, $d or any function name (e.g. main=0x13aa0000).
"""
import struct, sys

src, dst, base = sys.argv[1], sys.argv[2], int(sys.argv[3], 16)
code = open(src, "rb").read()
syms = []
for s in sys.argv[4:]:
    name, addr = s.split("=")
    syms.append((name, int(addr, 16)))

shstr = b"\0.text\0.symtab\0.strtab\0.shstrtab\0"
strtab = b"\0"
symtab = b"\0" * 16
for name, addr in sorted(syms, key=lambda x: x[1]):
    off = len(strtab)
    strtab += name.encode() + b"\0"
    typ = 0 if name.startswith("$") else 2  # NOTYPE / FUNC
    symtab += struct.pack(">IIIBBH", off, addr, 0, typ, 0, 1)

ehsize, shentsize = 52, 40
text_off = ehsize
symtab_off = text_off + len(code)
symtab_off += (-symtab_off) % 4
strtab_off = symtab_off + len(symtab)
shstr_off = strtab_off + len(strtab)
sh_off = shstr_off + len(shstr)
sh_off += (-sh_off) % 4

def sh(name, typ, flags, addr, off, size, link=0, info=0, align=1, entsize=0):
    return struct.pack(">10I", name, typ, flags, addr, off, size, link, info, align, entsize)

shdrs = sh(0, 0, 0, 0, 0, 0)
shdrs += sh(shstr.index(b".text"), 1, 6, base, text_off, len(code), align=4)
shdrs += sh(shstr.index(b".symtab"), 2, 0, 0, symtab_off, len(symtab), link=3, info=len(syms) + 1, align=4, entsize=16)
shdrs += sh(shstr.index(b".strtab"), 3, 0, 0, strtab_off, len(strtab))
shdrs += sh(shstr.index(b".shstrtab"), 3, 0, 0, shstr_off, len(shstr))

ident = b"\x7fELF" + bytes([1, 2, 1, 0]) + b"\0" * 8
hdr = ident + struct.pack(">HHIIIIIHHHHHH", 1, 40, 1, base, 0, sh_off,
                          0x05000000, ehsize, 0, 0, shentsize, 5, 4)
out = bytearray(hdr)
out += code
out += b"\0" * (symtab_off - len(out))
out += symtab + strtab + shstr
out += b"\0" * (sh_off - len(out))
out += shdrs
open(dst, "wb").write(out)
