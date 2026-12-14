# Installing IOS248 (IOS58 + RTL8152 ETH module)

File: `out/IOS248-rtl8152.wad` (title 00000001-000000f8, IOS58 v6176 base).
Rebuild: `make -C module && python3 tools/mkwad.py --tmd work/ios58/title.tmd
--tik work/ios58/ticket.tik --certs work/cert.sys --keys keys.bin --contents work/ios58
--replace 17=module/eth-rtl8152.app --slot 248 --out out/IOS248-rtl8152.wad`

**Keep it private.** It contains Nintendo's IOS58 code and is encrypted for your console's
common key setup; don't share the WAD.

## Why this is safe

- Slot 248 was empty on this Wii. Nothing loads IOS248 unless you explicitly tell a
  homebrew app or USB loader to use it, so installing it changes nothing at boot.
- The System Menu (IOS80), the existing cIOS in 249/250/222/223 and BootMii (254) are untouched.
- 18 of the 19 contents are byte-identical to your installed IOS58 (verified by SHA-1).

## Install

1. Copy `IOS248-rtl8152.wad` to `SD:/wad/`.
2. Open a WAD manager (e.g. YAWMM or Wii Mod Lite) from the Homebrew Channel and let it use
   **IOS249** (your d2x cIOS). The WAD is fakesigned, so it only installs on an IOS with
   signature patches.
3. Install the WAD. It should report title 00000001-000000F8.

## Undo

- Uninstall title 00000001-000000F8 in the same WAD manager, or
- Restore the NAND backup with BootMii (last resort; not needed for this).

## Test (next step)

A small homebrew app that reloads into IOS248, calls `net_init()`, prints the IP it gets and
writes a log to SD. Needs devkitPPC + libogc on the Mac.
