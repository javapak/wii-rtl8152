/*
 * Replacement ETH module for IOS58: same /dev/net/usbeth/top interface as
 * Nintendo's ASIX AX88772 driver, but drives a Realtek RTL8152 (0bda:8152).
 *
 * Structure mirrors the original (see notes/eth-module.md):
 *   main thread    - resource manager for /dev/net/usbeth/top
 *   control thread - /dev/usb/ven device changes, up/down, 1 s link timer
 *   rx thread      - bulk IN, frame filtering, delivery to /dev/net/ip/bottom
 */
#include "ios.h"
#include "../proto/rtl8152.h"

#define ALIGNED(n) __attribute__((aligned(n)))

/* ---- freestanding libc bits (also used by GCC for struct copies) ---- */
void *memcpy(void *d, const void *s, size_t n)
{
    u8 *dd = d; const u8 *ss = s;
    while (n--) *dd++ = *ss++;
    return d;
}
void *memset(void *d, int c, size_t n)
{
    u8 *dd = d;
    while (n--) *dd++ = (u8)c;
    return d;
}
int memcmp(const void *a, const void *b, size_t n)
{
    const u8 *x = a, *y = b;
    for (; n; n--, x++, y++) if (*x != *y) return *x - *y;
    return 0;
}

/* ---- debug log, readable from PPC via /dev/net/usbeth/log ioctl 1 ---- */
#include <stdarg.h>
static char dbg_buf[4096];
static u32 dbg_len, dbg_dropped;

static char *dbg_line;
static u32 dbg_line_len;
static s32 dbg_q;                /* created in main before any thread starts */
static u32 dbg_qbuf[1];

static void dbg_putc(char c)
{
    if (dbg_line_len < 159) dbg_line[dbg_line_len++] = c;
}

/* tiny printf: %s %d %x %02x (width/zero-pad for x only) */
static void dbg(const char *fmt, ...)
{
    char line[160];
    u32 m;
    os_mq_recv(dbg_q, &m, 0);        /* one writer at a time */
    dbg_line = line;
    dbg_line_len = 0;
    va_list ap;
    va_start(ap, fmt);
    for (; *fmt; fmt++) {
        if (*fmt != '%') { dbg_putc(*fmt); continue; }
        fmt++;
        int width = 0;
        while (*fmt >= '0' && *fmt <= '9') width = width * 10 + (*fmt++ - '0');
        if (*fmt == 's') {
            const char *str = va_arg(ap, const char *);
            while (*str) dbg_putc(*str++);
        } else if (*fmt == 'd') {
            s32 v = va_arg(ap, s32);
            /* no hardware divide and no libgcc: subtract powers of ten */
            static const u32 pow10[] = { 1000000000, 100000000, 10000000, 1000000,
                                         100000, 10000, 1000, 100, 10, 1 };
            u32 u = v < 0 ? (u32)-v : (u32)v;
            int started = 0;
            if (v < 0) dbg_putc('-');
            for (int i = 0; i < 10; i++) {
                char d = '0';
                while (u >= pow10[i]) { u -= pow10[i]; d++; }
                if (d != '0' || started || i == 9) { dbg_putc(d); started = 1; }
            }
        } else if (*fmt == 'x') {
            u32 v = va_arg(ap, u32);
            int started = 0;
            for (int i = 7; i >= 0; i--) {
                int nib = (v >> (i * 4)) & 0xf;
                if (nib || started || i == 0 || i < width) {
                    dbg_putc("0123456789abcdef"[nib]);
                    started = 1;
                }
            }
        } else dbg_putc(*fmt);
    }
    va_end(ap);
    for (u32 i = 0; i < dbg_line_len; i++) {
        if (dbg_len < sizeof(dbg_buf) - 1) dbg_buf[dbg_len++] = line[i];
        else dbg_dropped++;
    }
    os_mq_send(dbg_q, 0, 0);
}

/* ---- IOS helpers ---- */
static void usleep(u32 us)
{
    u32 buf[1];
    u32 m;
    s32 q = os_mq_create(buf, 1);
    if (q < 0) return;
    s32 t = os_timer_create(us, 0, q, 0x5eed);
    if (t >= 0) {
        os_mq_recv(q, &m, 0);
        os_timer_destroy(t);
    }
    os_mq_destroy(q);
}

typedef struct { s32 q; u32 buf[1]; } mutex;
static void mutex_init(mutex *m) { m->q = os_mq_create(m->buf, 1); os_mq_send(m->q, 0, 0); }
static void lock(mutex *m) { u32 d; os_mq_recv(m->q, &d, 0); }
static void unlock(mutex *m) { os_mq_send(m->q, 0, 0); }

/* ---- /dev/usb/ven (USBv5) ---- */
#define USBV5_GETDEVICECHANGE 0x01
#define USBV5_GETDEVPARAMS    0x03
#define USBV5_ATTACH          0x04
#define USBV5_ATTACHFINISH    0x06
#define USBV5_SUSPEND_RESUME  0x10
#define USBV5_CTRLMSG         0x12
#define USBV5_BULKMSG         0x15

#define RTL_VID 0x0bda
#define RTL_PID 0x8152
#define EP_BULK_IN  0x81
#define EP_BULK_OUT 0x02

typedef struct { u32 w[16]; } usbmsg; /* 0x40 bytes, layout per field below */

typedef struct { u32 devid; u16 vid, pid; u32 token; } dev_entry;

static struct {
    usbmsg ctrl ALIGNED(32);
    usbmsg bulk_in ALIGNED(32);
    usbmsg bulk_out ALIGNED(32);
    usbmsg misc ALIGNED(32);
    u8 ctrl_data[64] ALIGNED(32);
    dev_entry devs[32] ALIGNED(32);
    u32 change_req[16] ALIGNED(32);      /* async request block for GETDEVICECHANGE */
    u8 params[0xc0] ALIGNED(32);
    u8 txbuf[RTL_TX_DESC_LEN + RTL_MAX_FRAME + 32] ALIGNED(32);
    u8 rxbuf[0x4000] ALIGNED(32);
} io;

static s32 usb_fd;               /* set by the control thread; no .data allowed */
static u32 dev_id;

static void msg_clear(usbmsg *m) { memset(m, 0, sizeof(*m)); }

static int usb_ctrl(u8 reqtype, u8 req, u16 value, u16 index, void *data, u16 len, int in)
{
    usbmsg *m = &io.ctrl;
    ioctlv v[2];
    if (len > sizeof(io.ctrl_data)) return -1;
    if (!in && len) memcpy(io.ctrl_data, data, len);
    msg_clear(m);
    u8 *b = (u8 *)m;
    *(u32 *)(b + 0x00) = dev_id;
    b[0x08] = reqtype;
    b[0x09] = req;
    *(u16 *)(b + 0x0a) = value;
    *(u16 *)(b + 0x0c) = index;
    *(u16 *)(b + 0x0e) = len;
    *(void **)(b + 0x10) = io.ctrl_data;
    v[0].data = m; v[0].len = sizeof(*m);
    v[1].data = io.ctrl_data; v[1].len = len;
    s32 r = in ? os_ioctlv(usb_fd, USBV5_CTRLMSG, 1, 1, v)
               : os_ioctlv(usb_fd, USBV5_CTRLMSG, 2, 0, v);
    if (r >= 0 && in && len) memcpy(data, io.ctrl_data, len);
    return r;
}

static int usb_bulk(usbmsg *m, u8 ep, void *data, u32 len)
{
    ioctlv v[2];
    msg_clear(m);
    u8 *b = (u8 *)m;
    *(u32 *)(b + 0x00) = dev_id;
    *(void **)(b + 0x08) = data;
    *(u32 *)(b + 0x0c) = len;
    b[0x12] = ep;
    v[0].data = m; v[0].len = sizeof(*m);
    v[1].data = data; v[1].len = len;
    return (ep & 0x80) ? os_ioctlv(usb_fd, USBV5_BULKMSG, 1, 1, v)
                       : os_ioctlv(usb_fd, USBV5_BULKMSG, 2, 0, v);
}

/* rtl_usb_ops glue */
static int op_ctrl_in(void *c, u8 rt, u8 rq, u16 v, u16 i, void *b, u16 l)
{ (void)c; return usb_ctrl(rt, rq, v, i, b, l, 1); }
static int op_ctrl_out(void *c, u8 rt, u8 rq, u16 v, u16 i, const void *b, u16 l)
{ (void)c; return usb_ctrl(rt, rq, v, i, (void *)b, l, 0); }
static int op_bulk_in(void *c, void *b, int l, int t)
{ (void)c; (void)t; return usb_bulk(&io.bulk_in, EP_BULK_IN, b, l); }
static int op_bulk_out(void *c, const void *b, int l, int t)
{ (void)c; (void)t; return usb_bulk(&io.bulk_out, EP_BULK_OUT, (void *)b, l); }
static void op_sleep(void *c, int ms) { (void)c; usleep(ms * 1000); }

static const rtl_usb_ops usb_ops = {
    0, op_ctrl_in, op_ctrl_out, op_bulk_in, op_bulk_out, op_sleep, 0
};

/* ---- driver state ---- */
typedef struct {
    u32 supported;   /* bit0 10H, 1 10F, 2 100H, 3 100F, 4 1000H, 5 1000F, 6 autoneg */
    u32 advertise;
    u16 speed;
    u8 duplex;
    u8 autoneg;
} linkmode;

#define CAPS_RTL8152 0x4f

typedef struct {
    u32 flags;       /* bit 4: accept all multicast */
    u32 count;       /* <= 4 */
    u8 addr[4][6];
} mcfilter;

enum { DEV_NONE, DEV_ATTACHED, DEV_RUNNING };
enum { WANT_DOWN = 1, WANT_UP = 2 };
enum { EV_UP = 1, EV_DOWN = 2, EV_TICK = 3, EV_EXIT = 4 };
enum { LINK_EVENT_UP = 1, LINK_EVENT_DOWN = 2 };

/* Counters returned by ioctlv 0x20008, in the original's order. */
enum { ST_RX_UCAST, ST_RX_MCAST, ST_RX_DROP, ST_RX_ERR,
       ST_TX_UCAST, ST_TX_MCAST, ST_TX_BUSY, ST_TX_ERR, ST_UNUSED, ST_COUNT };

static struct {
    u8 opened;               /* first byte: the "fd" handed out by open */
    u8 dev_state;
    u8 want;
    u8 link;
    s32 ip_fd;
    u32 stats[ST_COUNT];
    linkmode caps, mode;
    mcfilter filter;
    rtl8152 tp;
    int chip_ready;
    int full_speed;
    u32 rxbuf_size;
    s32 ctl_q;
    u32 ctl_buf[64];
    s32 timer;
    s32 rx_tid;
    ipcmessage *pending;     /* deferred reply for up/down */
    mutex chip, pend;
} eth;

u8 main_stack[0x1000] ALIGNED(32);   /* start.S points sp at its end */
static u8 ctl_stack[0x1000] ALIGNED(32);
static u8 rx_stack[0x800] ALIGNED(32);

/* ---- chip operations (called with eth.chip held) ---- */
static int chip_attach(void)
{
    if (rtl8152_probe(&eth.tp, &usb_ops, eth.full_speed) < 0) return -1;
    u8 mac[6];
    if (rtl8152_read_mac(&eth.tp, mac) < 0) return -1;
    if (rtl8152_init(&eth.tp) < 0) return -1;
    eth.caps.supported = CAPS_RTL8152;
    eth.caps.advertise = CAPS_RTL8152;
    eth.caps.speed = 100;
    eth.caps.duplex = 1;
    eth.caps.autoneg = 1;
    eth.mode = eth.caps;
    eth.chip_ready = 1;
    return 0;
}

static int chip_apply_filter(void)
{
    int allmulti = (eth.filter.flags >> 4) & 1;
    int n = eth.filter.count > 4 ? 4 : (int)eth.filter.count;
    return rtl8152_set_rx_mode(&eth.tp, 0, allmulti, (const u8 (*)[6])eth.filter.addr, n);
}

static int dev_start(void)
{
    int r = 0;
    lock(&eth.chip);
    if (eth.dev_state == DEV_NONE) r = -10;
    else if (eth.dev_state == DEV_ATTACHED) {
        r = rtl8152_up(&eth.tp);
        if (r >= 0) r = chip_apply_filter();
        dbg("chip: up = %d (err %d)\n", r, eth.tp.err);
        if (r >= 0) eth.dev_state = DEV_RUNNING;
    }
    unlock(&eth.chip);
    return r;
}

static void dev_stop(void)
{
    lock(&eth.chip);
    if (eth.dev_state == DEV_RUNNING) {
        rtl8152_down(&eth.tp);
        eth.dev_state = DEV_ATTACHED;
    }
    unlock(&eth.chip);
}

/* 0 = link up, < 0 otherwise */
static int link_poll(void)
{
    int r = -0x18;
    lock(&eth.chip);
    if (eth.dev_state == DEV_RUNNING) {
        u8 s = rtl8152_link(&eth.tp);
        if (eth.tp.err) { eth.tp.err = 0; r = -0x15; }
        else if (s & RTL_LINK_UP) {
            eth.mode.speed = (s & RTL_LINK_100M) ? 100 : 10;
            eth.mode.duplex = (s & RTL_LINK_FULL_DUP) ? 1 : 0;
            r = 0;
        } else r = -1;
    }
    unlock(&eth.chip);
    return r;
}

static int notify_ip(u32 event)
{
    ioctlv v[2];
    u32 kind = 2, ev = event;
    if (eth.want != WANT_UP || eth.ip_fd < 0) return -10;
    v[0].data = &kind; v[0].len = 4;
    v[1].data = &ev; v[1].len = 4;
    return os_ioctlv(eth.ip_fd, 0x10002, 2, 0, v);
}

/* ---- receive thread ---- */
static int rx_running;

static int accept_frame(const u8 *f)
{
    if (!(f[0] & 1)) return 1; /* unicast: the chip already matched our MAC */
    if (f[0] == 0xff && f[1] == 0xff && f[2] == 0xff && f[3] == 0xff && f[4] == 0xff && f[5] == 0xff)
        return 1;
    if ((eth.filter.flags >> 4) & 1) return 1;
    for (u32 i = 0; i < eth.filter.count && i < 4; i++)
        if (!memcmp(f, eth.filter.addr[i], 6)) return 1;
    return 0;
}

static void deliver(void *arg, const u8 *f, int len)
{
    (void)arg;
    if (len <= 13) { eth.stats[ST_RX_ERR]++; return; }
    if (!accept_frame(f)) { eth.stats[ST_RX_DROP]++; return; }
    void *pkt = os_pkt_alloc(0, len + 2);
    if (!pkt) { eth.stats[ST_RX_DROP]++; return; }
    u8 *p = os_pkt_put(pkt, len + 2);
    if (!p) { eth.stats[ST_RX_DROP]++; os_pkt_free(pkt); return; }
    memcpy(p, f, 14);
    p[14] = p[15] = 0;            /* keep the IP header 4-byte aligned */
    memcpy(p + 16, f + 14, len - 14);

    ioctlv v[2];
    u32 kind = 2;
    v[0].data = &kind; v[0].len = 4;
    v[1].data = pkt; v[1].len = PKT_DESC_SIZE;
    if (os_ioctlv(eth.ip_fd, 0x10001, 2, 0, v) < 0) {
        eth.stats[ST_RX_ERR]++;
        os_pkt_free(pkt);
        return;
    }
    eth.stats[(f[0] & 1) ? ST_RX_MCAST : ST_RX_UCAST]++;
}

static void rx_thread(void *arg)
{
    (void)arg;
    for (;;) {
        int n = usb_bulk(&io.bulk_in, EP_BULK_IN, io.rxbuf, eth.rxbuf_size);
        if (n < 0) {
            if (eth.stats[ST_RX_ERR] < 3) dbg("rx: bulk in = %d\n", n);
            eth.stats[ST_RX_ERR]++;
            usleep(10000);
            continue;
        }
        if (n > 0 && rtl8152_rx_parse(io.rxbuf, n, deliver, 0) < 0)
            eth.stats[ST_RX_ERR]++;
    }
}

static int rx_start(void)
{
    if (rx_running) return 0;
    eth.rx_tid = os_thread_create(rx_thread, 0, rx_stack + sizeof(rx_stack),
                                  sizeof(rx_stack), 0x3d, 1);
    if (eth.rx_tid < 0) return eth.rx_tid;
    int r = os_thread_continue(eth.rx_tid);
    if (r >= 0) rx_running = 1;
    return r;
}

static void rx_stop(void)
{
    if (!rx_running) return;
    os_thread_cancel(eth.rx_tid, 0);
    rx_running = 0;
}

/* ---- control thread ---- */
static void reply_pending(s32 r)
{
    lock(&eth.pend);
    if (eth.pending) os_resource_reply(eth.pending, r);
    eth.pending = 0;
    unlock(&eth.pend);
}

static void restart_timer(void)
{
    os_timer_stop(eth.timer);
    os_timer_restart(eth.timer, 1000000, 0);
}

static void on_tick(void)
{
    int r = link_poll();
    if (r != 0 && eth.link) {
        rx_stop();
        dbg("link: down\n");
        notify_ip(LINK_EVENT_DOWN);
        eth.link = 0;
    } else if (r == 0 && !eth.link) {
        s32 rs = rx_start();
        dbg("link: up %d Mb/s %s duplex, rx thread %d, notify\n", eth.mode.speed,
            eth.mode.duplex ? "full" : "half", rs);
        if (rs >= 0) {
            notify_ip(LINK_EVENT_UP);
            eth.link = 1;
        }
    }
    if (eth.want == WANT_UP) restart_timer();
}

static void on_up(void)
{
    s32 r = 0;
    dbg("ctl: UP request, dev_state %d, want %d\n", eth.dev_state, eth.want);
    if (eth.want != WANT_UP) {
        s32 sr = dev_start();
        dbg("ctl: dev_start = %d\n", sr);
        for (int i = 0; i < 20; i++) {          /* original waits up to ~20 s */
            r = link_poll();
            if (r == 0) break;
            usleep(1000000);
        }
        dbg("ctl: link poll = %d, dev_state %d, phystatus %x\n", r, eth.dev_state,
            eth.dev_state == DEV_RUNNING ? rtl8152_link(&eth.tp) : 0);
        eth.link = 0;
        eth.want = WANT_UP;
        os_mq_send(eth.ctl_q, EV_TICK, 0);
    }
    reply_pending(r);
}

static void on_down(void)
{
    s32 r = 0;
    dbg("ctl: DOWN request\n");
    if (eth.want != WANT_DOWN) {
        rx_stop();
        dev_stop();
        notify_ip(LINK_EVENT_DOWN);
        eth.want = WANT_DOWN;
        eth.link = 0;
    }
    reply_pending(r);
}

static void device_attach(const dev_entry *d)
{
    usbmsg *m = &io.misc;
    u8 *b = (u8 *)m;

    dev_id = d->devid & 0x00ffffff;             /* the original masks it too */
    msg_clear(m);
    *(u32 *)b = dev_id;
    s32 ar = os_ioctl(usb_fd, USBV5_ATTACH, m, 0x20, 0, 0);
    dbg("usb: attach id %x = %d\n", dev_id, ar);
    if (ar < 0) return;

    msg_clear(m);
    *(u32 *)b = dev_id;
    *(u32 *)(b + 8) = 1;                        /* resume */
    ar = os_ioctl(usb_fd, USBV5_SUSPEND_RESUME, m, 0x20, 0, 0);
    dbg("usb: resume = %d\n", ar);

    msg_clear(m);
    *(u32 *)b = dev_id;
    ar = os_ioctl(usb_fd, USBV5_GETDEVPARAMS, m, 0x20, io.params, sizeof(io.params));
    dbg("usb: getdevparams = %d\n  params:", ar);
    for (int i = 0; i < 0x60; i += 4) {
        if (i && !(i % 32)) dbg("\n         ");
        dbg(" %08x", *(u32 *)(io.params + i));
    }
    dbg("\n");
    /* same test the original uses to pick its RX buffer size */
    int high = *(u32 *)(io.params + 4) != 0;
    eth.full_speed = !high;
    eth.rxbuf_size = high ? 0x4000 : 0x1000;

    lock(&eth.chip);
    int cr = chip_attach();
    dbg("chip: attach = %d, version %x, err %d, mac %02x:%02x:%02x:%02x:%02x:%02x\n",
        cr, eth.tp.version, eth.tp.err, eth.tp.mac[0], eth.tp.mac[1], eth.tp.mac[2],
        eth.tp.mac[3], eth.tp.mac[4], eth.tp.mac[5]);
    if (cr == 0) eth.dev_state = DEV_ATTACHED;
    unlock(&eth.chip);

    if (eth.dev_state == DEV_ATTACHED && eth.want == WANT_UP) {
        dev_start();
        os_mq_send(eth.ctl_q, EV_TICK, 0);
    }
}

static void device_detach(void)
{
    rx_stop();
    lock(&eth.chip);
    eth.dev_state = DEV_NONE;
    eth.chip_ready = 0;
    unlock(&eth.chip);
    if (eth.link) {
        notify_ip(LINK_EVENT_DOWN);
        eth.link = 0;
    }
}

static void on_device_change(void)
{
    s32 count = (s32)io.change_req[1];   /* request result = number of entries */
    int found = -1;
    dbg("usb: device change, %d entries\n", count);
    for (s32 i = 0; i < count && i < 8; i++)
        dbg("  [%d] id %08x vid %04x pid %04x tok %x\n", i, io.devs[i].devid,
            io.devs[i].vid, io.devs[i].pid, io.devs[i].token);
    for (s32 i = 0; i < count && i < 32; i++) {
        if (io.devs[i].vid == RTL_VID && io.devs[i].pid == RTL_PID) { found = i; break; }
    }
    if (eth.dev_state == DEV_NONE) {
        if (found >= 0) device_attach(&io.devs[found]);
    } else {
        int still = 0;
        for (s32 i = 0; i < count && i < 32; i++)
            if ((io.devs[i].devid & 0x00ffffff) == dev_id) still = 1;
        if (!still) { dbg("usb: adapter removed\n"); device_detach(); }
    }
    os_ioctl(usb_fd, USBV5_ATTACHFINISH, 0, 0, 0, 0);
}

static int arm_device_change(void)
{
    memset(io.change_req, 0, sizeof(io.change_req));
    return os_ioctl_async(usb_fd, USBV5_GETDEVICECHANGE, 0, 0, io.devs, sizeof(io.devs),
                          eth.ctl_q, io.change_req);
}

static void control_thread(void *arg)
{
    (void)arg;
    u32 msg;
    usb_fd = os_open("/dev/usb/ven", 8);
    dbg("ctl: open /dev/usb/ven = %d\n", usb_fd);
    if (usb_fd < 0) return;
    eth.timer = os_timer_create(0, 0, eth.ctl_q, EV_TICK);
    int rearm = 1;
    for (;;) {
        if (rearm) {
            s32 ar = arm_device_change();
            if (ar < 0) { dbg("ctl: GETDEVICECHANGE async = %d\n", ar); usleep(1000000); continue; }
            rearm = 0;
        }
        if (os_mq_recv(eth.ctl_q, &msg, 0) < 0) break;
        if (msg != EV_TICK || eth.want == WANT_UP) dbg("ctl: msg %x\n", msg);
        switch (msg) {
        case EV_UP:   on_up(); break;
        case EV_DOWN: on_down(); break;
        case EV_TICK: on_tick(); break;
        case EV_EXIT: goto out;
        default:
            if (msg == (u32)io.change_req) { on_device_change(); rearm = 1; }
            break;
        }
    }
out:
    rx_stop();
    dev_stop();
}

/* ---- /dev/net/usbeth/top ---- */
static const char dev_name[] = "/dev/net/usbeth/top";
static const char log_name[] = "/dev/net/usbeth/log";
#define LOG_FD 0x10c0

static int str_eq(const char *a, const char *b)
{
    while (*a && *a == *b) { a++; b++; }
    return *a == *b;
}

static s32 handle_send(ioctlv *v)
{
    void *pkt = v[0].data;
    if (!eth.link) { eth.stats[ST_TX_ERR]++; return -10; }
    u16 len = PKT_LEN(pkt);
    if ((u16)(len - 14) > 1500) { eth.stats[ST_TX_ERR]++; return -0x17; }
    const u8 *data = PKT_DATA(pkt);
    int n = rtl8152_tx_frame(io.txbuf, data, len);
    s32 br = usb_bulk(&io.bulk_out, EP_BULK_OUT, io.txbuf, n);
    if (br < 0) {
        if (eth.stats[ST_TX_ERR] < 3) dbg("tx: bulk out = %d\n", br);
        eth.stats[ST_TX_ERR]++;
        return -0x15;
    }
    eth.stats[(data[0] & 1) ? ST_TX_MCAST : ST_TX_UCAST]++;
    os_pkt_free(pkt);
    return 0;
}

#define VEC_OK(nin, nio, sz) (q->ioctlv.num_in == (nin) && q->ioctlv.num_io == (nio) && \
                              v && v[0].data && v[0].len == (sz))

static s32 handle_ioctlv(ipcmessage *q, int *deferred)
{
    ioctlv *v = q->ioctlv.vec;
    s32 r;
    switch (q->ioctlv.cmd) {
    case 0x20001: /* send */
        if (!VEC_OK(1, 0, PKT_DESC_SIZE)) return -4;
        return handle_send(v);

    case 0x20002: /* up */
    case 0x20003: /* down */
        for (int i = 0; i < 100 && eth.dev_state == DEV_NONE; i++) usleep(10000);
        lock(&eth.pend);
        if (eth.pending) { unlock(&eth.pend); return -6; }
        eth.pending = q;
        unlock(&eth.pend);
        r = os_mq_send(eth.ctl_q, q->ioctlv.cmd == 0x20002 ? EV_UP : EV_DOWN, 0);
        if (r < 0) {
            lock(&eth.pend); eth.pending = 0; unlock(&eth.pend);
            return r;
        }
        *deferred = 1;
        return 0;

    case 0x20004: /* multicast filter */
        if (!VEC_OK(1, 0, sizeof(mcfilter))) return -4;
        if (((mcfilter *)v[0].data)->count > 4) { eth.stats[ST_TX_ERR]++; return -0x17; }
        memcpy(&eth.filter, v[0].data, sizeof(mcfilter));
        if (eth.dev_state == DEV_NONE) return -10;
        lock(&eth.chip);
        r = eth.dev_state == DEV_RUNNING ? chip_apply_filter() : 0;
        unlock(&eth.chip);
        return r < 0 ? -0x15 : 0;

    case 0x20005: /* set MAC */
        if (!VEC_OK(1, 0, 6)) return -4;
        if (eth.dev_state == DEV_NONE) return -10;
        lock(&eth.chip);
        r = rtl8152_set_mac(&eth.tp, v[0].data);
        unlock(&eth.chip);
        return r < 0 ? -0x15 : 0;

    case 0x20006: /* get MAC */
        if (!VEC_OK(0, 1, 6)) return -4;
        if (eth.dev_state == DEV_NONE) return -10;
        lock(&eth.chip);
        r = rtl8152_read_mac(&eth.tp, v[0].data);
        unlock(&eth.chip);
        return r < 0 ? -0x15 : 0;

    case 0x20008: /* statistics */
        if (!VEC_OK(0, 1, sizeof(eth.stats))) return -4;
        memcpy(v[0].data, eth.stats, sizeof(eth.stats));
        return 0;

    case 0x20009: { /* set link mode */
        if (!VEC_OK(1, 0, sizeof(linkmode))) return -4;
        if (eth.dev_state == DEV_NONE) return -10;
        linkmode *m = v[0].data;
        if (m->supported != eth.caps.supported || (m->advertise & ~m->supported)) return -0x10;
        if (!m->autoneg && m->speed != 10 && m->speed != 100) return -0x10;
        lock(&eth.chip);
        eth.mode = *m;   /* applied on the next bring-up; autoneg stays on in the chip */
        unlock(&eth.chip);
        return 0;
    }

    case 0x2000a: /* get link mode */
        if (!VEC_OK(0, 1, sizeof(linkmode))) return -4;
        lock(&eth.chip);
        memcpy(v[0].data, &eth.mode, sizeof(linkmode));
        unlock(&eth.chip);
        return 0;
    }
    return -4;
}

int main(void)
{
    u32 qbuf[64];
    s32 q;
    ipcmessage *req;

    dbg_q = os_mq_create(dbg_qbuf, 1);
    os_mq_send(dbg_q, 0, 0);
    memset(&eth, 0, sizeof(eth));
    eth.ip_fd = -1;
    eth.want = WANT_DOWN;
    eth.rxbuf_size = 0x1000;
    mutex_init(&eth.chip);
    mutex_init(&eth.pend);

    eth.ctl_q = os_mq_create(eth.ctl_buf, 64);
    s32 tid = os_thread_create(control_thread, 0, ctl_stack + sizeof(ctl_stack),
                               sizeof(ctl_stack), 0x3f, 1);
    if (tid >= 0) os_thread_continue(tid);

    q = os_mq_create(qbuf, 64);
    if (q < 0 || os_register_device(dev_name, q) < 0) return -1;
    os_register_device(log_name, q);
    dbg("eth-rtl8152 module started\n");

    for (;;) {
        if (os_mq_recv(q, (u32 *)&req, 0) < 0) break;
        s32 r = -4;
        int deferred = 0;
        if (req->fd != LOG_FD && !(req->cmd == IOS_OPEN && str_eq(req->open.path, log_name)))
            dbg("top: req cmd %d fd %x ioctl %x\n", req->cmd, req->fd,
                req->cmd == IOS_IOCTLV ? req->ioctlv.cmd : 0);
        switch (req->cmd) {
        case IOS_OPEN:
            if (str_eq(req->open.path, log_name)) { r = LOG_FD; break; }
            if (!str_eq(req->open.path, dev_name)) { r = -6; break; }
            if (eth.opened) { r = -5; break; }
            eth.ip_fd = os_open("/dev/net/ip/bottom", 0);
            if (eth.ip_fd < 0) { r = eth.ip_fd; break; }
            os_thread_set_priority(0, 0x3e);
            eth.opened = 1;
            dbg("top: opened by network stack\n");
            r = (s32)(u32)&eth;            /* handle: first byte is the open flag */
            break;
        case IOS_CLOSE:
            if (req->fd == LOG_FD) { r = 0; break; }
            if (!eth.opened) { r = -10; break; }
            os_close(eth.ip_fd);
            eth.ip_fd = -1;
            eth.opened = 0;
            r = 0;
            break;
        case IOS_IOCTL:
            if (req->fd != LOG_FD || req->ioctl.cmd != 1) { r = -4; break; }
            {
                u32 n = dbg_len < req->ioctl.outlen ? dbg_len : req->ioctl.outlen;
                memcpy(req->ioctl.out, dbg_buf, n);
                r = (s32)n;
            }
            break;
        case IOS_IOCTLV:
            if (req->fd == LOG_FD) { r = -4; break; }
            r = handle_ioctlv(req, &deferred);
            break;
        }
        if (!deferred) {
            if (req->fd != LOG_FD && r < 0) dbg("top: reply %d\n", r);
            os_resource_reply(req, r);
        }
    }
    return 0;
}
