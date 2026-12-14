#include "rtl8152.h"
#if __STDC_HOSTED__
#include <string.h>
#else
void *memcpy(void *d, const void *s, size_t n);
void *memset(void *d, int c, size_t n);
#endif

/* Vendor request used for all register access. */
#define REQ_REGS   0x05
#define REQT_READ  0xc0
#define REQT_WRITE 0x40

#define MCU_TYPE_PLA 0x0100
#define MCU_TYPE_USB 0x0000

#define BYTE_EN_DWORD     0xff
#define BYTE_EN_WORD      0x33
#define BYTE_EN_BYTE      0x11
#define BYTE_EN_SIX_BYTES 0x3f

/* PLA registers */
#define PLA_IDR           0xc000
#define PLA_RCR           0xc010
#define PLA_RMS           0xc016
#define PLA_RXFIFO_CTRL0  0xc0a0
#define PLA_RXFIFO_CTRL1  0xc0a4
#define PLA_RXFIFO_CTRL2  0xc0a8
#define PLA_FMC           0xc0b4
#define PLA_TEREDO_CFG    0xc0bc
#define PLA_MAR           0xcd00
#define PLA_TEREDO_TIMER  0xd2cc
#define PLA_REALWOW_TIMER 0xd2e8
#define PLA_GPHY_INTR_IMR 0xe022
#define PLA_MAC_PWR_CTRL  0xe0c0
#define PLA_TCR0          0xe610
#define PLA_TCR1          0xe612
#define PLA_TXFIFO_CTRL   0xe618
#define PLA_RSTTALLY      0xe800
#define PLA_CR            0xe813
#define PLA_CRWECR        0xe81c
#define PLA_PHY_PWR       0xe84c
#define PLA_OOB_CTRL      0xe84f
#define PLA_MISC_1        0xe85a
#define PLA_OCP_GPHY_BASE 0xe86c
#define PLA_SFF_STS_7     0xe8de
#define PLA_PHYSTATUS     0xe908

/* USB registers */
#define USB_USB_CTRL       0xd406
#define USB_TX_AGG         0xd40a
#define USB_RX_BUF_TH      0xd40c
#define USB_PM_CTRL_STATUS 0xd432
#define USB_TX_DMA         0xd434
#define USB_UPS_CTRL       0xd800

/* PHY (OCP) registers */
#define OCP_BASE_MII      0xa400
#define OCP_ALDPS_CONFIG  0x2010

/* bits */
#define RCR_AAP 0x00000001
#define RCR_APM 0x00000002
#define RCR_AM  0x00000004
#define RCR_AB  0x00000008
#define RCR_ACPT_ALL (RCR_AAP | RCR_APM | RCR_AM | RCR_AB)

#define CR_RST 0x10
#define CR_RE  0x08
#define CR_TE  0x04
#define CRWECR_NORAML 0x00
#define CRWECR_CONFIG 0xc0

#define NOW_IS_OOB      0x80
#define LINK_LIST_READY 0x02
#define RE_INIT_LL      0x8000
#define MCU_BORW_EN     0x4000
#define RXDY_GATED_EN   0x0008
#define FMC_FCR_MCU_EN  0x0001
#define TCR0_AUTO_FIFO  0x0080
#define VERSION_MASK    0x7cf0

#define TEREDO_SEL           0x8000
#define TEREDO_RS_EVENT_MASK 0x00fe
#define OOB_TEREDO_EN        0x0001

#define TX_10M_IDLE_EN  0x0080
#define PFM_PWM_SWITCH  0x0040
#define D3_CLK_GATED_EN    0x00004000
#define MCU_CLK_RATIO      0x07010f07
#define MCU_CLK_RATIO_MASK 0x0f0f0f0f
#define GPHY_STS_MSK      0x0001
#define SPEED_DOWN_MSK    0x0002
#define SPDWN_RXDV_MSK    0x0004
#define SPDWN_LINKCHG_MSK 0x0008
#define TALLY_RESET       0x0001

#define POWER_CUT        0x0100
#define RESUME_INDICATE  0x0001
#define RX_AGG_DISABLE   0x0010
#define RX_ZERO_EN       0x0080
#define TX_AGG_MAX_THRESHOLD 0x03
#define RX_THR_HIGH      0x7a120180
#define TEST_MODE_DISABLE 0x00000001
#define TX_SIZE_ADJUST1   0x00000100

#define RXFIFO_THR1_NORMAL 0x00080002
#define RXFIFO_THR2_FULL   0x00000060
#define RXFIFO_THR3_FULL   0x00000078
#define RXFIFO_THR2_HIGH   0x00000038
#define RXFIFO_THR3_HIGH   0x00000048
#define TXFIFO_THR_NORMAL  0x00400008

#define ENPDNPS    0x0200
#define LINKENA    0x0100
#define DIS_SDSAVE 0x0010

#define MII_BMCR      0x00
#define BMCR_ANRESTART 0x0200
#define BMCR_PDOWN     0x0800
#define BMCR_ANENABLE  0x1000

#define RTL8152_RMS (1514 + 4 + 4) /* VLAN frame + FCS */

#define TX_FS 0x80000000u
#define TX_LS 0x40000000u
#define RX_LEN_MASK 0x7fff
#define CRC_SIZE 4

/* ---- little-endian helpers (the Wii is big-endian) ---- */
static uint32_t get_le32(const uint8_t *p)
{
    return p[0] | (p[1] << 8) | (p[2] << 16) | ((uint32_t)p[3] << 24);
}
static void put_le32(uint8_t *p, uint32_t v)
{
    p[0] = v; p[1] = v >> 8; p[2] = v >> 16; p[3] = v >> 24;
}

static void say(rtl8152 *tp, const char *m)
{
    if (tp->usb->log) tp->usb->log(tp->usb->ctx, m);
}

/* ---- raw register access ---- */
static int get_regs(rtl8152 *tp, uint16_t addr, uint16_t type, void *buf, uint16_t len)
{
    int r = tp->usb->ctrl_in(tp->usb->ctx, REQT_READ, REQ_REGS, addr, type, buf, len);
    if (r < 0 && !tp->err) tp->err = r;
    return r;
}
static int set_regs(rtl8152 *tp, uint16_t addr, uint16_t type_byen, const void *buf, uint16_t len)
{
    int r = tp->usb->ctrl_out(tp->usb->ctx, REQT_WRITE, REQ_REGS, addr, type_byen, buf, len);
    if (r < 0 && !tp->err) tp->err = r;
    return r;
}

static uint32_t ocp_read_dword(rtl8152 *tp, uint16_t type, uint16_t index)
{
    uint8_t b[4] = {0};
    get_regs(tp, index, type, b, 4);
    return get_le32(b);
}
static uint16_t ocp_read_word(rtl8152 *tp, uint16_t type, uint16_t index)
{
    uint32_t d = ocp_read_dword(tp, type, index & ~3);
    return (d >> ((index & 2) * 8)) & 0xffff;
}
static uint8_t ocp_read_byte(rtl8152 *tp, uint16_t type, uint16_t index)
{
    uint32_t d = ocp_read_dword(tp, type, index & ~3);
    return (d >> ((index & 3) * 8)) & 0xff;
}
static void ocp_write_dword(rtl8152 *tp, uint16_t type, uint16_t index, uint32_t data)
{
    uint8_t b[4];
    put_le32(b, data);
    set_regs(tp, index, type | BYTE_EN_DWORD, b, 4);
}
static void ocp_write_word(rtl8152 *tp, uint16_t type, uint16_t index, uint16_t data)
{
    int shift = index & 2;
    uint8_t b[4];
    put_le32(b, (uint32_t)data << (shift * 8));
    set_regs(tp, index & ~3, type | (BYTE_EN_WORD << shift), b, 4);
}
static void ocp_write_byte(rtl8152 *tp, uint16_t type, uint16_t index, uint8_t data)
{
    int shift = index & 3;
    uint8_t b[4];
    put_le32(b, (uint32_t)data << (shift * 8));
    set_regs(tp, index & ~3, type | (BYTE_EN_BYTE << shift), b, 4);
}

/* PHY registers through the OCP window */
static void ocp_reg_write(rtl8152 *tp, uint16_t addr, uint16_t data)
{
    uint16_t base = addr & 0xf000;
    if (base != tp->ocp_base) {
        ocp_write_word(tp, MCU_TYPE_PLA, PLA_OCP_GPHY_BASE, base);
        tp->ocp_base = base;
    }
    ocp_write_word(tp, MCU_TYPE_PLA, (addr & 0x0fff) | 0xb000, data);
}
static uint16_t ocp_reg_read(rtl8152 *tp, uint16_t addr)
{
    uint16_t base = addr & 0xf000;
    if (base != tp->ocp_base) {
        ocp_write_word(tp, MCU_TYPE_PLA, PLA_OCP_GPHY_BASE, base);
        tp->ocp_base = base;
    }
    return ocp_read_word(tp, MCU_TYPE_PLA, (addr & 0x0fff) | 0xb000);
}
static uint16_t mdio_read(rtl8152 *tp, int reg)
{
    return ocp_reg_read(tp, OCP_BASE_MII + reg * 2);
}
static void mdio_write(rtl8152 *tp, int reg, uint16_t v)
{
    ocp_reg_write(tp, OCP_BASE_MII + reg * 2, v);
}

/* ---- public API ---- */
int rtl8152_probe(rtl8152 *tp, const rtl_usb_ops *usb, int full_speed)
{
    memset(tp, 0, sizeof(*tp));
    tp->usb = usb;
    tp->full_speed = full_speed;
    tp->ocp_base = 0xffff; /* force first window write */
    tp->version = ocp_read_word(tp, MCU_TYPE_PLA, PLA_TCR1) & VERSION_MASK;
    if (tp->err) return tp->err;
    /* 0x4c00 = RTL_VER_01, 0x4c10 = RTL_VER_02 (both RTL8152) */
    if (tp->version != 0x4c00 && tp->version != 0x4c10) {
        say(tp, "warning: not a known RTL8152 version");
    }
    return 0;
}

int rtl8152_read_mac(rtl8152 *tp, uint8_t mac[6])
{
    uint8_t b[8];
    if (get_regs(tp, PLA_IDR, MCU_TYPE_PLA, b, 8) < 0) return tp->err;
    memcpy(mac, b, 6);
    memcpy(tp->mac, b, 6);
    return 0;
}

int rtl8152_set_mac(rtl8152 *tp, const uint8_t mac[6])
{
    uint8_t b[8] = {0};
    memcpy(b, mac, 6);
    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_CRWECR, CRWECR_CONFIG);
    set_regs(tp, PLA_IDR, MCU_TYPE_PLA | BYTE_EN_SIX_BYTES, b, 8);
    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_CRWECR, CRWECR_NORAML);
    memcpy(tp->mac, mac, 6);
    return tp->err;
}

static void rxdy_gated_en(rtl8152 *tp, int en)
{
    uint16_t v = ocp_read_word(tp, MCU_TYPE_PLA, PLA_MISC_1);
    v = en ? (v | RXDY_GATED_EN) : (v & ~RXDY_GATED_EN);
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_MISC_1, v);
}

static int wait_link_list_ready(rtl8152 *tp)
{
    for (int i = 0; i < 1000; i++) {
        if (ocp_read_byte(tp, MCU_TYPE_PLA, PLA_OOB_CTRL) & LINK_LIST_READY) return 0;
        tp->usb->sleep_ms(tp->usb->ctx, 1);
    }
    say(tp, "timeout waiting for LINK_LIST_READY");
    return -1;
}

static void nic_reset(rtl8152 *tp)
{
    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_CR, CR_RST);
    for (int i = 0; i < 1000; i++) {
        if (!(ocp_read_byte(tp, MCU_TYPE_PLA, PLA_CR) & CR_RST)) return;
        tp->usb->sleep_ms(tp->usb->ctx, 1);
    }
    say(tp, "timeout waiting for NIC reset");
}

int rtl8152_init(rtl8152 *tp)
{
    uint16_t bmcr = mdio_read(tp, MII_BMCR);
    if (bmcr & BMCR_PDOWN) mdio_write(tp, MII_BMCR, bmcr & ~BMCR_PDOWN);

    /* ALDPS off: keep the PHY awake so link detection is immediate */
    ocp_reg_write(tp, OCP_ALDPS_CONFIG, ENPDNPS | LINKENA | DIS_SDSAVE);
    tp->usb->sleep_ms(tp->usb->ctx, 20);

    /* power cut off */
    ocp_write_word(tp, MCU_TYPE_USB, USB_UPS_CTRL,
                   ocp_read_word(tp, MCU_TYPE_USB, USB_UPS_CTRL) & ~POWER_CUT);
    ocp_write_word(tp, MCU_TYPE_USB, USB_PM_CTRL_STATUS,
                   ocp_read_word(tp, MCU_TYPE_USB, USB_PM_CTRL_STATUS) & ~RESUME_INDICATE);

    ocp_write_word(tp, MCU_TYPE_PLA, PLA_PHY_PWR,
                   ocp_read_word(tp, MCU_TYPE_PLA, PLA_PHY_PWR) | TX_10M_IDLE_EN | PFM_PWM_SWITCH);

    uint32_t pwr = ocp_read_dword(tp, MCU_TYPE_PLA, PLA_MAC_PWR_CTRL);
    pwr = (pwr & ~MCU_CLK_RATIO_MASK) | MCU_CLK_RATIO | D3_CLK_GATED_EN;
    ocp_write_dword(tp, MCU_TYPE_PLA, PLA_MAC_PWR_CTRL, pwr);

    ocp_write_word(tp, MCU_TYPE_PLA, PLA_GPHY_INTR_IMR,
                   GPHY_STS_MSK | SPEED_DOWN_MSK | SPDWN_RXDV_MSK | SPDWN_LINKCHG_MSK);

    ocp_write_word(tp, MCU_TYPE_PLA, PLA_RSTTALLY,
                   ocp_read_word(tp, MCU_TYPE_PLA, PLA_RSTTALLY) | TALLY_RESET);

    /* enable RX aggregation (several frames per bulk transfer) */
    ocp_write_word(tp, MCU_TYPE_USB, USB_USB_CTRL,
                   ocp_read_word(tp, MCU_TYPE_USB, USB_USB_CTRL) & ~(RX_AGG_DISABLE | RX_ZERO_EN));

    /* autonegotiate */
    mdio_write(tp, MII_BMCR, BMCR_ANENABLE | BMCR_ANRESTART);
    return tp->err;
}

static void exit_oob(rtl8152 *tp)
{
    ocp_write_dword(tp, MCU_TYPE_PLA, PLA_RCR,
                    ocp_read_dword(tp, MCU_TYPE_PLA, PLA_RCR) & ~RCR_ACPT_ALL);
    rxdy_gated_en(tp, 1);

    /* teredo / wake offloads off */
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_TEREDO_CFG,
                   ocp_read_word(tp, MCU_TYPE_PLA, PLA_TEREDO_CFG) &
                   ~(TEREDO_SEL | TEREDO_RS_EVENT_MASK | OOB_TEREDO_EN));
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_REALWOW_TIMER, 0);
    ocp_write_dword(tp, MCU_TYPE_PLA, PLA_TEREDO_TIMER, 0);

    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_CRWECR, CRWECR_NORAML);
    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_CR, 0x00);
    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_OOB_CTRL,
                   ocp_read_byte(tp, MCU_TYPE_PLA, PLA_OOB_CTRL) & ~NOW_IS_OOB);
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_SFF_STS_7,
                   ocp_read_word(tp, MCU_TYPE_PLA, PLA_SFF_STS_7) & ~MCU_BORW_EN);
    wait_link_list_ready(tp);
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_SFF_STS_7,
                   ocp_read_word(tp, MCU_TYPE_PLA, PLA_SFF_STS_7) | RE_INIT_LL);
    wait_link_list_ready(tp);

    nic_reset(tp);

    ocp_write_dword(tp, MCU_TYPE_PLA, PLA_RXFIFO_CTRL0, RXFIFO_THR1_NORMAL);
    if (tp->full_speed) {
        ocp_write_dword(tp, MCU_TYPE_PLA, PLA_RXFIFO_CTRL1, RXFIFO_THR2_FULL);
        ocp_write_dword(tp, MCU_TYPE_PLA, PLA_RXFIFO_CTRL2, RXFIFO_THR3_FULL);
    } else {
        ocp_write_dword(tp, MCU_TYPE_PLA, PLA_RXFIFO_CTRL1, RXFIFO_THR2_HIGH);
        ocp_write_dword(tp, MCU_TYPE_PLA, PLA_RXFIFO_CTRL2, RXFIFO_THR3_HIGH);
    }
    ocp_write_dword(tp, MCU_TYPE_PLA, PLA_TXFIFO_CTRL, TXFIFO_THR_NORMAL);
    ocp_write_byte(tp, MCU_TYPE_USB, USB_TX_AGG, TX_AGG_MAX_THRESHOLD);
    ocp_write_dword(tp, MCU_TYPE_USB, USB_RX_BUF_TH, RX_THR_HIGH);
    ocp_write_dword(tp, MCU_TYPE_USB, USB_TX_DMA, TEST_MODE_DISABLE | TX_SIZE_ADJUST1);
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_RMS, RTL8152_RMS);
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_TCR0,
                   ocp_read_word(tp, MCU_TYPE_PLA, PLA_TCR0) | TCR0_AUTO_FIFO);
}

int rtl8152_up(rtl8152 *tp)
{
    exit_oob(tp);

    /* reset packet filter */
    uint16_t fmc = ocp_read_word(tp, MCU_TYPE_PLA, PLA_FMC);
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_FMC, fmc & ~FMC_FCR_MCU_EN);
    ocp_write_word(tp, MCU_TYPE_PLA, PLA_FMC, fmc | FMC_FCR_MCU_EN);

    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_CR,
                   ocp_read_byte(tp, MCU_TYPE_PLA, PLA_CR) | CR_RE | CR_TE);
    rxdy_gated_en(tp, 0);

    rtl8152_set_rx_mode(tp, 0, 1, 0, 0);
    return tp->err;
}

void rtl8152_down(rtl8152 *tp)
{
    ocp_write_dword(tp, MCU_TYPE_PLA, PLA_RCR,
                    ocp_read_dword(tp, MCU_TYPE_PLA, PLA_RCR) & ~RCR_ACPT_ALL);
    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_CR,
                   ocp_read_byte(tp, MCU_TYPE_PLA, PLA_CR) & ~(CR_RE | CR_TE));
}

uint8_t rtl8152_link(rtl8152 *tp)
{
    return ocp_read_byte(tp, MCU_TYPE_PLA, PLA_PHYSTATUS);
}

static uint32_t ether_crc(const uint8_t *p, int len)
{
    uint32_t crc = 0xffffffff;
    while (len--) {
        uint8_t b = *p++;
        for (int i = 0; i < 8; i++, b >>= 1)
            crc = (crc << 1) ^ ((((crc >> 31) ^ b) & 1) ? 0x04c11db7 : 0);
    }
    return crc;
}

int rtl8152_set_rx_mode(rtl8152 *tp, int promisc, int allmulti,
                        const uint8_t (*mcast)[6], int count)
{
    uint32_t mc[2] = {0, 0};
    uint32_t rcr = ocp_read_dword(tp, MCU_TYPE_PLA, PLA_RCR);
    rcr &= ~RCR_ACPT_ALL;
    rcr |= RCR_APM | RCR_AB;
    if (promisc) rcr |= RCR_AAP;
    if (promisc || allmulti) {
        mc[0] = mc[1] = 0xffffffff;
        rcr |= RCR_AM;
    } else if (count > 0) {
        for (int i = 0; i < count; i++) {
            int bit = ether_crc(mcast[i], 6) >> 26;
            mc[bit >> 5] |= 1u << (bit & 31);
        }
        rcr |= RCR_AM;
    }
    /* Linux writes MAR with the two words swapped and byte-reversed. */
    uint8_t b[8];
    uint32_t hi = mc[1], lo = mc[0];
    put_le32(b, ((hi >> 24) | ((hi >> 8) & 0xff00) | ((hi << 8) & 0xff0000) | (hi << 24)));
    put_le32(b + 4, ((lo >> 24) | ((lo >> 8) & 0xff00) | ((lo << 8) & 0xff0000) | (lo << 24)));
    set_regs(tp, PLA_MAR, MCU_TYPE_PLA | BYTE_EN_DWORD, b, 8);
    ocp_write_dword(tp, MCU_TYPE_PLA, PLA_RCR, rcr);
    return tp->err;
}

int rtl8152_tx_frame(uint8_t *out, const uint8_t *frame, int len)
{
    put_le32(out, (uint32_t)len | TX_FS | TX_LS); /* opts1 */
    put_le32(out + 4, 0);                         /* opts2: no offloads */
    memcpy(out + RTL_TX_DESC_LEN, frame, len);
    return RTL_TX_DESC_LEN + len;
}

int rtl8152_send(rtl8152 *tp, const uint8_t *frame, int len, uint8_t *scratch)
{
    if (len > RTL_MAX_FRAME) return -1;
    int n = rtl8152_tx_frame(scratch, frame, len);
    return tp->usb->bulk_out(tp->usb->ctx, scratch, n, 1000);
}

int rtl8152_rx_parse(const uint8_t *buf, int len, rtl_rx_cb cb, void *arg)
{
    int off = 0, n = 0;
    while (off + RTL_RX_DESC_LEN <= len) {
        uint32_t opts1 = get_le32(buf + off);
        int pkt = opts1 & RX_LEN_MASK;          /* includes 4-byte CRC */
        if (pkt < CRC_SIZE + 14 || off + RTL_RX_DESC_LEN + pkt > len) {
            return n ? n : -1;
        }
        cb(arg, buf + off + RTL_RX_DESC_LEN, pkt - CRC_SIZE);
        n++;
        off += RTL_RX_DESC_LEN + pkt;
        off = (off + RTL_RX_ALIGN - 1) & ~(RTL_RX_ALIGN - 1);
    }
    return n;
}
