/*
 * rtl8152test: reload into IOS248 (IOS58 + RTL8152 ETH module), bring up the
 * network stack with the console's saved connection settings, and try DNS + HTTP.
 * Everything shown on screen is also written to SD:/rtl8152-test.log.
 */
#include <errno.h>
#include <fat.h>
#include <gccore.h>
#include <network.h>
#include <ogc/lwp_watchdog.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <malloc.h>
#include <ogc/usb.h>
#include <wiiuse/wpad.h>

#define TEST_IOS 248

static FILE *logf;

static void say(const char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    vprintf(fmt, ap);
    va_end(ap);
    if (logf) {
        va_start(ap, fmt);
        vfprintf(logf, fmt, ap);
        va_end(ap);
        fflush(logf);
    }
}

static void video_init(void)
{
    VIDEO_Init();
    GXRModeObj *mode = VIDEO_GetPreferredMode(NULL);
    void *fb = MEM_K0_TO_K1(SYS_AllocateFramebuffer(mode));
    console_init(fb, 20, 20, mode->fbWidth, mode->xfbHeight, mode->fbWidth * VI_DISPLAY_PIX_SZ);
    VIDEO_Configure(mode);
    VIDEO_SetNextFramebuffer(fb);
    VIDEO_SetBlack(false);
    VIDEO_Flush();
    VIDEO_WaitVSync();
    if (mode->viTVMode & VI_NON_INTERLACE) VIDEO_WaitVSync();
}

__attribute__((unused)) static void list_usb(void)
{
    static usb_device_entry devs[8] ATTRIBUTE_ALIGN(32);
    u8 count = 0;
    USB_Initialize();
    s32 r = USB_GetDeviceList(devs, 8, 0, &count);
    say("USB devices visible to IOS%d (USB_GetDeviceList = %d):\n", IOS_GetVersion(), r);
    for (int i = 0; i < count; i++)
        say("  id %08x  %04x:%04x%s\n", devs[i].device_id, devs[i].vid, devs[i].pid,
            devs[i].vid == 0x0bda && devs[i].pid == 0x8152 ? "  <- RTL8152" : "");
    if (!count) say("  (none)\n");
}

static void dump_module_log(void)
{
    s32 fd = IOS_Open("/dev/net/usbeth/log", 0);
    if (fd < 0) { say("\nModule log: open failed (%d)\n", fd); return; }
    char *buf = memalign(32, 4096);
    s32 n = IOS_Ioctl(fd, 1, NULL, 0, buf, 4095);
    IOS_Close(fd);
    say("\n---- ETH module log (%d bytes) ----\n", n);
    if (n > 0) { buf[n] = 0; say("%s", buf); }
    say("---- end of module log ----\n");
    free(buf);
}

/* ---- NCD (network config) access: /dev/net/ncd/manage ioctlv 5 read, 6 write ---- */
#define NCD_CONFIG_SIZE 0x1b5c
#define CONN_SIZE 0x91c
#define CONN_FLAG_WIRED    0x01
#define CONN_FLAG_TESTED   0x20
#define CONN_FLAG_SELECTED 0x80

static int wait_choice(void)  /* 1 = A, 0 = B */
{
    for (;;) {
        WPAD_ScanPads();
        u32 down = WPAD_ButtonsDown(0);
        if (down & WPAD_BUTTON_A) return 1;
        if (down & (WPAD_BUTTON_B | WPAD_BUTTON_HOME)) return 0;
        VIDEO_WaitVSync();
    }
}

static void check_network_config(void)
{
    s32 fd = IOS_Open("/dev/net/ncd/manage", 0);
    if (fd < 0) { say("NCD open failed: %d\n", fd); return; }
    u8 *cfg = memalign(32, NCD_CONFIG_SIZE);
    u32 *res = memalign(32, 32);
    ioctlv *v = memalign(32, 2 * sizeof(ioctlv));

    v[0].data = cfg; v[0].len = NCD_CONFIG_SIZE;
    v[1].data = res; v[1].len = 4;
    s32 r = IOS_Ioctlv(fd, 5, 0, 2, v);
    say("Network config read: %d (result %d)\n", r, (int)*res);
    if (r < 0) goto out;

    int wired = -1;
    for (int i = 0; i < 3; i++) {
        u8 f = cfg[8 + i * CONN_SIZE];
        say("  connection %d: flags %02x%s%s%s\n", i + 1, f,
            (f & CONN_FLAG_WIRED) ? " wired" : "",
            (f & CONN_FLAG_SELECTED) ? " selected" : "",
            (f & CONN_FLAG_TESTED) ? " tested" : "");
        if ((f & CONN_FLAG_WIRED) && wired < 0) wired = i;
    }
    if (wired < 0) { say("No wired connection saved. Create one in Wii Settings first.\n"); goto out; }
    u8 *wf = &cfg[8 + wired * CONN_SIZE];
    if ((*wf & (CONN_FLAG_SELECTED | CONN_FLAG_TESTED)) == (CONN_FLAG_SELECTED | CONN_FLAG_TESTED)) {
        say("Wired connection %d is already selected and marked tested.\n", wired + 1);
        goto out;
    }

    if (logf) {
        FILE *b = fopen("sd:/ncd-config-backup.bin", "wb");
        if (b) { fwrite(cfg, 1, NCD_CONFIG_SIZE, b); fclose(b); say("Backed up config to sd:/ncd-config-backup.bin\n"); }
    }
    say("\nMark wired connection %d as selected + tested? (A = yes, B = skip)\n", wired + 1);
    if (!wait_choice()) { say("Skipped.\n"); goto out; }

    for (int i = 0; i < 3; i++) cfg[8 + i * CONN_SIZE] &= ~CONN_FLAG_SELECTED;
    *wf |= CONN_FLAG_SELECTED | CONN_FLAG_TESTED;
    v[0].data = cfg; v[0].len = NCD_CONFIG_SIZE;
    v[1].data = res; v[1].len = 4;
    r = IOS_Ioctlv(fd, 6, 1, 1, v);
    say("Network config write: %d (result %d), connection %d flags now %02x\n",
        r, (int)*res, wired + 1, *wf);
out:
    free(v); free(res); free(cfg);
    IOS_Close(fd);
}

static void wait_and_exit(int code)
{
    say("\nPress A or HOME to return to the Homebrew Channel.\n");
    if (logf) fclose(logf);
    for (;;) {
        WPAD_ScanPads();
        u32 down = WPAD_ButtonsDown(0);
        if (down & (WPAD_BUTTON_A | WPAD_BUTTON_HOME)) exit(code);
        VIDEO_WaitVSync();
    }
}

static int http_test(void)
{
    const char *host = "example.com";
    say("DNS lookup %s ... ", host);
    struct hostent *he = net_gethostbyname(host);
    if (!he || !he->h_addr_list || !he->h_addr_list[0]) {
        say("failed\n");
        return -1;
    }
    struct in_addr addr;
    memcpy(&addr, he->h_addr_list[0], sizeof(addr));
    say("%s\n", inet_ntoa(addr));

    s32 s = net_socket(AF_INET, SOCK_STREAM, IPPROTO_IP);
    if (s < 0) { say("socket: %d\n", s); return -1; }
    struct sockaddr_in sa;
    memset(&sa, 0, sizeof(sa));
    sa.sin_family = AF_INET;
    sa.sin_port = htons(80);
    sa.sin_addr = addr;
    say("TCP connect port 80 ... ");
    s32 r = net_connect(s, (struct sockaddr *)&sa, sizeof(sa));
    if (r < 0) { say("failed (%d)\n", r); net_close(s); return -1; }
    say("ok\n");

    const char req[] = "GET / HTTP/1.0\r\nHost: example.com\r\n\r\n";
    net_send(s, req, sizeof(req) - 1, 0);
    char buf[256];
    int total = 0, n;
    buf[0] = 0;
    while ((n = net_recv(s, buf + total, sizeof(buf) - 1 - total, 0)) > 0) {
        total += n;
        if (total >= (int)sizeof(buf) - 1) break;
    }
    buf[total] = 0;
    net_close(s);
    char *eol = strstr(buf, "\r\n");
    if (eol) *eol = 0;
    say("HTTP response: %s (%d bytes read)\n", total ? buf : "(none)", total);
    return total > 0 ? 0 : -1;
}

int main(void)
{
    /* reload first: everything else is initialised on the new IOS */
    s32 reload = IOS_ReloadIOS(TEST_IOS);

    video_init();
    WPAD_Init();
    if (fatInitDefault()) logf = fopen("sd:/rtl8152-test.log", "w");

    say("RTL8152 IOS%d test\n\n", TEST_IOS);
    say("IOS_ReloadIOS(%d) = %d, now running IOS%d v%d\n",
        TEST_IOS, reload, IOS_GetVersion(), IOS_GetRevision());
    if (reload < 0 || IOS_GetVersion() != TEST_IOS) {
        say("Could not load IOS%d. Is the WAD installed?\n", TEST_IOS);
        wait_and_exit(1);
    }
    say("SD log: %s\n\n", logf ? "sd:/rtl8152-test.log" : "unavailable");

    check_network_config();
    say("\nWaiting 3 s for the adapter to attach ...\n");
    sleep(3);
    dump_module_log();
    say("\nStarting network (uses the saved connection in Wii Settings) ...\n");
    s32 r = -1;
    for (int attempt = 1; attempt <= 3; attempt++) {
        u64 t0 = gettime();
        r = net_init();
        say("  net_init attempt %d: %d after %u ms\n", attempt, r,
            (unsigned)ticks_to_millisecs(gettime() - t0));
        if (r >= 0) break;
        sleep(2);
    }
    if (r < 0) {
        say("\nNetwork did not come up (error %d).\n", r);
        dump_module_log();
        wait_and_exit(2);
    }

    u32 ip = net_gethostip();
    say("\nGot IP address %u.%u.%u.%u\n", ip >> 24, (ip >> 16) & 0xff, (ip >> 8) & 0xff, ip & 0xff);

    int ok = http_test() == 0;
    dump_module_log();
    say("\nResult: %s\n", ok ? "SUCCESS - wired networking works through the RTL8152"
                              : "got an IP but DNS/HTTP failed");
    wait_and_exit(ok ? 0 : 3);
    return 0;
}
