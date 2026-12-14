/*
 * Mac test harness for the RTL8152 driver core, using libusb.
 *
 *   sudo ./rtltest info   read chip version and MAC (no cable needed)
 *   sudo ./rtltest dhcp   bring the link up, send a DHCP DISCOVER, print
 *                         received frames for 15 s (needs a cable to a router)
 *
 * Root is needed to take the adapter away from macOS's AppleUserECM driver
 * and switch it from configuration 2 (CDC ECM) to 1 (Realtek vendor mode).
 * Unplug and replug the adapter afterwards to give it back to macOS.
 */
#include <libusb-1.0/libusb.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include "rtl8152.h"

typedef struct {
    libusb_device_handle *h;
    uint8_t ep_in, ep_out, ep_intr;
} usbctx;

static int c_in(void *c, uint8_t rt, uint8_t rq, uint16_t v, uint16_t i, void *b, uint16_t l)
{
    return libusb_control_transfer(((usbctx *)c)->h, rt, rq, v, i, b, l, 1000);
}
static int c_out(void *c, uint8_t rt, uint8_t rq, uint16_t v, uint16_t i, const void *b, uint16_t l)
{
    return libusb_control_transfer(((usbctx *)c)->h, rt, rq, v, i, (void *)b, l, 1000);
}
static int b_in(void *c, void *b, int l, int t)
{
    int got = 0;
    int r = libusb_bulk_transfer(((usbctx *)c)->h, ((usbctx *)c)->ep_in, b, l, &got, t);
    if (r == LIBUSB_ERROR_TIMEOUT) return 0;
    return r < 0 ? r : got;
}
static int b_out(void *c, const void *b, int l, int t)
{
    int put = 0;
    int r = libusb_bulk_transfer(((usbctx *)c)->h, ((usbctx *)c)->ep_out, (void *)b, l, &put, t);
    return r < 0 ? r : put;
}
static void s_ms(void *c, int ms) { (void)c; usleep(ms * 1000); }
static void lg(void *c, const char *m) { (void)c; printf("  [rtl] %s\n", m); }

static void die(const char *what, int r)
{
    fprintf(stderr, "%s: %s\n", what, libusb_error_name(r));
    exit(1);
}

static void print_mac(const char *label, const uint8_t *m)
{
    printf("%s%02x:%02x:%02x:%02x:%02x:%02x\n", label, m[0], m[1], m[2], m[3], m[4], m[5]);
}

/* ---- DHCP DISCOVER ---- */
static uint16_t ip_csum(const uint8_t *p, int len)
{
    uint32_t s = 0;
    for (int i = 0; i < len; i += 2) s += (p[i] << 8) | p[i + 1];
    while (s >> 16) s = (s & 0xffff) + (s >> 16);
    return ~s;
}

static int build_dhcp_discover(uint8_t *f, const uint8_t mac[6], uint32_t xid)
{
    memset(f, 0, 342);
    memset(f, 0xff, 6);                 /* dst broadcast */
    memcpy(f + 6, mac, 6);
    f[12] = 0x08; f[13] = 0x00;         /* IPv4 */
    uint8_t *ip = f + 14;
    int bootp_len = 300, udp_len = 8 + bootp_len, ip_len = 20 + udp_len;
    ip[0] = 0x45; ip[2] = ip_len >> 8; ip[3] = ip_len; ip[8] = 64; ip[9] = 17;
    memset(ip + 16, 0xff, 4);           /* dst 255.255.255.255, src 0.0.0.0 */
    uint16_t c = ip_csum(ip, 20); ip[10] = c >> 8; ip[11] = c;
    uint8_t *udp = ip + 20;
    udp[1] = 68; udp[3] = 67; udp[4] = udp_len >> 8; udp[5] = udp_len;
    uint8_t *b = udp + 8;
    b[0] = 1; b[1] = 1; b[2] = 6;       /* BOOTREQUEST, ethernet */
    b[4] = xid >> 24; b[5] = xid >> 16; b[6] = xid >> 8; b[7] = xid;
    b[10] = 0x80;                       /* broadcast flag */
    memcpy(b + 28, mac, 6);
    uint8_t *o = b + 236;
    o[0] = 99; o[1] = 130; o[2] = 83; o[3] = 99;   /* magic cookie */
    o += 4;
    *o++ = 53; *o++ = 1; *o++ = 1;                 /* DISCOVER */
    *o++ = 55; *o++ = 3; *o++ = 1; *o++ = 3; *o++ = 6;
    *o++ = 255;
    return 14 + ip_len;
}

typedef struct { const uint8_t *mac; uint32_t xid; int frames, offers; } rxstate;

static void on_frame(void *arg, const uint8_t *f, int len)
{
    rxstate *st = arg;
    st->frames++;
    uint16_t type = (f[12] << 8) | f[13];
    const char *kind = memcmp(f, "\xff\xff\xff\xff\xff\xff", 6) == 0 ? "bcast"
                     : (f[0] & 1) ? "mcast"
                     : memcmp(f, st->mac, 6) == 0 ? "to us" : "other";
    printf("  rx %4d bytes  %-5s  type %04x  from %02x:%02x:%02x:%02x:%02x:%02x",
           len, kind, type, f[6], f[7], f[8], f[9], f[10], f[11]);
    /* DHCP OFFER for our xid? */
    if (type == 0x0800 && len >= 14 + 20 + 8 + 240 && f[23] == 17 &&
        f[14 + 20 + 1] == 67 && f[14 + 20 + 3] == 68) {
        const uint8_t *b = f + 14 + 20 + 8;
        uint32_t xid = (b[4] << 24) | (b[5] << 16) | (b[6] << 8) | b[7];
        if (b[0] == 2 && xid == st->xid) {
            printf("  <-- DHCP OFFER: %d.%d.%d.%d", b[16], b[17], b[18], b[19]);
            st->offers++;
        }
    }
    printf("\n");
}

int main(int argc, char **argv)
{
    const char *mode = argc > 1 ? argv[1] : "info";
    usbctx u = {0};
    rtl_usb_ops ops = { &u, c_in, c_out, b_in, b_out, s_ms, lg };
    int r;

    if ((r = libusb_init_context(NULL, NULL, 0)) < 0) die("libusb_init", r);
    u.h = libusb_open_device_with_vid_pid(NULL, 0x0bda, 0x8152);
    if (!u.h) { fprintf(stderr, "RTL8152 (0bda:8152) not found\n"); return 1; }

    libusb_device *dev = libusb_get_device(u.h);
    int speed = libusb_get_device_speed(dev);
    int cfg = 0;
    libusb_get_configuration(u.h, &cfg);
    printf("found 0bda:8152, speed %s, active configuration %d\n",
           speed == LIBUSB_SPEED_HIGH ? "high (480M)" : speed == LIBUSB_SPEED_FULL ? "full (12M)" : "other",
           cfg);

    if (cfg != 1) {
        for (int i = 0; i < 2; i++) {
            r = libusb_detach_kernel_driver(u.h, i);
            if (r < 0 && r != LIBUSB_ERROR_NOT_FOUND)
                printf("  detach interface %d: %s\n", i, libusb_error_name(r));
        }
        if ((r = libusb_set_configuration(u.h, 1)) < 0) die("set_configuration(1)", r);
        libusb_get_configuration(u.h, &cfg);
        printf("switched to configuration %d\n", cfg);
    }
    if ((r = libusb_claim_interface(u.h, 0)) < 0) die("claim_interface(0)", r);

    struct libusb_config_descriptor *cd;
    if ((r = libusb_get_active_config_descriptor(dev, &cd)) < 0) die("config descriptor", r);
    const struct libusb_interface_descriptor *id = &cd->interface[0].altsetting[0];
    printf("interface 0: class %02x, %d endpoints:", id->bInterfaceClass, id->bNumEndpoints);
    for (int i = 0; i < id->bNumEndpoints; i++) {
        const struct libusb_endpoint_descriptor *ep = &id->endpoint[i];
        int t = ep->bmAttributes & 3;
        printf(" %02x(%s,%d)", ep->bEndpointAddress, t == 2 ? "bulk" : t == 3 ? "intr" : "?",
               ep->wMaxPacketSize);
        if (t == 2 && (ep->bEndpointAddress & 0x80)) u.ep_in = ep->bEndpointAddress;
        if (t == 2 && !(ep->bEndpointAddress & 0x80)) u.ep_out = ep->bEndpointAddress;
        if (t == 3) u.ep_intr = ep->bEndpointAddress;
    }
    printf("\n");
    libusb_free_config_descriptor(cd);

    rtl8152 tp;
    if ((r = rtl8152_probe(&tp, &ops, speed == LIBUSB_SPEED_FULL)) < 0) die("probe", r);
    printf("chip version %04x (%s)\n", tp.version,
           tp.version == 0x4c00 ? "RTL_VER_01" : tp.version == 0x4c10 ? "RTL_VER_02" : "unknown");
    uint8_t mac[6];
    if ((r = rtl8152_read_mac(&tp, mac)) < 0) die("read mac", r);
    print_mac("MAC ", mac);

    if (strcmp(mode, "dhcp") == 0) {
        if ((r = rtl8152_init(&tp)) < 0) die("init", r);
        if ((r = rtl8152_up(&tp)) < 0) die("up", r);
        printf("chip up, waiting for link");
        fflush(stdout);
        uint8_t link = 0;
        for (int i = 0; i < 100 && !((link = rtl8152_link(&tp)) & RTL_LINK_UP); i++) {
            usleep(100000);
            if (i % 10 == 9) { printf("."); fflush(stdout); }
        }
        printf("\n");
        if (!(link & RTL_LINK_UP)) {
            printf("no link after 10 s (status %02x). Is a cable plugged into a router?\n", link);
            return 2;
        }
        printf("link up: %s, %s duplex\n",
               link & RTL_LINK_100M ? "100 Mb/s" : link & RTL_LINK_10M ? "10 Mb/s" : "?",
               link & RTL_LINK_FULL_DUP ? "full" : "half");

        static uint8_t frame[1600], txbuf[1600], rxbuf[16384];
        rxstate st = { mac, (uint32_t)time(NULL) ^ 0x5a5a1234, 0, 0 };
        int flen = build_dhcp_discover(frame, mac, st.xid);
        r = rtl8152_send(&tp, frame, flen, txbuf);
        printf("sent DHCP DISCOVER (%d bytes): %s\n", flen, r < 0 ? libusb_error_name(r) : "ok");

        time_t end = time(NULL) + 15;
        int resent = 0;
        while (time(NULL) < end) {
            int n = b_in(&u, rxbuf, sizeof(rxbuf), 500);
            if (n < 0) { printf("bulk in: %s\n", libusb_error_name(n)); break; }
            if (n > 0 && rtl8152_rx_parse(rxbuf, n, on_frame, &st) < 0)
                printf("  malformed rx buffer (%d bytes)\n", n);
            if (!st.offers && !resent && time(NULL) > end - 10) {
                rtl8152_send(&tp, frame, flen, txbuf);
                printf("resent DHCP DISCOVER\n");
                resent = 1;
            }
        }
        printf("received %d frames, %d DHCP offers\n", st.frames, st.offers);
        rtl8152_down(&tp);
    }

    libusb_release_interface(u.h, 0);
    libusb_close(u.h);
    libusb_exit(NULL);
    return 0;
}
