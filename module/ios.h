/* IOS kernel syscalls used by the ETH module, numbered as in IOS58's own ETH module. */
#ifndef IOS_H
#define IOS_H

#include <stdint.h>

typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef int32_t s32;

typedef struct {
    void *data;
    u32 len;
} ioctlv;

/* Request as delivered to a resource manager (register_device). */
typedef struct {
    u32 cmd;   /* 1 open, 2 close, 3 read, 4 write, 5 seek, 6 ioctl, 7 ioctlv */
    s32 result;
    s32 fd;
    union {
        struct { char *path; u32 mode; } open;
        struct { u32 cmd; u32 num_in; u32 num_io; ioctlv *vec; } ioctlv;
        struct { u32 cmd; void *in; u32 inlen; void *out; u32 outlen; } ioctl;
        u32 raw[8];
    };
} ipcmessage;

#define IOS_OPEN   1
#define IOS_CLOSE  2
#define IOS_IOCTL  6
#define IOS_IOCTLV 7

/* 0x00 */ s32 os_thread_create(void (*entry)(void *), void *arg, void *stack_top,
                                u32 stack_size, u32 prio, u32 detached);
/* 0x02 */ s32 os_thread_cancel(s32 tid, u32 ret);
/* 0x05 */ s32 os_thread_continue(s32 tid);
/* 0x09 */ s32 os_thread_set_priority(s32 tid, u32 prio);
/* 0x0a */ s32 os_mq_create(void *buf, u32 count);
/* 0x0b */ s32 os_mq_destroy(s32 q);
/* 0x0c */ s32 os_mq_send(s32 q, u32 msg, u32 flags);
/* 0x0e */ s32 os_mq_recv(s32 q, u32 *msg, u32 flags);
/* 0x11 */ s32 os_timer_create(u32 us, u32 repeat_us, s32 q, u32 msg);
/* 0x12 */ s32 os_timer_restart(s32 t, u32 us, u32 repeat_us);
/* 0x13 */ s32 os_timer_stop(s32 t);
/* 0x14 */ s32 os_timer_destroy(s32 t);
/* 0x1b */ s32 os_register_device(const char *path, s32 q);
/* 0x1c */ s32 os_open(const char *path, u32 mode);
/* 0x1d */ s32 os_close(s32 fd);
/* 0x21 */ s32 os_ioctl(s32 fd, u32 cmd, void *in, u32 inlen, void *out, u32 outlen);
/* 0x22 */ s32 os_ioctlv(s32 fd, u32 cmd, u32 num_in, u32 num_io, ioctlv *vec);
/* 0x28 */ s32 os_ioctl_async(s32 fd, u32 cmd, void *in, u32 inlen, void *out, u32 outlen,
                              s32 q, void *msg);
/* 0x2a */ s32 os_resource_reply(ipcmessage *req, s32 result);

/* Network packet pool (shared by the IOS network modules). Meanings inferred from
 * IOS58's ETH module; see notes/eth-module.md. */
/* 0x36 */ void *os_pkt_alloc(u32 zero, u32 size);
/* 0x37 */ s32 os_pkt_free(void *pkt);
/* 0x3a */ u8 *os_pkt_put(void *pkt, u32 n);

/* Packet descriptor fields used by the ETH module. */
#define PKT_DATA(p) (*(u8 **)((u8 *)(p) + 0x10))
#define PKT_LEN(p)  (*(u16 *)((u8 *)(p) + 0x16))
#define PKT_DESC_SIZE 0x28

#endif
