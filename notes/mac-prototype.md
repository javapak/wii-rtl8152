# RTL8152 Mac prototype (2026-12-13)

Code: `proto/rtl8152.{c,h}` (portable driver core), `proto/mac_test.c` (libusb harness).
Build: `make -C proto`. Run: `proto/rtltest info` or `proto/rtltest dhcp`.

## Result: works end to end

```
found 0bda:8152, speed high (480M), active configuration 2
switched to configuration 1
interface 0: class ff, 3 endpoints: 81(bulk,512) 02(bulk,512) 83(intr,2)
chip version 4c10 (RTL_VER_02)
MAC 00:e0:4c:36:01:2b
link up: 100 Mb/s, full duplex
sent DHCP DISCOVER (342 bytes): ok
... (aggregated RX buffers parsed correctly, ~75 frames in 15 s)
resent DHCP DISCOVER
rx 342 bytes bcast type 0800 ... <-- DHCP OFFER: 10.0.0.126
```

So the register access, init sequence, TX descriptor, RX descriptor parsing (with
aggregation) and rx filter (own MAC + broadcast + all multicast) are all confirmed on real
hardware.

## Findings

- **Two USB configurations.** Config 1 = vendor class 0xff (what we drive). Config 2 = CDC ECM,
  which macOS picks by default and drives with AppleUserECM (shows up as en7). The Wii driver
  must make sure config 1 is active.
- **No root needed on macOS.** Detaching AppleUserECM fails (LIBUSB_ERROR_ACCESS), but
  `set_configuration(1)` still succeeds and the vendor interface can be claimed. Replug to give
  the adapter back to macOS.
- **Endpoints:** bulk IN 0x81, bulk OUT 0x02, interrupt IN 0x83 (2-byte status).
  The ASIX driver used IN 0x82 / OUT 0x03, so the endpoint numbers must change too.
- **Chip is RTL_VER_02** (TCR1 & 0x7cf0 = 0x4c10). No firmware blob was needed.
- **First DISCOVER right after link-up got no answer**; the one sent ~5 s later did.
  Probably the switch port wasn't forwarding yet. The Wii's DHCP client retries, so this
  should be harmless, but the Wii driver could delay reporting "link up" by a second or two.
- RX aggregation is on (USB_USB_CTRL), so one bulk read returns several frames, each with a
  24-byte rx_desc, 8-byte aligned. That maps well onto the existing receive thread, which
  already loops over multiple frames per bulk buffer.

## Not tested yet

- USB full speed (12 Mb/s). The Mac link is high speed. If IOS58 runs the port at full
  speed, the RX FIFO thresholds switch (handled in `exit_oob` via `full_speed`).
- Through the dongle's GenesysLogic hub on the Wii (it was in the path on the Mac and worked).
- Multicast hash filtering (only "accept all multicast" was exercised).
- Setting the MAC address, link-mode changes, and the interrupt endpoint.
