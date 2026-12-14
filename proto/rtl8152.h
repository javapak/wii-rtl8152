/*
 * Minimal RTL8152 driver core.
 *
 * Portable on purpose: no libc beyond memcpy/memset, explicit little-endian
 * packing, and all USB access goes through rtl_usb_ops. The Mac prototype
 * plugs libusb in; the Wii IOS module will plug /dev/usb/ven in.
 *
 * Register map and init sequence follow the Linux r8152 driver.
 */
#ifndef RTL8152_H
#define RTL8152_H

#include <stddef.h>
#include <stdint.h>

typedef struct {
    void *ctx;
    /* Control transfers. Return bytes transferred or < 0 on error. */
    int (*ctrl_in)(void *ctx, uint8_t req_type, uint8_t req, uint16_t value,
                   uint16_t index, void *buf, uint16_t len);
    int (*ctrl_out)(void *ctx, uint8_t req_type, uint8_t req, uint16_t value,
                    uint16_t index, const void *buf, uint16_t len);
    /* Bulk transfers. Return bytes transferred or < 0 on error. */
    int (*bulk_in)(void *ctx, void *buf, int len, int timeout_ms);
    int (*bulk_out)(void *ctx, const void *buf, int len, int timeout_ms);
    void (*sleep_ms)(void *ctx, int ms);
    void (*log)(void *ctx, const char *msg);
} rtl_usb_ops;

typedef struct {
    const rtl_usb_ops *usb;
    uint16_t version;      /* PLA_TCR1 & VERSION_MASK */
    uint16_t ocp_base;     /* cached PHY OCP window */
    uint8_t mac[6];
    int full_speed;        /* USB 1.1 link (Wii OHCI) vs high speed */
    int err;               /* first control-transfer error seen */
} rtl8152;

/* Link status bits from PLA_PHYSTATUS (byte). */
#define RTL_LINK_FULL_DUP 0x01
#define RTL_LINK_UP       0x02
#define RTL_LINK_10M      0x04
#define RTL_LINK_100M     0x08

#define RTL_TX_DESC_LEN 8
#define RTL_RX_DESC_LEN 24
#define RTL_RX_ALIGN    8
#define RTL_MAX_FRAME   1514

int  rtl8152_probe(rtl8152 *tp, const rtl_usb_ops *usb, int full_speed);
int  rtl8152_read_mac(rtl8152 *tp, uint8_t mac[6]);
int  rtl8152_set_mac(rtl8152 *tp, const uint8_t mac[6]);
int  rtl8152_init(rtl8152 *tp);   /* one-time chip setup (r8152b_init) */
int  rtl8152_up(rtl8152 *tp);     /* leave OOB, enable RX/TX (rtl8152_up) */
void rtl8152_down(rtl8152 *tp);
uint8_t rtl8152_link(rtl8152 *tp);
/* rx filter: accept own MAC + broadcast; allmulti accepts all multicast,
 * otherwise mcast[0..count) are hashed into PLA_MAR. promisc accepts all. */
int  rtl8152_set_rx_mode(rtl8152 *tp, int promisc, int allmulti,
                         const uint8_t (*mcast)[6], int count);

/* Build a TX buffer: 8-byte tx_desc + frame. Returns total length. */
int  rtl8152_tx_frame(uint8_t *out, const uint8_t *frame, int len);
int  rtl8152_send(rtl8152 *tp, const uint8_t *frame, int len, uint8_t *scratch);

/* Walk an RX bulk buffer. Calls cb for each frame (CRC stripped).
 * Returns number of frames, or < 0 if the buffer is malformed. */
typedef void (*rtl_rx_cb)(void *arg, const uint8_t *frame, int len);
int  rtl8152_rx_parse(const uint8_t *buf, int len, rtl_rx_cb cb, void *arg);

#endif
