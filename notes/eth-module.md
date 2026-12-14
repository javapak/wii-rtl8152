# IOS58 ETH module: what it does

Source: IOS58 v6176 from my own NAND backup, content index 17 (cid 0x16, shared1 00000043.app),
`$IOSVersion: ETH: 04/13/10 07:48:54 64M`. Extracted to `work/ios58/eth.elf`.

Tooling: `tools/sffs.py` (NAND reader), `tools/wrapelf.py` (wraps raw code for llvm-objdump).
Disassembly: `work/ios58/eth_thumb.s` (Thumb, syscalls and veneers labelled).

## Layout

| Range (vaddr)              | What                                         |
|----------------------------|----------------------------------------------|
| 0x13aa0000–0x13aa0047      | ARM entry stub: sets stack, jumps to main (Thumb 0x13aa079c) |
| 0x13aa0048–0x13aa256f      | Thumb code (+ literal pools). ARM helper at 0x13aa1c20 (memcpy-like) |
| 0x13aa2570–0x13aa2847      | ARM syscall stubs 0x00–0x5a (`e6000010 | n<<5`) |
| 0x13aa2848–0x13aa2a8f      | Thumb→ARM veneers (`bx pc; nop; b stub`) |
| 0x13aa2a90–0x13aa2bf3      | rodata: version string, device names, ioctlv jump table @0x13aa2ac4 |
| 0x13aa3000 (+0xd5c0)       | BSS (~53 KB) |

Code is ~9.5 KB. Small enough to replace with a new module written in C.

## Upper side: /dev/net/usbeth/top (used by the network stack, module 06)

main (0x13aa079c) opens `/dev/usb/ven` and `/dev/net/ip/bottom`, creates a queue,
`register_device("/dev/net/usbeth/top")`, then loops on `mq_recv`:

- open (1), close (2): accepted
- ioctlv (7): command must be 0x20001–0x2000a, dispatched via jump table:

Open is single-client: a second open returns -5. Opening also opens `/dev/net/ip/bottom`
and sets the thread priority to 0x3e.

ioctlv request layout: `[req+0xc]` ioctl, `[+0x10]` in-count, `[+0x14]` io-count,
`[+0x18]` vectors `{void *buf; u32 len}`.

| ioctlv  | handler    | in/io | buffer | meaning |
|---------|------------|-------|--------|---------|
| 0x20001 | 0x13aa0b1a | 1/0 | 40 B packet descriptor | **Send packet.** Payload len at desc+0x16 must be ≤ 1514 (1500 + 14), else -0x17. Fails with -0xa if link isn't up (state byte +0x4c != 1). Calls TX (0x13aa11cc). |
| 0x20002 | 0x13aa0a92 | any | – | **Bring interface up.** Waits up to 100 × 10 ms for an adapter, then hands the request to the worker thread (event 1); the reply is deferred. |
| 0x20003 | 0x13aa0a92 | any | – | **Bring interface down.** Same path, worker event 2, deferred reply. |
| 0x20004 | 0x13aa0bd6 | 1/0 | 32 B | **Set multicast filter.** `+4` = count (≤ 4), then up to 4 × 6-byte MACs. Stored at state+0x50; if up, pushed to hardware (0x13aa1068: WRITE_MULTI_FILTER / RX_CTL). |
| 0x20005 | 0x13aa099c | 1/0 | 6 B | **Set MAC address** (0x13aa102c → WRITE_NODE_ID). |
| 0x20006 | 0x13aa0b94 | 0/1 | 6 B | **Get MAC address** (0x13aa0fec → READ_NODE_ID). |
| 0x20007 | –          |     |      | unused (-4) |
| 0x20008 | 0x13aa0b66 | 0/1 | 36 B | **Get statistics**: 9 u32 counters copied from state+0x10. |
| 0x20009 | 0x13aa0a2a | 1/0 | 12 B | **Set link mode.** `{u32 advertise; u32 mask; u16 speed (10/100/1000); u8 duplex; u8 autoneg}`, checked against capability bits at state+0x34, else -0x10. Stored at state+0x40. |
| 0x2000a | 0x13aa09ec | 0/1 | 12 B | **Get link mode** (same struct). |

Statistics counters (state+0x10 …): +0x10 rx unicast, +0x14 rx multicast/broadcast,
+0x18 rx dropped (filter or no buffer), +0x1c rx errors, +0x20 tx unicast, +0x24 tx multicast,
+0x28 tx busy, +0x2c tx errors.

## Packet buffers

Packets are not plain memory: they're 40-byte descriptors from an IOS-wide packet pool,
handled through syscalls shared by the network modules. Seen here:

| syscall | use (inferred) |
|---------|----------------|
| 0x36 | allocate packet (`alloc(0, size)`) |
| 0x37 | free packet |
| 0x3a | append `n` bytes, returns pointer (like `skb_put`) |
| 0x3b | prepend `n` bytes of headroom, returns pointer (like `skb_push`) |
| 0x3c | remove `n` bytes from the front (like `skb_pull`) |

Descriptor fields used: +0x10 data pointer, +0x16 u16 length.

## Transmit (0x13aa11cc)

1. `push(desc, 4)` to make room for the ASIX header (failure → -0x16, counted as busy).
2. Header = `u16le len, u16le ~len`.
3. Bulk OUT on endpoint 0x03 with header + frame.
4. `pull(desc, 4)` to restore it, then the caller frees the packet.

## Receive (thread at 0x13aa00a0, parser 0x13aa1234)

1. Bulk IN on endpoint 0x82 into one large buffer; it can hold several frames.
2. Each frame starts with the 4-byte `len, ~len` header (checked; mismatch → -0x14 and the
   buffer is dropped). Frames are padded to an even length.
3. Frames ≤ 13 bytes are counted as errors. Destination MAC is filtered: own MAC,
   broadcast, or one of the multicast list.
4. Allocate `len + 2`, copy the 14-byte Ethernet header, insert 2 zero bytes (so the IP header
   is 4-byte aligned), copy the payload.
5. Deliver with `ioctlv(ip_bottom_fd, 0x10001, in=2: {u32 2, 4 B}, {packet desc, 40 B})`.

## Lower side: /dev/usb/ven (IOS58 "USBv5" interface, same as libogc)

Device matching (0x13aa19b0): GetDeviceChange (ioctl 1, async) returns 12-byte entries
`{u32 device_id; u16 vid; u16 pid; u32 token}`. The driver accepts only **vid:pid == 0b95:7720**
(literal @0x13aa1ab8), then ATTACH (4), SUSPEND_RESUME (0x10, resume), GETDEVPARAMS (3, 0xc0-byte buf).

Transfer wrappers:
- 0x13aa1ac0: control message, ioctl 0x12. Args: (fd, dev_id, bmRequestType, bRequest, wValue, wIndex, wLength, buf)
- 0x13aa1b24: interrupt message, ioctlv 0x13 (link-status endpoint)
- 0x13aa1b7c: bulk message, ioctlv 0x15 (packet data)

### ASIX vendor commands it sends (bRequest values seen at call sites)

| bRequest | dir | len | AX88772 meaning |
|----------|-----|-----|-----------------|
| 0x06 | out | 0 | SET_SW_MII |
| 0x07 | in  | 2 | READ_MII_REG |
| 0x08 | out | 2 | WRITE_MII_REG |
| 0x09 | in  | 1 | STATMNGSTS_REG |
| 0x0a | out | 0 | SET_HW_MII |
| 0x0b | in  | 2 | READ_EEPROM |
| 0x0f | in  | 2 | READ_RX_CTL |
| 0x10 | out | 0 | WRITE_RX_CTL |
| 0x11 | in  | 3 | READ_IPG012 |
| 0x12 | out | 0 | WRITE_IPG0 |
| 0x13 | in  | 6 | READ_NODE_ID (MAC) |
| 0x14 | out | 6 | WRITE_NODE_ID |
| 0x16 | out | 8 | WRITE_MULTI_FILTER |
| 0x19 | in  | 2 | READ_PHY_ID |
| 0x1a | in  | 2 | READ_MEDIUM_STATUS |
| 0x1b | out | 0 | WRITE_MEDIUM_MODE |
| 0x1c | in  | 1 | READ_MONITOR_MODE |
| 0x1d | out | 0 | WRITE_MONITOR_MODE |
| 0x20 | out | 0 | SW_RESET |
| 0x22 | out | 0 | SW_PHY_SELECT |

## Implications for an RTL8152 replacement

The ASIX specifics are confined to: the VID/PID match, the ~20 control-request call sites,
the bulk framing (AX88772: 4-byte `len | ~len<<16` header per packet), and the interrupt
endpoint format. The /dev/net/usbeth/top interface and the USBv5 plumbing can stay the same.

RTL8152 (from Linux r8152.c) instead uses:
- VID:PID 0bda:8152
- register access via vendor requests 0x05 (bmRequestType 0xc0 read / 0x40 write) with
  wValue = register address, wIndex = PLA (0x0100) or USB (0x0000) block + byte-enable mask
- RX: 24-byte rx_desc before each packet; TX: 8-byte tx_desc
- interrupt endpoint: 2-byte status, link bit

## What has to change for RTL8152

| Piece | ASIX (now) | RTL8152 (needed) |
|-------|-----------|------------------|
| Match | 0b95:7720 | 0bda:8152 |
| Init / MAC / filter / link | ~20 ASIX vendor commands | Register reads/writes via request 0x05 (PLA/USB blocks), init sequence from Linux `r8152b_init` / `rtl8152_up` |
| TX header | 4 B `len, ~len` | 8 B `tx_desc` (opts1: len + FS/LS bits, opts2) |
| RX header | 4 B per frame, 2-byte aligned | 24 B `rx_desc` per frame, frames 8-byte aligned, 4-byte CRC included in length |
| Endpoints | bulk out 0x03, bulk in 0x82 | read from the descriptors (typically out 0x02, in 0x81, interrupt 0x83) |
| Link status | interrupt endpoint, ASIX format | interrupt endpoint 2-byte status, or poll PLA_PHYSTATUS |

The /dev/net/usbeth/top interface, the USB plumbing, the packet-pool calls and the
/dev/net/ip/bottom delivery all stay exactly the same.

Open risk: TX does `push(desc, 4)`. RTL8152 needs 8 bytes; if the pool doesn't leave that much
headroom, copy into a driver-owned bounce buffer instead.

## Next

1. Confirm the packet-pool syscall numbers (0x36–0x3c) against WiiBrew or another IOS module.
2. Decide: binary patch vs. new C module exposing the same interface (leaning new module).
3. Prototype the RTL8152 init and framing on the Mac with libusb.
