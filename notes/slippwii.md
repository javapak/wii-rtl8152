# SlippWii on IOS248

SlippWii (Slippi Nintendont fork) boots IOS58 by reading its TMD and kernel from NAND
(`Nintendont/loader/source/Patches.c`, `TitleID_IOS58`) and booting the patched kernel with
version `title<<16 | rev`; IOS then loads that title's modules. IOS248's kernel content is
identical to IOS58's, so pointing that title ID at 0x1000000F8 is the whole change.

Patched release 1.8.4 (`slippwii-release/stock/apps/SlippWii/boot.dol`, sha1 a177a7c8...):
four `li rX,0x3a` -> `li rX,0xf8`, file offsets 0x5b600, 0x5b654 (ES_GetStoredTMDSize /
ES_GetStoredTMD, r3:r4) and 0x5b7c4, 0x5b950 (their error gprintfs, r5:r6).
Result sha1 22d101f4..., packaged as `out/slippwii-rtl/apps/SlippWii-RTL`.

The loader's own networking (Check for Updates, Lucky Stats) runs before the reload, on the
Homebrew Channel's IOS58, so it can't use the Realtek adapter. Online play runs inside the
Nintendont kernel on IOS248 and can.
The built-in updater writes to apps/SlippWii, so it never replaces the patched copy.
