/* Entry point and IOS syscall stubs (ARM mode). */
    .arm
    .section .init, "ax"
    .global _start
_start:
    /* zero .bss ourselves rather than trusting the loader (no stack used yet) */
    ldr     r0, =__bss_start
    ldr     r1, =__bss_end
    mov     r2, #0
1:  cmp     r0, r1
    strlo   r2, [r0], #4
    blo     1b
    ldr     sp, =main_stack + 0x1000
    mov     r0, #0
    mov     r1, #0x40              /* same priority as Nintendo's ETH module */
    bl      os_thread_set_priority
    ldr     r2, =main              /* Thumb address, bit 0 set by the linker */
    bx      r2

    .text
    .macro syscall name, num
    .global \name
    .type \name, %function
\name:
    .word   0xe6000010 | (\num << 5)
    bx      lr
    .endm

    syscall os_thread_create,       0x00
    syscall os_thread_cancel,       0x02
    syscall os_thread_continue,     0x05
    syscall os_thread_set_priority, 0x09
    syscall os_mq_create,           0x0a
    syscall os_mq_destroy,          0x0b
    syscall os_mq_send,             0x0c
    syscall os_mq_recv,             0x0e
    syscall os_timer_create,        0x11
    syscall os_timer_restart,       0x12
    syscall os_timer_stop,          0x13
    syscall os_timer_destroy,       0x14
    syscall os_register_device,     0x1b
    syscall os_open,                0x1c
    syscall os_close,               0x1d
    syscall os_ioctl,               0x21
    syscall os_ioctlv,              0x22
    syscall os_ioctl_async,         0x28
    syscall os_resource_reply,      0x2a
    syscall os_pkt_alloc,           0x36
    syscall os_pkt_free,            0x37
    syscall os_pkt_put,             0x3a
