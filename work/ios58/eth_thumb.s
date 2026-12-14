
eth.o:	file format elf32-bigarm

Disassembly of section .text:

13aa0000 <.text>:
13aa0048: b530         	push	{r4, r5, lr}
13aa004a: 2101         	movs	r1, #0x1
13aa004c: f002 fcb4    	bl	0x13aa29b8 <mq_create> @ imm = #0x2968
13aa0050: 1e05         	subs	r5, r0, #0x0
13aa0052: db06         	blt	0x13aa0062 <.text+0x62> @ imm = #0xc
13aa0054: 1c28         	adds	r0, r5, #0x0
13aa0056: 2100         	movs	r1, #0x0
13aa0058: 2201         	movs	r2, #0x1
13aa005a: f002 fcb1    	bl	0x13aa29c0 <mq_send> @ imm = #0x2962
13aa005e: 1e04         	subs	r4, r0, #0x0
13aa0060: d100         	bne	0x13aa0064 <.text+0x64> @ imm = #0x0
13aa0062: 1c2c         	adds	r4, r5, #0x0
13aa0064: 2c00         	cmp	r4, #0x0
13aa0066: db03         	blt	0x13aa0070 <.text+0x70> @ imm = #0x6
13aa0068: 1c20         	adds	r0, r4, #0x0
13aa006a: bc30         	pop	{r4, r5}
13aa006c: bc02         	pop	{r1}
13aa006e: 4708         	bx	r1
13aa0070: 2d00         	cmp	r5, #0x0
13aa0072: dbf9         	blt	0x13aa0068 <.text+0x68> @ imm = #-0xe
13aa0074: 1c28         	adds	r0, r5, #0x0
13aa0076: f002 fca7    	bl	0x13aa29c8 <mq_destroy> @ imm = #0x294e
13aa007a: e7f5         	b	0x13aa0068 <.text+0x68> @ imm = #-0x16
13aa007c: b500         	push	{lr}
13aa007e: b081         	sub	sp, #0x4
13aa0080: 4669         	mov	r1, sp
13aa0082: 2200         	movs	r2, #0x0
13aa0084: f002 fca4    	bl	0x13aa29d0 <mq_recv> @ imm = #0x2948
13aa0088: b001         	add	sp, #0x4
13aa008a: bc02         	pop	{r1}
13aa008c: 4708         	bx	r1
13aa008e: 0000         	movs	r0, r0
13aa0090: b500         	push	{lr}
13aa0092: 2100         	movs	r1, #0x0
13aa0094: 2201         	movs	r2, #0x1
13aa0096: f002 fc93    	bl	0x13aa29c0 <mq_send> @ imm = #0x2926
13aa009a: bc02         	pop	{r1}
13aa009c: 4708         	bx	r1
13aa009e: 0000         	movs	r0, r0
13aa00a0: b5f0         	push	{r4, r5, r6, r7, lr}
13aa00a2: 4657         	mov	r7, r10
13aa00a4: 464e         	mov	r6, r9
13aa00a6: 4645         	mov	r5, r8
13aa00a8: b4e0         	push	{r5, r6, r7}
13aa00aa: b088         	sub	sp, #0x20
13aa00ac: 211e         	movs	r1, #0x1e
13aa00ae: 2250         	movs	r2, #0x50
13aa00b0: 4469         	add	r1, sp, r1
13aa00b2: 1812         	adds	r2, r2, r0
13aa00b4: 2301         	movs	r3, #0x1
13aa00b6: 1c07         	adds	r7, r0, #0x0
13aa00b8: 4688         	mov	r8, r1
13aa00ba: 4692         	mov	r10, r2
13aa00bc: 4699         	mov	r9, r3
13aa00be: 4b59         	ldr	r3, [pc, #0x164]        @ 0x13aa0224 <.text+0x224>
13aa00c0: 681b         	ldr	r3, [r3]
13aa00c2: 2b00         	cmp	r3, #0x0
13aa00c4: d015         	beq	0x13aa00f2 <.text+0xf2> @ imm = #0x2a
13aa00c6: 1c38         	adds	r0, r7, #0x0
13aa00c8: 309c         	adds	r0, #0x9c
13aa00ca: a902         	add	r1, sp, #0x8
13aa00cc: 4642         	mov	r2, r8
13aa00ce: f001 f8b1    	bl	0x13aa1234 <fn_13aa1234> @ imm = #0x1162
13aa00d2: 2800         	cmp	r0, #0x0
13aa00d4: da00         	bge	0x13aa00d8 <.text+0xd8> @ imm = #0x0
13aa00d6: e08b         	b	0x13aa01f0 <.text+0x1f0> @ imm = #0x116
13aa00d8: 4641         	mov	r1, r8
13aa00da: 880b         	ldrh	r3, [r1]
13aa00dc: 2b0d         	cmp	r3, #0xd
13aa00de: d810         	bhi	0x13aa0102 <.text+0x102> @ imm = #0x20
13aa00e0: 2b00         	cmp	r3, #0x0
13aa00e2: d0ec         	beq	0x13aa00be <.text+0xbe> @ imm = #-0x28
13aa00e4: 69fb         	ldr	r3, [r7, #0x1c]
13aa00e6: 3301         	adds	r3, #0x1
13aa00e8: 61fb         	str	r3, [r7, #0x1c]
13aa00ea: 4b4e         	ldr	r3, [pc, #0x138]        @ 0x13aa0224 <.text+0x224>
13aa00ec: 681b         	ldr	r3, [r3]
13aa00ee: 2b00         	cmp	r3, #0x0
13aa00f0: d1e9         	bne	0x13aa00c6 <.text+0xc6> @ imm = #-0x2e
13aa00f2: b008         	add	sp, #0x20
13aa00f4: bc38         	pop	{r3, r4, r5}
13aa00f6: 4698         	mov	r8, r3
13aa00f8: 46a1         	mov	r9, r4
13aa00fa: 46aa         	mov	r10, r5
13aa00fc: bcf0         	pop	{r4, r5, r6, r7}
13aa00fe: bc01         	pop	{r0}
13aa0100: 4700         	bx	r0
13aa0102: 9d02         	ldr	r5, [sp, #0x8]
13aa0104: 782b         	ldrb	r3, [r5]
13aa0106: 4649         	mov	r1, r9
13aa0108: 4399         	bics	r1, r3
13aa010a: d12e         	bne	0x13aa016a <.text+0x16a> @ imm = #0x5c
13aa010c: 2bff         	cmp	r3, #0xff
13aa010e: d01d         	beq	0x13aa014c <.text+0x14c> @ imm = #0x3a
13aa0110: 4651         	mov	r1, r10
13aa0112: 680b         	ldr	r3, [r1]
13aa0114: 4649         	mov	r1, r9
13aa0116: 091b         	lsrs	r3, r3, #0x4
13aa0118: 420b         	tst	r3, r1
13aa011a: d126         	bne	0x13aa016a <.text+0x16a> @ imm = #0x4c
13aa011c: 4652         	mov	r2, r10
13aa011e: 6853         	ldr	r3, [r2, #0x4]
13aa0120: 2600         	movs	r6, #0x0
13aa0122: 2b00         	cmp	r3, #0x0
13aa0124: d90e         	bls	0x13aa0144 <.text+0x144> @ imm = #0x1c
13aa0126: 4654         	mov	r4, r10
13aa0128: 3408         	adds	r4, #0x8
13aa012a: 1c28         	adds	r0, r5, #0x0
13aa012c: 1c21         	adds	r1, r4, #0x0
13aa012e: 2206         	movs	r2, #0x6
13aa0130: f002 f878    	bl	0x13aa2224 <fn_13aa2224> @ imm = #0x20f0
13aa0134: 2800         	cmp	r0, #0x0
13aa0136: d018         	beq	0x13aa016a <.text+0x16a> @ imm = #0x30
13aa0138: 4651         	mov	r1, r10
13aa013a: 684b         	ldr	r3, [r1, #0x4]
13aa013c: 3601         	adds	r6, #0x1
13aa013e: 3406         	adds	r4, #0x6
13aa0140: 429e         	cmp	r6, r3
13aa0142: d3f2         	blo	0x13aa012a <.text+0x12a> @ imm = #-0x1c
13aa0144: 69bb         	ldr	r3, [r7, #0x18]
13aa0146: 3301         	adds	r3, #0x1
13aa0148: 61bb         	str	r3, [r7, #0x18]
13aa014a: e7b8         	b	0x13aa00be <.text+0xbe> @ imm = #-0x90
13aa014c: 786b         	ldrb	r3, [r5, #0x1]
13aa014e: 2bff         	cmp	r3, #0xff
13aa0150: d1de         	bne	0x13aa0110 <.text+0x110> @ imm = #-0x44
13aa0152: 78ab         	ldrb	r3, [r5, #0x2]
13aa0154: 2bff         	cmp	r3, #0xff
13aa0156: d1db         	bne	0x13aa0110 <.text+0x110> @ imm = #-0x4a
13aa0158: 78eb         	ldrb	r3, [r5, #0x3]
13aa015a: 2bff         	cmp	r3, #0xff
13aa015c: d1d8         	bne	0x13aa0110 <.text+0x110> @ imm = #-0x50
13aa015e: 792b         	ldrb	r3, [r5, #0x4]
13aa0160: 2bff         	cmp	r3, #0xff
13aa0162: d1d5         	bne	0x13aa0110 <.text+0x110> @ imm = #-0x56
13aa0164: 796b         	ldrb	r3, [r5, #0x5]
13aa0166: 2bff         	cmp	r3, #0xff
13aa0168: d1d2         	bne	0x13aa0110 <.text+0x110> @ imm = #-0x5c
13aa016a: 4643         	mov	r3, r8
13aa016c: 8819         	ldrh	r1, [r3]
13aa016e: 2000         	movs	r0, #0x0
13aa0170: 3102         	adds	r1, #0x2
13aa0172: f002 fc31    	bl	0x13aa29d8 <sc_36> @ imm = #0x2862
13aa0176: 1e06         	subs	r6, r0, #0x0
13aa0178: d0e4         	beq	0x13aa0144 <.text+0x144> @ imm = #-0x38
13aa017a: 4642         	mov	r2, r8
13aa017c: 8811         	ldrh	r1, [r2]
13aa017e: 3102         	adds	r1, #0x2
13aa0180: 0409         	lsls	r1, r1, #0x10
13aa0182: 1c30         	adds	r0, r6, #0x0
13aa0184: 0c09         	lsrs	r1, r1, #0x10
13aa0186: f002 fc2b    	bl	0x13aa29e0 <sc_3a> @ imm = #0x2856
13aa018a: 1e05         	subs	r5, r0, #0x0
13aa018c: d03b         	beq	0x13aa0206 <.text+0x206> @ imm = #0x76
13aa018e: 9c02         	ldr	r4, [sp, #0x8]
13aa0190: 220e         	movs	r2, #0xe
13aa0192: 1c21         	adds	r1, r4, #0x0
13aa0194: 1c28         	adds	r0, r5, #0x0
13aa0196: f002 fc27    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x284e
13aa019a: 1c28         	adds	r0, r5, #0x0
13aa019c: 2100         	movs	r1, #0x0
13aa019e: 2202         	movs	r2, #0x2
13aa01a0: 300e         	adds	r0, #0xe
13aa01a2: f002 f88d    	bl	0x13aa22c0 <fn_13aa22c0> @ imm = #0x211a
13aa01a6: 4643         	mov	r3, r8
13aa01a8: 881a         	ldrh	r2, [r3]
13aa01aa: 340e         	adds	r4, #0xe
13aa01ac: 1c28         	adds	r0, r5, #0x0
13aa01ae: 1c21         	adds	r1, r4, #0x0
13aa01b0: 3a0e         	subs	r2, #0xe
13aa01b2: 3010         	adds	r0, #0x10
13aa01b4: f002 fc18    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x2830
13aa01b8: 2302         	movs	r3, #0x2
13aa01ba: 9301         	str	r3, [sp, #0x4]
13aa01bc: ab01         	add	r3, sp, #0x4
13aa01be: 9303         	str	r3, [sp, #0xc]
13aa01c0: 2304         	movs	r3, #0x4
13aa01c2: 9304         	str	r3, [sp, #0x10]
13aa01c4: 2328         	movs	r3, #0x28
13aa01c6: 9306         	str	r3, [sp, #0x18]
13aa01c8: ab03         	add	r3, sp, #0xc
13aa01ca: 6878         	ldr	r0, [r7, #0x4]
13aa01cc: 4916         	ldr	r1, [pc, #0x58]         @ 0x13aa0228 <.text+0x228>
13aa01ce: 9300         	str	r3, [sp]
13aa01d0: 2202         	movs	r2, #0x2
13aa01d2: 2300         	movs	r3, #0x0
13aa01d4: 9605         	str	r6, [sp, #0x14]
13aa01d6: f002 fc0b    	bl	0x13aa29f0 <ios_ioctlv> @ imm = #0x2816
13aa01da: 2800         	cmp	r0, #0x0
13aa01dc: db1a         	blt	0x13aa0214 <.text+0x214> @ imm = #0x34
13aa01de: 9b02         	ldr	r3, [sp, #0x8]
13aa01e0: 781b         	ldrb	r3, [r3]
13aa01e2: 4649         	mov	r1, r9
13aa01e4: 4399         	bics	r1, r3
13aa01e6: d00a         	beq	0x13aa01fe <.text+0x1fe> @ imm = #0x14
13aa01e8: 693b         	ldr	r3, [r7, #0x10]
13aa01ea: 3301         	adds	r3, #0x1
13aa01ec: 613b         	str	r3, [r7, #0x10]
13aa01ee: e766         	b	0x13aa00be <.text+0xbe> @ imm = #-0x134
13aa01f0: 69fb         	ldr	r3, [r7, #0x1c]
13aa01f2: 3301         	adds	r3, #0x1
13aa01f4: 61fb         	str	r3, [r7, #0x1c]
13aa01f6: 480d         	ldr	r0, [pc, #0x34]         @ 0x13aa022c <.text+0x22c>
13aa01f8: f002 f8fc    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x21f8
13aa01fc: e75f         	b	0x13aa00be <.text+0xbe> @ imm = #-0x142
13aa01fe: 697b         	ldr	r3, [r7, #0x14]
13aa0200: 3301         	adds	r3, #0x1
13aa0202: 617b         	str	r3, [r7, #0x14]
13aa0204: e75b         	b	0x13aa00be <.text+0xbe> @ imm = #-0x14a
13aa0206: 69bb         	ldr	r3, [r7, #0x18]
13aa0208: 3301         	adds	r3, #0x1
13aa020a: 61bb         	str	r3, [r7, #0x18]
13aa020c: 1c30         	adds	r0, r6, #0x0
13aa020e: f002 fbf3    	bl	0x13aa29f8 <sc_37> @ imm = #0x27e6
13aa0212: e754         	b	0x13aa00be <.text+0xbe> @ imm = #-0x158
13aa0214: 69fb         	ldr	r3, [r7, #0x1c]
13aa0216: 3301         	adds	r3, #0x1
13aa0218: 61fb         	str	r3, [r7, #0x1c]
13aa021a: 1c30         	adds	r0, r6, #0x0
13aa021c: f002 fbec    	bl	0x13aa29f8 <sc_37> @ imm = #0x27d8
13aa0220: e7dd         	b	0x13aa01de <.text+0x1de> @ imm = #-0x46
13aa0222: 0000         	movs	r0, r0
13aa0224: 13aa         	asrs	r2, r5, #0xe
13aa0226: 30dc         	adds	r0, #0xdc
13aa0228: 0001         	movs	r1, r0
13aa022a: 0001         	movs	r1, r0
13aa022c: 0000         	movs	r0, r0
13aa022e: 2710         	movs	r7, #0x10
13aa0230: b5f0         	push	{r4, r5, r6, r7, lr}
13aa0232: 1c07         	adds	r7, r0, #0x0
13aa0234: 3780         	adds	r7, #0x80
13aa0236: 783b         	ldrb	r3, [r7]
13aa0238: 061b         	lsls	r3, r3, #0x18
13aa023a: b081         	sub	sp, #0x4
13aa023c: 1c05         	adds	r5, r0, #0x0
13aa023e: 2600         	movs	r6, #0x0
13aa0240: 2b00         	cmp	r3, #0x0
13aa0242: d11e         	bne	0x13aa0282 <.text+0x282> @ imm = #0x3c
13aa0244: 6fab         	ldr	r3, [r5, #0x78]
13aa0246: 2b00         	cmp	r3, #0x0
13aa0248: db09         	blt	0x13aa025e <.text+0x25e> @ imm = #0x12
13aa024a: 6fa8         	ldr	r0, [r5, #0x78]
13aa024c: 4669         	mov	r1, sp
13aa024e: f002 fbd7    	bl	0x13aa2a00 <thread_cancel> @ imm = #0x27ae
13aa0252: 2301         	movs	r3, #0x1
13aa0254: 425b         	rsbs	r3, r3, #0
13aa0256: 67ab         	str	r3, [r5, #0x78]
13aa0258: 2300         	movs	r3, #0x0
13aa025a: 703b         	strb	r3, [r7]
13aa025c: 1c06         	adds	r6, r0, #0x0
13aa025e: 1c2c         	adds	r4, r5, #0x0
13aa0260: 3484         	adds	r4, #0x84
13aa0262: 6823         	ldr	r3, [r4]
13aa0264: 2b00         	cmp	r3, #0x0
13aa0266: db07         	blt	0x13aa0278 <.text+0x278> @ imm = #0xe
13aa0268: 6820         	ldr	r0, [r4]
13aa026a: f002 fbad    	bl	0x13aa29c8 <mq_destroy> @ imm = #0x275a
13aa026e: 1e06         	subs	r6, r0, #0x0
13aa0270: d102         	bne	0x13aa0278 <.text+0x278> @ imm = #0x4
13aa0272: 2301         	movs	r3, #0x1
13aa0274: 425b         	rsbs	r3, r3, #0
13aa0276: 6023         	str	r3, [r4]
13aa0278: 1c30         	adds	r0, r6, #0x0
13aa027a: b001         	add	sp, #0x4
13aa027c: bcf0         	pop	{r4, r5, r6, r7}
13aa027e: bc02         	pop	{r1}
13aa0280: 4708         	bx	r1
13aa0282: 4b0d         	ldr	r3, [pc, #0x34]         @ 0x13aa02b8 <.text+0x2b8>
13aa0284: 4c0d         	ldr	r4, [pc, #0x34]         @ 0x13aa02bc <.text+0x2bc>
13aa0286: 601e         	str	r6, [r3]
13aa0288: 6820         	ldr	r0, [r4]
13aa028a: f7ff fef7    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x212
13aa028e: 1c28         	adds	r0, r5, #0x0
13aa0290: 309c         	adds	r0, #0x9c
13aa0292: f001 faf1    	bl	0x13aa1878 <fn_13aa1878> @ imm = #0x15e2
13aa0296: 1c06         	adds	r6, r0, #0x0
13aa0298: 6820         	ldr	r0, [r4]
13aa029a: f7ff fef9    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x20e
13aa029e: 2e00         	cmp	r6, #0x0
13aa02a0: dbd0         	blt	0x13aa0244 <.text+0x244> @ imm = #-0x60
13aa02a2: 6fa8         	ldr	r0, [r5, #0x78]
13aa02a4: 2100         	movs	r1, #0x0
13aa02a6: f002 fbaf    	bl	0x13aa2a08 <thread_join> @ imm = #0x275e
13aa02aa: 1e06         	subs	r6, r0, #0x0
13aa02ac: d1e4         	bne	0x13aa0278 <.text+0x278> @ imm = #-0x38
13aa02ae: 2301         	movs	r3, #0x1
13aa02b0: 425b         	rsbs	r3, r3, #0
13aa02b2: 67ab         	str	r3, [r5, #0x78]
13aa02b4: 703e         	strb	r6, [r7]
13aa02b6: e7c5         	b	0x13aa0244 <.text+0x244> @ imm = #-0x76
13aa02b8: 13aa         	asrs	r2, r5, #0xe
13aa02ba: 30dc         	adds	r0, #0xdc
13aa02bc: 13aa         	asrs	r2, r5, #0xe
13aa02be: 40e4         	lsrs	r4, r4
13aa02c0: b500         	push	{lr}
13aa02c2: b087         	sub	sp, #0x1c
13aa02c4: 2302         	movs	r3, #0x2
13aa02c6: 9101         	str	r1, [sp, #0x4]
13aa02c8: 9302         	str	r3, [sp, #0x8]
13aa02ca: 7883         	ldrb	r3, [r0, #0x2]
13aa02cc: 061b         	lsls	r3, r3, #0x18
13aa02ce: 0e1b         	lsrs	r3, r3, #0x18
13aa02d0: 2b02         	cmp	r3, #0x2
13aa02d2: d004         	beq	0x13aa02de <.text+0x2de> @ imm = #0x8
13aa02d4: 200a         	movs	r0, #0xa
13aa02d6: 4240         	rsbs	r0, r0, #0
13aa02d8: b007         	add	sp, #0x1c
13aa02da: bc02         	pop	{r1}
13aa02dc: 4708         	bx	r1
13aa02de: ab02         	add	r3, sp, #0x8
13aa02e0: 2204         	movs	r2, #0x4
13aa02e2: 9204         	str	r2, [sp, #0x10]
13aa02e4: 9206         	str	r2, [sp, #0x18]
13aa02e6: 9303         	str	r3, [sp, #0xc]
13aa02e8: ab01         	add	r3, sp, #0x4
13aa02ea: 9305         	str	r3, [sp, #0x14]
13aa02ec: ab03         	add	r3, sp, #0xc
13aa02ee: 6840         	ldr	r0, [r0, #0x4]
13aa02f0: 4903         	ldr	r1, [pc, #0xc]          @ 0x13aa0300 <.text+0x300>
13aa02f2: 9300         	str	r3, [sp]
13aa02f4: 2202         	movs	r2, #0x2
13aa02f6: 2300         	movs	r3, #0x0
13aa02f8: f002 fb7a    	bl	0x13aa29f0 <ios_ioctlv> @ imm = #0x26f4
13aa02fc: e7ec         	b	0x13aa02d8 <.text+0x2d8> @ imm = #-0x28
13aa02fe: 0000         	movs	r0, r0
13aa0300: 0001         	movs	r1, r0
13aa0302: 0002         	movs	r2, r0
13aa0304: b530         	push	{r4, r5, lr}
13aa0306: 4b11         	ldr	r3, [pc, #0x44]         @ 0x13aa034c <.text+0x34c>
13aa0308: 1c04         	adds	r4, r0, #0x0
13aa030a: 6818         	ldr	r0, [r3]
13aa030c: f7ff feb6    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x294
13aa0310: 7863         	ldrb	r3, [r4, #0x1]
13aa0312: 061b         	lsls	r3, r3, #0x18
13aa0314: 2b00         	cmp	r3, #0x0
13aa0316: d108         	bne	0x13aa032a <.text+0x32a> @ imm = #0x10
13aa0318: 2500         	movs	r5, #0x0
13aa031a: 4b0c         	ldr	r3, [pc, #0x30]         @ 0x13aa034c <.text+0x34c>
13aa031c: 6818         	ldr	r0, [r3]
13aa031e: f7ff feb7    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x292
13aa0322: 1c28         	adds	r0, r5, #0x0
13aa0324: bc30         	pop	{r4, r5}
13aa0326: bc02         	pop	{r1}
13aa0328: 4708         	bx	r1
13aa032a: 2240         	movs	r2, #0x40
13aa032c: 4808         	ldr	r0, [pc, #0x20]         @ 0x13aa0350 <.text+0x350>
13aa032e: 2100         	movs	r1, #0x0
13aa0330: f001 ffc6    	bl	0x13aa22c0 <fn_13aa22c0> @ imm = #0x1f8c
13aa0334: 4b07         	ldr	r3, [pc, #0x1c]         @ 0x13aa0354 <.text+0x354>
13aa0336: 2200         	movs	r2, #0x0
13aa0338: 1c20         	adds	r0, r4, #0x0
13aa033a: 601a         	str	r2, [r3]
13aa033c: 309c         	adds	r0, #0x9c
13aa033e: f001 fb0f    	bl	0x13aa1960 <fn_13aa1960> @ imm = #0x161e
13aa0342: 1e05         	subs	r5, r0, #0x0
13aa0344: d1e9         	bne	0x13aa031a <.text+0x31a> @ imm = #-0x2e
13aa0346: 7065         	strb	r5, [r4, #0x1]
13aa0348: e7e7         	b	0x13aa031a <.text+0x31a> @ imm = #-0x32
13aa034a: 0000         	movs	r0, r0
13aa034c: 13aa         	asrs	r2, r5, #0xe
13aa034e: 40e4         	lsrs	r4, r4
13aa0350: 13ab         	asrs	r3, r5, #0xe
13aa0352: 0144         	lsls	r4, r0, #0x5
13aa0354: 13ab         	asrs	r3, r5, #0xe
13aa0356: 0140         	lsls	r0, r0, #0x5
13aa0358: b570         	push	{r4, r5, r6, lr}
13aa035a: 4b1a         	ldr	r3, [pc, #0x68]         @ 0x13aa03c4 <.text+0x3c4>
13aa035c: 1c04         	adds	r4, r0, #0x0
13aa035e: 6818         	ldr	r0, [r3]
13aa0360: f7ff fe8c    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x2e8
13aa0364: 7863         	ldrb	r3, [r4, #0x1]
13aa0366: 061b         	lsls	r3, r3, #0x18
13aa0368: 2b00         	cmp	r3, #0x0
13aa036a: d027         	beq	0x13aa03bc <.text+0x3bc> @ imm = #0x4e
13aa036c: 7863         	ldrb	r3, [r4, #0x1]
13aa036e: 061b         	lsls	r3, r3, #0x18
13aa0370: 0e1b         	lsrs	r3, r3, #0x18
13aa0372: 2b02         	cmp	r3, #0x2
13aa0374: d019         	beq	0x13aa03aa <.text+0x3aa> @ imm = #0x32
13aa0376: 1c26         	adds	r6, r4, #0x0
13aa0378: 369c         	adds	r6, #0x9c
13aa037a: 1c21         	adds	r1, r4, #0x0
13aa037c: 1c30         	adds	r0, r6, #0x0
13aa037e: 3134         	adds	r1, #0x34
13aa0380: f001 f8ba    	bl	0x13aa14f8 <fn_13aa14f8> @ imm = #0x1174
13aa0384: 1e05         	subs	r5, r0, #0x0
13aa0386: db11         	blt	0x13aa03ac <.text+0x3ac> @ imm = #0x22
13aa0388: 1c21         	adds	r1, r4, #0x0
13aa038a: 1c30         	adds	r0, r6, #0x0
13aa038c: 3150         	adds	r1, #0x50
13aa038e: f000 fe6b    	bl	0x13aa1068 <fn_13aa1068> @ imm = #0xcd6
13aa0392: 1e05         	subs	r5, r0, #0x0
13aa0394: d10a         	bne	0x13aa03ac <.text+0x3ac> @ imm = #0x14
13aa0396: 1c21         	adds	r1, r4, #0x0
13aa0398: 1c30         	adds	r0, r6, #0x0
13aa039a: 3140         	adds	r1, #0x40
13aa039c: f000 ffc4    	bl	0x13aa1328 <fn_13aa1328> @ imm = #0xf88
13aa03a0: 1e05         	subs	r5, r0, #0x0
13aa03a2: d103         	bne	0x13aa03ac <.text+0x3ac> @ imm = #0x6
13aa03a4: 2302         	movs	r3, #0x2
13aa03a6: 7063         	strb	r3, [r4, #0x1]
13aa03a8: e000         	b	0x13aa03ac <.text+0x3ac> @ imm = #0x0
13aa03aa: 2500         	movs	r5, #0x0
13aa03ac: 4b05         	ldr	r3, [pc, #0x14]         @ 0x13aa03c4 <.text+0x3c4>
13aa03ae: 6818         	ldr	r0, [r3]
13aa03b0: f7ff fe6e    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x324
13aa03b4: 1c28         	adds	r0, r5, #0x0
13aa03b6: bc70         	pop	{r4, r5, r6}
13aa03b8: bc02         	pop	{r1}
13aa03ba: 4708         	bx	r1
13aa03bc: 250a         	movs	r5, #0xa
13aa03be: 426d         	rsbs	r5, r5, #0
13aa03c0: e7f4         	b	0x13aa03ac <.text+0x3ac> @ imm = #-0x18
13aa03c2: 0000         	movs	r0, r0
13aa03c4: 13aa         	asrs	r2, r5, #0xe
13aa03c6: 40e4         	lsrs	r4, r4
13aa03c8: b530         	push	{r4, r5, lr}
13aa03ca: 4b12         	ldr	r3, [pc, #0x48]         @ 0x13aa0414 <.text+0x414>
13aa03cc: 1c04         	adds	r4, r0, #0x0
13aa03ce: 6818         	ldr	r0, [r3]
13aa03d0: f7ff fe54    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x358
13aa03d4: 7863         	ldrb	r3, [r4, #0x1]
13aa03d6: 061b         	lsls	r3, r3, #0x18
13aa03d8: 2500         	movs	r5, #0x0
13aa03da: 2b00         	cmp	r3, #0x0
13aa03dc: d014         	beq	0x13aa0408 <.text+0x408> @ imm = #0x28
13aa03de: 7863         	ldrb	r3, [r4, #0x1]
13aa03e0: 061b         	lsls	r3, r3, #0x18
13aa03e2: 0e1b         	lsrs	r3, r3, #0x18
13aa03e4: 2b01         	cmp	r3, #0x1
13aa03e6: d007         	beq	0x13aa03f8 <.text+0x3f8> @ imm = #0xe
13aa03e8: 1c20         	adds	r0, r4, #0x0
13aa03ea: 309c         	adds	r0, #0x9c
13aa03ec: f001 fa6e    	bl	0x13aa18cc <fn_13aa18cc> @ imm = #0x14dc
13aa03f0: 1e05         	subs	r5, r0, #0x0
13aa03f2: db0c         	blt	0x13aa040e <.text+0x40e> @ imm = #0x18
13aa03f4: 2301         	movs	r3, #0x1
13aa03f6: 7063         	strb	r3, [r4, #0x1]
13aa03f8: 4b06         	ldr	r3, [pc, #0x18]         @ 0x13aa0414 <.text+0x414>
13aa03fa: 6818         	ldr	r0, [r3]
13aa03fc: f7ff fe48    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x370
13aa0400: 1c28         	adds	r0, r5, #0x0
13aa0402: bc30         	pop	{r4, r5}
13aa0404: bc02         	pop	{r1}
13aa0406: 4708         	bx	r1
13aa0408: 250a         	movs	r5, #0xa
13aa040a: 426d         	rsbs	r5, r5, #0
13aa040c: e7f4         	b	0x13aa03f8 <.text+0x3f8> @ imm = #-0x18
13aa040e: 2515         	movs	r5, #0x15
13aa0410: 426d         	rsbs	r5, r5, #0
13aa0412: e7f1         	b	0x13aa03f8 <.text+0x3f8> @ imm = #-0x1e
13aa0414: 13aa         	asrs	r2, r5, #0xe
13aa0416: 40e4         	lsrs	r4, r4
13aa0418: b510         	push	{r4, lr}
13aa041a: 4b0d         	ldr	r3, [pc, #0x34]         @ 0x13aa0450 <.text+0x450>
13aa041c: 1c04         	adds	r4, r0, #0x0
13aa041e: 6818         	ldr	r0, [r3]
13aa0420: f7ff fe2c    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x3a8
13aa0424: 7863         	ldrb	r3, [r4, #0x1]
13aa0426: 061b         	lsls	r3, r3, #0x18
13aa0428: 0e1b         	lsrs	r3, r3, #0x18
13aa042a: 2b02         	cmp	r3, #0x2
13aa042c: d009         	beq	0x13aa0442 <.text+0x442> @ imm = #0x12
13aa042e: 2418         	movs	r4, #0x18
13aa0430: 4264         	rsbs	r4, r4, #0
13aa0432: 4b07         	ldr	r3, [pc, #0x1c]         @ 0x13aa0450 <.text+0x450>
13aa0434: 6818         	ldr	r0, [r3]
13aa0436: f7ff fe2b    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x3aa
13aa043a: 1c20         	adds	r0, r4, #0x0
13aa043c: bc10         	pop	{r4}
13aa043e: bc02         	pop	{r1}
13aa0440: 4708         	bx	r1
13aa0442: 1c20         	adds	r0, r4, #0x0
13aa0444: 309c         	adds	r0, #0x9c
13aa0446: f000 fe9d    	bl	0x13aa1184 <fn_13aa1184> @ imm = #0xd3a
13aa044a: 1e04         	subs	r4, r0, #0x0
13aa044c: d0f1         	beq	0x13aa0432 <.text+0x432> @ imm = #-0x1e
13aa044e: e7ee         	b	0x13aa042e <.text+0x42e> @ imm = #-0x24
13aa0450: 13aa         	asrs	r2, r5, #0xe
13aa0452: 40e4         	lsrs	r4, r4
13aa0454: b5f0         	push	{r4, r5, r6, r7, lr}
13aa0456: 4647         	mov	r7, r8
13aa0458: b480         	push	{r7}
13aa045a: 2300         	movs	r3, #0x0
13aa045c: 4698         	mov	r8, r3
13aa045e: 4b21         	ldr	r3, [pc, #0x84]         @ 0x13aa04e4 <.text+0x4e4>
13aa0460: 1c04         	adds	r4, r0, #0x0
13aa0462: 6818         	ldr	r0, [r3]
13aa0464: f7ff fe0a    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x3ec
13aa0468: 7863         	ldrb	r3, [r4, #0x1]
13aa046a: 061b         	lsls	r3, r3, #0x18
13aa046c: 2b00         	cmp	r3, #0x0
13aa046e: d11e         	bne	0x13aa04ae <.text+0x4ae> @ imm = #0x3c
13aa0470: 1c25         	adds	r5, r4, #0x0
13aa0472: 68a0         	ldr	r0, [r4, #0x8]
13aa0474: 359c         	adds	r5, #0x9c
13aa0476: 68e1         	ldr	r1, [r4, #0xc]
13aa0478: f001 f834    	bl	0x13aa14e4 <fn_13aa14e4> @ imm = #0x1068
13aa047c: 1c28         	adds	r0, r5, #0x0
13aa047e: f001 f9c7    	bl	0x13aa1810 <fn_13aa1810> @ imm = #0x138e
13aa0482: 1e06         	subs	r6, r0, #0x0
13aa0484: d111         	bne	0x13aa04aa <.text+0x4aa> @ imm = #0x22
13aa0486: 1c27         	adds	r7, r4, #0x0
13aa0488: 3734         	adds	r7, #0x34
13aa048a: 2301         	movs	r3, #0x1
13aa048c: 1c28         	adds	r0, r5, #0x0
13aa048e: 1c39         	adds	r1, r7, #0x0
13aa0490: 4698         	mov	r8, r3
13aa0492: f001 f831    	bl	0x13aa14f8 <fn_13aa14f8> @ imm = #0x1062
13aa0496: 1e06         	subs	r6, r0, #0x0
13aa0498: db17         	blt	0x13aa04ca <.text+0x4ca> @ imm = #0x2e
13aa049a: 1c20         	adds	r0, r4, #0x0
13aa049c: 3040         	adds	r0, #0x40
13aa049e: 1c39         	adds	r1, r7, #0x0
13aa04a0: 220c         	movs	r2, #0xc
13aa04a2: f002 faa1    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x2542
13aa04a6: 4643         	mov	r3, r8
13aa04a8: 7063         	strb	r3, [r4, #0x1]
13aa04aa: 2e00         	cmp	r6, #0x0
13aa04ac: db0d         	blt	0x13aa04ca <.text+0x4ca> @ imm = #0x1a
13aa04ae: 4b0d         	ldr	r3, [pc, #0x34]         @ 0x13aa04e4 <.text+0x4e4>
13aa04b0: 6818         	ldr	r0, [r3]
13aa04b2: f7ff fded    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x426
13aa04b6: 78a3         	ldrb	r3, [r4, #0x2]
13aa04b8: 061b         	lsls	r3, r3, #0x18
13aa04ba: 0e1b         	lsrs	r3, r3, #0x18
13aa04bc: 2b02         	cmp	r3, #0x2
13aa04be: d00c         	beq	0x13aa04da <.text+0x4da> @ imm = #0x18
13aa04c0: bc08         	pop	{r3}
13aa04c2: 4698         	mov	r8, r3
13aa04c4: bcf0         	pop	{r4, r5, r6, r7}
13aa04c6: bc01         	pop	{r0}
13aa04c8: 4700         	bx	r0
13aa04ca: 4643         	mov	r3, r8
13aa04cc: 2b01         	cmp	r3, #0x1
13aa04ce: d1ee         	bne	0x13aa04ae <.text+0x4ae> @ imm = #-0x24
13aa04d0: 1c20         	adds	r0, r4, #0x0
13aa04d2: 309c         	adds	r0, #0x9c
13aa04d4: f001 fa44    	bl	0x13aa1960 <fn_13aa1960> @ imm = #0x1488
13aa04d8: e7e9         	b	0x13aa04ae <.text+0x4ae> @ imm = #-0x2e
13aa04da: 1c20         	adds	r0, r4, #0x0
13aa04dc: f7ff ff3c    	bl	0x13aa0358 <fn_13aa0358> @ imm = #-0x188
13aa04e0: e7ee         	b	0x13aa04c0 <.text+0x4c0> @ imm = #-0x24
13aa04e2: 0000         	movs	r0, r0
13aa04e4: 13aa         	asrs	r2, r5, #0xe
13aa04e6: 40e4         	lsrs	r4, r4
13aa04e8: b5f0         	push	{r4, r5, r6, r7, lr}
13aa04ea: 465f         	mov	r7, r11
13aa04ec: 4656         	mov	r6, r10
13aa04ee: 464d         	mov	r5, r9
13aa04f0: 4644         	mov	r4, r8
13aa04f2: b4f0         	push	{r4, r5, r6, r7}
13aa04f4: 1c05         	adds	r5, r0, #0x0
13aa04f6: 2201         	movs	r2, #0x1
13aa04f8: b0c3         	sub	sp, #0x10c
13aa04fa: 48a0         	ldr	r0, [pc, #0x280]        @ 0x13aa077c <.text+0x77c>
13aa04fc: 2108         	movs	r1, #0x8
13aa04fe: 4690         	mov	r8, r2
13aa0500: f002 fa86    	bl	0x13aa2a10 <ios_open> @ imm = #0x250c
13aa0504: 2800         	cmp	r0, #0x0
13aa0506: 4682         	mov	r10, r0
13aa0508: db62         	blt	0x13aa05d0 <.text+0x5d0> @ imm = #0xc4
13aa050a: a803         	add	r0, sp, #0xc
13aa050c: 2140         	movs	r1, #0x40
13aa050e: f002 fa53    	bl	0x13aa29b8 <mq_create> @ imm = #0x24a6
13aa0512: 6768         	str	r0, [r5, #0x74]
13aa0514: 2800         	cmp	r0, #0x0
13aa0516: db5b         	blt	0x13aa05d0 <.text+0x5d0> @ imm = #0xb6
13aa0518: 6f6a         	ldr	r2, [r5, #0x74]
13aa051a: 2000         	movs	r0, #0x0
13aa051c: 2100         	movs	r1, #0x0
13aa051e: 2303         	movs	r3, #0x3
13aa0520: f002 fa7a    	bl	0x13aa2a18 <timer_create> @ imm = #0x24f4
13aa0524: 1c2f         	adds	r7, r5, #0x0
13aa0526: 3798         	adds	r7, #0x98
13aa0528: 6038         	str	r0, [r7]
13aa052a: 2800         	cmp	r0, #0x0
13aa052c: db52         	blt	0x13aa05d4 <.text+0x5d4> @ imm = #0xa4
13aa052e: ab02         	add	r3, sp, #0x8
13aa0530: 4699         	mov	r9, r3
13aa0532: 4642         	mov	r2, r8
13aa0534: 2a00         	cmp	r2, #0x0
13aa0536: d11c         	bne	0x13aa0572 <.text+0x572> @ imm = #0x38
13aa0538: 6f68         	ldr	r0, [r5, #0x74]
13aa053a: 4649         	mov	r1, r9
13aa053c: 2200         	movs	r2, #0x0
13aa053e: f002 fa47    	bl	0x13aa29d0 <mq_recv> @ imm = #0x248e
13aa0542: 2800         	cmp	r0, #0x0
13aa0544: d146         	bne	0x13aa05d4 <.text+0x5d4> @ imm = #0x8c
13aa0546: 9c02         	ldr	r4, [sp, #0x8]
13aa0548: 2c03         	cmp	r4, #0x3
13aa054a: d066         	beq	0x13aa061a <.text+0x61a> @ imm = #0xcc
13aa054c: 2c03         	cmp	r4, #0x3
13aa054e: dd19         	ble	0x13aa0584 <.text+0x584> @ imm = #0x32
13aa0550: 2c04         	cmp	r4, #0x4
13aa0552: d03f         	beq	0x13aa05d4 <.text+0x5d4> @ imm = #0x7e
13aa0554: 4650         	mov	r0, r10
13aa0556: 1c21         	adds	r1, r4, #0x0
13aa0558: 1c2a         	adds	r2, r5, #0x0
13aa055a: f001 fa29    	bl	0x13aa19b0 <fn_13aa19b0> @ imm = #0x1452
13aa055e: 2802         	cmp	r0, #0x2
13aa0560: d100         	bne	0x13aa0564 <.text+0x564> @ imm = #0x0
13aa0562: e0a4         	b	0x13aa06ae <.text+0x6ae> @ imm = #0x148
13aa0564: 2802         	cmp	r0, #0x2
13aa0566: dc51         	bgt	0x13aa060c <.text+0x60c> @ imm = #0xa2
13aa0568: 2801         	cmp	r0, #0x1
13aa056a: d100         	bne	0x13aa056e <.text+0x56e> @ imm = #0x0
13aa056c: e0d0         	b	0x13aa0710 <.text+0x710> @ imm = #0x1a0
13aa056e: 2301         	movs	r3, #0x1
13aa0570: 4698         	mov	r8, r3
13aa0572: 6f69         	ldr	r1, [r5, #0x74]
13aa0574: 4650         	mov	r0, r10
13aa0576: f001 fa05    	bl	0x13aa1984 <fn_13aa1984> @ imm = #0x140a
13aa057a: 2800         	cmp	r0, #0x0
13aa057c: d16d         	bne	0x13aa065a <.text+0x65a> @ imm = #0xda
13aa057e: 2300         	movs	r3, #0x0
13aa0580: 4698         	mov	r8, r3
13aa0582: e7d9         	b	0x13aa0538 <.text+0x538> @ imm = #-0x4e
13aa0584: 2c01         	cmp	r4, #0x1
13aa0586: dbe5         	blt	0x13aa0554 <.text+0x554> @ imm = #-0x36
13aa0588: 4b7d         	ldr	r3, [pc, #0x1f4]        @ 0x13aa0780 <.text+0x780>
13aa058a: 6818         	ldr	r0, [r3]
13aa058c: 2600         	movs	r6, #0x0
13aa058e: f7ff fd75    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x516
13aa0592: 2c01         	cmp	r4, #0x1
13aa0594: d065         	beq	0x13aa0662 <.text+0x662> @ imm = #0xca
13aa0596: 78ab         	ldrb	r3, [r5, #0x2]
13aa0598: 061b         	lsls	r3, r3, #0x18
13aa059a: 0e1b         	lsrs	r3, r3, #0x18
13aa059c: 2b01         	cmp	r3, #0x1
13aa059e: d00b         	beq	0x13aa05b8 <.text+0x5b8> @ imm = #0x16
13aa05a0: 1c28         	adds	r0, r5, #0x0
13aa05a2: f7ff ff11    	bl	0x13aa03c8 <fn_13aa03c8> @ imm = #-0x1de
13aa05a6: 2301         	movs	r3, #0x1
13aa05a8: 70ab         	strb	r3, [r5, #0x2]
13aa05aa: 1c28         	adds	r0, r5, #0x0
13aa05ac: 2102         	movs	r1, #0x2
13aa05ae: f7ff fe87    	bl	0x13aa02c0 <fn_13aa02c0> @ imm = #-0x2f2
13aa05b2: 1e06         	subs	r6, r0, #0x0
13aa05b4: da00         	bge	0x13aa05b8 <.text+0x5b8> @ imm = #0x0
13aa05b6: e0ae         	b	0x13aa0716 <.text+0x716> @ imm = #0x15c
13aa05b8: 4c72         	ldr	r4, [pc, #0x1c8]        @ 0x13aa0784 <.text+0x784>
13aa05ba: 1c31         	adds	r1, r6, #0x0
13aa05bc: 6820         	ldr	r0, [r4]
13aa05be: f002 fa2f    	bl	0x13aa2a20 <resource_reply> @ imm = #0x245e
13aa05c2: 2300         	movs	r3, #0x0
13aa05c4: 6023         	str	r3, [r4]
13aa05c6: 4b6e         	ldr	r3, [pc, #0x1b8]        @ 0x13aa0780 <.text+0x780>
13aa05c8: 6818         	ldr	r0, [r3]
13aa05ca: f7ff fd61    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x53e
13aa05ce: e7b0         	b	0x13aa0532 <.text+0x532> @ imm = #-0xa0
13aa05d0: 1c2f         	adds	r7, r5, #0x0
13aa05d2: 3798         	adds	r7, #0x98
13aa05d4: 1c28         	adds	r0, r5, #0x0
13aa05d6: f7ff fe2b    	bl	0x13aa0230 <fn_13aa0230> @ imm = #-0x3aa
13aa05da: 1c28         	adds	r0, r5, #0x0
13aa05dc: f7ff fef4    	bl	0x13aa03c8 <fn_13aa03c8> @ imm = #-0x218
13aa05e0: 2401         	movs	r4, #0x1
13aa05e2: 1c28         	adds	r0, r5, #0x0
13aa05e4: f7ff fe8e    	bl	0x13aa0304 <fn_13aa0304> @ imm = #-0x2e4
13aa05e8: 4264         	rsbs	r4, r4, #0
13aa05ea: 6838         	ldr	r0, [r7]
13aa05ec: f002 fa1c    	bl	0x13aa2a28 <timer_destroy> @ imm = #0x2438
13aa05f0: 603c         	str	r4, [r7]
13aa05f2: 6f68         	ldr	r0, [r5, #0x74]
13aa05f4: f002 f9e8    	bl	0x13aa29c8 <mq_destroy> @ imm = #0x23d0
13aa05f8: b043         	add	sp, #0x10c
13aa05fa: 676c         	str	r4, [r5, #0x74]
13aa05fc: bc78         	pop	{r3, r4, r5, r6}
13aa05fe: 4698         	mov	r8, r3
13aa0600: 46a1         	mov	r9, r4
13aa0602: 46aa         	mov	r10, r5
13aa0604: 46b3         	mov	r11, r6
13aa0606: bcf0         	pop	{r4, r5, r6, r7}
13aa0608: bc01         	pop	{r0}
13aa060a: 4700         	bx	r0
13aa060c: 2803         	cmp	r0, #0x3
13aa060e: d079         	beq	0x13aa0704 <.text+0x704> @ imm = #0xf2
13aa0610: 2804         	cmp	r0, #0x4
13aa0612: d0df         	beq	0x13aa05d4 <.text+0x5d4> @ imm = #-0x42
13aa0614: 2301         	movs	r3, #0x1
13aa0616: 4698         	mov	r8, r3
13aa0618: e7ab         	b	0x13aa0572 <.text+0x572> @ imm = #-0xaa
13aa061a: 1c28         	adds	r0, r5, #0x0
13aa061c: f7ff fefc    	bl	0x13aa0418 <fn_13aa0418> @ imm = #-0x208
13aa0620: 1e04         	subs	r4, r0, #0x0
13aa0622: d04e         	beq	0x13aa06c2 <.text+0x6c2> @ imm = #0x9c
13aa0624: 1c2e         	adds	r6, r5, #0x0
13aa0626: 364c         	adds	r6, #0x4c
13aa0628: 7833         	ldrb	r3, [r6]
13aa062a: 061b         	lsls	r3, r3, #0x18
13aa062c: 0e1b         	lsrs	r3, r3, #0x18
13aa062e: 2b01         	cmp	r3, #0x1
13aa0630: d073         	beq	0x13aa071a <.text+0x71a> @ imm = #0xe6
13aa0632: 78ab         	ldrb	r3, [r5, #0x2]
13aa0634: 061b         	lsls	r3, r3, #0x18
13aa0636: 0e1b         	lsrs	r3, r3, #0x18
13aa0638: 2b02         	cmp	r3, #0x2
13aa063a: d000         	beq	0x13aa063e <.text+0x63e> @ imm = #0x0
13aa063c: e779         	b	0x13aa0532 <.text+0x532> @ imm = #-0x10e
13aa063e: 6838         	ldr	r0, [r7]
13aa0640: f002 f9f6    	bl	0x13aa2a30 <timer_stop> @ imm = #0x23ec
13aa0644: 2800         	cmp	r0, #0x0
13aa0646: d1c5         	bne	0x13aa05d4 <.text+0x5d4> @ imm = #-0x76
13aa0648: 6838         	ldr	r0, [r7]
13aa064a: 494f         	ldr	r1, [pc, #0x13c]        @ 0x13aa0788 <.text+0x788>
13aa064c: 2200         	movs	r2, #0x0
13aa064e: f002 f9f3    	bl	0x13aa2a38 <timer_restart> @ imm = #0x23e6
13aa0652: 2800         	cmp	r0, #0x0
13aa0654: d100         	bne	0x13aa0658 <.text+0x658> @ imm = #0x0
13aa0656: e76c         	b	0x13aa0532 <.text+0x532> @ imm = #-0x128
13aa0658: e7bc         	b	0x13aa05d4 <.text+0x5d4> @ imm = #-0x88
13aa065a: 484b         	ldr	r0, [pc, #0x12c]        @ 0x13aa0788 <.text+0x788>
13aa065c: f001 feca    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x1d94
13aa0660: e767         	b	0x13aa0532 <.text+0x532> @ imm = #-0x132
13aa0662: 78ab         	ldrb	r3, [r5, #0x2]
13aa0664: 061b         	lsls	r3, r3, #0x18
13aa0666: 0e1b         	lsrs	r3, r3, #0x18
13aa0668: 2b02         	cmp	r3, #0x2
13aa066a: d0a5         	beq	0x13aa05b8 <.text+0x5b8> @ imm = #-0xb6
13aa066c: 1c28         	adds	r0, r5, #0x0
13aa066e: f7ff fe73    	bl	0x13aa0358 <fn_13aa0358> @ imm = #-0x31a
13aa0672: 1c28         	adds	r0, r5, #0x0
13aa0674: f7ff fed0    	bl	0x13aa0418 <fn_13aa0418> @ imm = #-0x260
13aa0678: 2400         	movs	r4, #0x0
13aa067a: e005         	b	0x13aa0688 <.text+0x688> @ imm = #0xa
13aa067c: 4842         	ldr	r0, [pc, #0x108]        @ 0x13aa0788 <.text+0x788>
13aa067e: 3401         	adds	r4, #0x1
13aa0680: f001 feb8    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x1d70
13aa0684: 2c13         	cmp	r4, #0x13
13aa0686: d897         	bhi	0x13aa05b8 <.text+0x5b8> @ imm = #-0xd2
13aa0688: 1c28         	adds	r0, r5, #0x0
13aa068a: f7ff fec5    	bl	0x13aa0418 <fn_13aa0418> @ imm = #-0x276
13aa068e: 1e06         	subs	r6, r0, #0x0
13aa0690: d1f4         	bne	0x13aa067c <.text+0x67c> @ imm = #-0x18
13aa0692: 1c2b         	adds	r3, r5, #0x0
13aa0694: 334c         	adds	r3, #0x4c
13aa0696: 701e         	strb	r6, [r3]
13aa0698: 2103         	movs	r1, #0x3
13aa069a: 6f68         	ldr	r0, [r5, #0x74]
13aa069c: 2200         	movs	r2, #0x0
13aa069e: f002 f98f    	bl	0x13aa29c0 <mq_send> @ imm = #0x231e
13aa06a2: 1e06         	subs	r6, r0, #0x0
13aa06a4: d000         	beq	0x13aa06a8 <.text+0x6a8> @ imm = #0x0
13aa06a6: e787         	b	0x13aa05b8 <.text+0x5b8> @ imm = #-0xf2
13aa06a8: 2302         	movs	r3, #0x2
13aa06aa: 70ab         	strb	r3, [r5, #0x2]
13aa06ac: e784         	b	0x13aa05b8 <.text+0x5b8> @ imm = #-0xf8
13aa06ae: 2380         	movs	r3, #0x80
13aa06b0: 01db         	lsls	r3, r3, #0x7
13aa06b2: 4a36         	ldr	r2, [pc, #0xd8]         @ 0x13aa078c <.text+0x78c>
13aa06b4: 1c28         	adds	r0, r5, #0x0
13aa06b6: 6013         	str	r3, [r2]
13aa06b8: f7ff fecc    	bl	0x13aa0454 <fn_13aa0454> @ imm = #-0x268
13aa06bc: 2301         	movs	r3, #0x1
13aa06be: 4698         	mov	r8, r3
13aa06c0: e757         	b	0x13aa0572 <.text+0x572> @ imm = #-0x152
13aa06c2: 234c         	movs	r3, #0x4c
13aa06c4: 195b         	adds	r3, r3, r5
13aa06c6: 469b         	mov	r11, r3
13aa06c8: 781b         	ldrb	r3, [r3]
13aa06ca: 061b         	lsls	r3, r3, #0x18
13aa06cc: 2b00         	cmp	r3, #0x0
13aa06ce: d1b0         	bne	0x13aa0632 <.text+0x632> @ imm = #-0xa0
13aa06d0: 1c2e         	adds	r6, r5, #0x0
13aa06d2: 3684         	adds	r6, #0x84
13aa06d4: 6833         	ldr	r3, [r6]
13aa06d6: 2000         	movs	r0, #0x0
13aa06d8: 2b00         	cmp	r3, #0x0
13aa06da: db33         	blt	0x13aa0744 <.text+0x744> @ imm = #0x66
13aa06dc: 6fab         	ldr	r3, [r5, #0x78]
13aa06de: 2b00         	cmp	r3, #0x0
13aa06e0: db39         	blt	0x13aa0756 <.text+0x756> @ imm = #0x72
13aa06e2: 1c2c         	adds	r4, r5, #0x0
13aa06e4: 3480         	adds	r4, #0x80
13aa06e6: 7823         	ldrb	r3, [r4]
13aa06e8: 061b         	lsls	r3, r3, #0x18
13aa06ea: 2b00         	cmp	r3, #0x0
13aa06ec: d022         	beq	0x13aa0734 <.text+0x734> @ imm = #0x44
13aa06ee: 2800         	cmp	r0, #0x0
13aa06f0: d000         	beq	0x13aa06f4 <.text+0x6f4> @ imm = #0x0
13aa06f2: e76f         	b	0x13aa05d4 <.text+0x5d4> @ imm = #-0x122
13aa06f4: 1c28         	adds	r0, r5, #0x0
13aa06f6: 2101         	movs	r1, #0x1
13aa06f8: f7ff fde2    	bl	0x13aa02c0 <fn_13aa02c0> @ imm = #-0x43c
13aa06fc: 2301         	movs	r3, #0x1
13aa06fe: 465a         	mov	r2, r11
13aa0700: 7013         	strb	r3, [r2]
13aa0702: e796         	b	0x13aa0632 <.text+0x632> @ imm = #-0xd4
13aa0704: 1c28         	adds	r0, r5, #0x0
13aa0706: f7ff fdfd    	bl	0x13aa0304 <fn_13aa0304> @ imm = #-0x406
13aa070a: 2301         	movs	r3, #0x1
13aa070c: 4698         	mov	r8, r3
13aa070e: e730         	b	0x13aa0572 <.text+0x572> @ imm = #-0x1a0
13aa0710: 2380         	movs	r3, #0x80
13aa0712: 015b         	lsls	r3, r3, #0x5
13aa0714: e7cd         	b	0x13aa06b2 <.text+0x6b2> @ imm = #-0x66
13aa0716: 2600         	movs	r6, #0x0
13aa0718: e74e         	b	0x13aa05b8 <.text+0x5b8> @ imm = #-0x164
13aa071a: 1c28         	adds	r0, r5, #0x0
13aa071c: f7ff fd88    	bl	0x13aa0230 <fn_13aa0230> @ imm = #-0x4f0
13aa0720: 1c04         	adds	r4, r0, #0x0
13aa0722: 2800         	cmp	r0, #0x0
13aa0724: d000         	beq	0x13aa0728 <.text+0x728> @ imm = #0x0
13aa0726: e755         	b	0x13aa05d4 <.text+0x5d4> @ imm = #-0x156
13aa0728: 1c28         	adds	r0, r5, #0x0
13aa072a: 2102         	movs	r1, #0x2
13aa072c: f7ff fdc8    	bl	0x13aa02c0 <fn_13aa02c0> @ imm = #-0x470
13aa0730: 7034         	strb	r4, [r6]
13aa0732: e77e         	b	0x13aa0632 <.text+0x632> @ imm = #-0x104
13aa0734: 6fa8         	ldr	r0, [r5, #0x78]
13aa0736: f002 f983    	bl	0x13aa2a40 <thread_continue> @ imm = #0x2306
13aa073a: 2800         	cmp	r0, #0x0
13aa073c: d1d7         	bne	0x13aa06ee <.text+0x6ee> @ imm = #-0x52
13aa073e: 2301         	movs	r3, #0x1
13aa0740: 7023         	strb	r3, [r4]
13aa0742: e7d7         	b	0x13aa06f4 <.text+0x6f4> @ imm = #-0x52
13aa0744: 1c28         	adds	r0, r5, #0x0
13aa0746: 3088         	adds	r0, #0x88
13aa0748: 2101         	movs	r1, #0x1
13aa074a: f002 f935    	bl	0x13aa29b8 <mq_create> @ imm = #0x226a
13aa074e: 6030         	str	r0, [r6]
13aa0750: 2800         	cmp	r0, #0x0
13aa0752: dac3         	bge	0x13aa06dc <.text+0x6dc> @ imm = #-0x7a
13aa0754: e7cb         	b	0x13aa06ee <.text+0x6ee> @ imm = #-0x6a
13aa0756: 4e0e         	ldr	r6, [pc, #0x38]         @ 0x13aa0790 <.text+0x790>
13aa0758: 2301         	movs	r3, #0x1
13aa075a: 6033         	str	r3, [r6]
13aa075c: 233d         	movs	r3, #0x3d
13aa075e: 9300         	str	r3, [sp]
13aa0760: 2380         	movs	r3, #0x80
13aa0762: 480c         	ldr	r0, [pc, #0x30]         @ 0x13aa0794 <.text+0x794>
13aa0764: 1c29         	adds	r1, r5, #0x0
13aa0766: 4a0c         	ldr	r2, [pc, #0x30]         @ 0x13aa0798 <.text+0x798>
13aa0768: 011b         	lsls	r3, r3, #0x4
13aa076a: 9401         	str	r4, [sp, #0x4]
13aa076c: f002 f96c    	bl	0x13aa2a48 <thread_create> @ imm = #0x22d8
13aa0770: 67a8         	str	r0, [r5, #0x78]
13aa0772: 2800         	cmp	r0, #0x0
13aa0774: dab5         	bge	0x13aa06e2 <.text+0x6e2> @ imm = #-0x96
13aa0776: 6034         	str	r4, [r6]
13aa0778: e7b9         	b	0x13aa06ee <.text+0x6ee> @ imm = #-0x8e
13aa077a: 0000         	movs	r0, r0
13aa077c: 13aa         	asrs	r2, r5, #0xe
13aa077e: 2aec         	cmp	r2, #0xec
13aa0780: 13aa         	asrs	r2, r5, #0xe
13aa0782: 40ec         	lsrs	r4, r5
13aa0784: 13aa         	asrs	r2, r5, #0xe
13aa0786: 40f0         	lsrs	r0, r6
13aa0788: 000f         	movs	r7, r1
13aa078a: 4240         	rsbs	r0, r0, #0
13aa078c: 13ab         	asrs	r3, r5, #0xe
13aa078e: 0140         	lsls	r0, r0, #0x5
13aa0790: 13aa         	asrs	r2, r5, #0xe
13aa0792: 30dc         	adds	r0, #0xdc
13aa0794: 13aa         	asrs	r2, r5, #0xe
13aa0796: 00a1         	lsls	r1, r4, #0x2
13aa0798: 13aa         	asrs	r2, r5, #0xe
13aa079a: 38e0         	subs	r0, #0xe0
13aa079c: b5f0         	push	{r4, r5, r6, r7, lr}
13aa079e: 465f         	mov	r7, r11
13aa07a0: 4656         	mov	r6, r10
13aa07a2: 464d         	mov	r5, r9
13aa07a4: 4644         	mov	r4, r8
13aa07a6: b4f0         	push	{r4, r5, r6, r7}
13aa07a8: b0c4         	sub	sp, #0x110
13aa07aa: 49bd         	ldr	r1, [pc, #0x2f4]        @ 0x13aa0aa0 <.text+0xaa0>
13aa07ac: 48bd         	ldr	r0, [pc, #0x2f4]        @ 0x13aa0aa4 <.text+0xaa4>
13aa07ae: f001 fadb    	bl	0x13aa1d68 <fn_13aa1d68> @ imm = #0x15b6
13aa07b2: 48bd         	ldr	r0, [pc, #0x2f4]        @ 0x13aa0aa8 <.text+0xaa8>
13aa07b4: f7ff fc48    	bl	0x13aa0048 <fn_13aa0048> @ imm = #-0x770
13aa07b8: 4bbc         	ldr	r3, [pc, #0x2f0]        @ 0x13aa0aac <.text+0xaac>
13aa07ba: 6018         	str	r0, [r3]
13aa07bc: 2800         	cmp	r0, #0x0
13aa07be: da00         	bge	0x13aa07c2 <.text+0x7c2> @ imm = #0x0
13aa07c0: e073         	b	0x13aa08aa <.text+0x8aa> @ imm = #0xe6
13aa07c2: 48bb         	ldr	r0, [pc, #0x2ec]        @ 0x13aa0ab0 <.text+0xab0>
13aa07c4: f7ff fc40    	bl	0x13aa0048 <fn_13aa0048> @ imm = #-0x780
13aa07c8: 4bba         	ldr	r3, [pc, #0x2e8]        @ 0x13aa0ab4 <.text+0xab4>
13aa07ca: 6018         	str	r0, [r3]
13aa07cc: 2800         	cmp	r0, #0x0
13aa07ce: db6c         	blt	0x13aa08aa <.text+0x8aa> @ imm = #0xd8
13aa07d0: a804         	add	r0, sp, #0x10
13aa07d2: 2140         	movs	r1, #0x40
13aa07d4: f002 f8f0    	bl	0x13aa29b8 <mq_create> @ imm = #0x21e0
13aa07d8: 1c05         	adds	r5, r0, #0x0
13aa07da: 4683         	mov	r11, r0
13aa07dc: 2800         	cmp	r0, #0x0
13aa07de: db28         	blt	0x13aa0832 <.text+0x832> @ imm = #0x50
13aa07e0: 1c29         	adds	r1, r5, #0x0
13aa07e2: 48b5         	ldr	r0, [pc, #0x2d4]        @ 0x13aa0ab8 <.text+0xab8>
13aa07e4: f002 f934    	bl	0x13aa2a50 <register_device> @ imm = #0x2268
13aa07e8: 1e05         	subs	r5, r0, #0x0
13aa07ea: d122         	bne	0x13aa0832 <.text+0x832> @ imm = #0x44
13aa07ec: 4658         	mov	r0, r11
13aa07ee: a903         	add	r1, sp, #0xc
13aa07f0: 2200         	movs	r2, #0x0
13aa07f2: f002 f8ed    	bl	0x13aa29d0 <mq_recv> @ imm = #0x21da
13aa07f6: 1e05         	subs	r5, r0, #0x0
13aa07f8: d11b         	bne	0x13aa0832 <.text+0x832> @ imm = #0x36
13aa07fa: 4fb0         	ldr	r7, [pc, #0x2c0]        @ 0x13aa0abc <.text+0xabc>
13aa07fc: 1c3a         	adds	r2, r7, #0x0
13aa07fe: 3298         	adds	r2, #0x98
13aa0800: 6813         	ldr	r3, [r2]
13aa0802: 3301         	adds	r3, #0x1
13aa0804: d027         	beq	0x13aa0856 <.text+0x856> @ imm = #0x4e
13aa0806: 9a03         	ldr	r2, [sp, #0xc]
13aa0808: 6813         	ldr	r3, [r2]
13aa080a: 4690         	mov	r8, r2
13aa080c: 2b02         	cmp	r3, #0x2
13aa080e: d02f         	beq	0x13aa0870 <.text+0x870> @ imm = #0x5e
13aa0810: 2b02         	cmp	r3, #0x2
13aa0812: d839         	bhi	0x13aa0888 <.text+0x888> @ imm = #0x72
13aa0814: 2b01         	cmp	r3, #0x1
13aa0816: d06c         	beq	0x13aa08f2 <.text+0x8f2> @ imm = #0xd8
13aa0818: 2504         	movs	r5, #0x4
13aa081a: 426d         	rsbs	r5, r5, #0
13aa081c: 4640         	mov	r0, r8
13aa081e: 1c29         	adds	r1, r5, #0x0
13aa0820: f002 f8fe    	bl	0x13aa2a20 <resource_reply> @ imm = #0x21fc
13aa0824: 4658         	mov	r0, r11
13aa0826: a903         	add	r1, sp, #0xc
13aa0828: 2200         	movs	r2, #0x0
13aa082a: f002 f8d1    	bl	0x13aa29d0 <mq_recv> @ imm = #0x21a2
13aa082e: 1e05         	subs	r5, r0, #0x0
13aa0830: d0e3         	beq	0x13aa07fa <.text+0x7fa> @ imm = #-0x3a
13aa0832: 4ca2         	ldr	r4, [pc, #0x288]        @ 0x13aa0abc <.text+0xabc>
13aa0834: 2104         	movs	r1, #0x4
13aa0836: 6f60         	ldr	r0, [r4, #0x74]
13aa0838: 2200         	movs	r2, #0x0
13aa083a: f002 f8c1    	bl	0x13aa29c0 <mq_send> @ imm = #0x2182
13aa083e: 2800         	cmp	r0, #0x0
13aa0840: d03c         	beq	0x13aa08bc <.text+0x8bc> @ imm = #0x78
13aa0842: 1c28         	adds	r0, r5, #0x0
13aa0844: b044         	add	sp, #0x110
13aa0846: bc78         	pop	{r3, r4, r5, r6}
13aa0848: 4698         	mov	r8, r3
13aa084a: 46a1         	mov	r9, r4
13aa084c: 46aa         	mov	r10, r5
13aa084e: 46b3         	mov	r11, r6
13aa0850: bcf0         	pop	{r4, r5, r6, r7}
13aa0852: bc02         	pop	{r1}
13aa0854: 4708         	bx	r1
13aa0856: 1c14         	adds	r4, r2, #0x0
13aa0858: 20fa         	movs	r0, #0xfa
13aa085a: 0080         	lsls	r0, r0, #0x2
13aa085c: f001 fdca    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x1b94
13aa0860: 6823         	ldr	r3, [r4]
13aa0862: 3301         	adds	r3, #0x1
13aa0864: d0f8         	beq	0x13aa0858 <.text+0x858> @ imm = #-0x10
13aa0866: 9a03         	ldr	r2, [sp, #0xc]
13aa0868: 6813         	ldr	r3, [r2]
13aa086a: 4690         	mov	r8, r2
13aa086c: 2b02         	cmp	r3, #0x2
13aa086e: d1cf         	bne	0x13aa0810 <.text+0x810> @ imm = #-0x62
13aa0870: 6894         	ldr	r4, [r2, #0x8]
13aa0872: 7823         	ldrb	r3, [r4]
13aa0874: 061b         	lsls	r3, r3, #0x18
13aa0876: 2000         	movs	r0, #0x0
13aa0878: 2b00         	cmp	r3, #0x0
13aa087a: d124         	bne	0x13aa08c6 <.text+0x8c6> @ imm = #0x48
13aa087c: 200a         	movs	r0, #0xa
13aa087e: 4240         	rsbs	r0, r0, #0
13aa0880: 1c05         	adds	r5, r0, #0x0
13aa0882: 4640         	mov	r0, r8
13aa0884: 1c29         	adds	r1, r5, #0x0
13aa0886: e7cb         	b	0x13aa0820 <.text+0x820> @ imm = #-0x6a
13aa0888: 2b07         	cmp	r3, #0x7
13aa088a: d1c5         	bne	0x13aa0818 <.text+0x818> @ imm = #-0x76
13aa088c: 1c15         	adds	r5, r2, #0x0
13aa088e: 68d3         	ldr	r3, [r2, #0xc]
13aa0890: 6896         	ldr	r6, [r2, #0x8]
13aa0892: 4a8b         	ldr	r2, [pc, #0x22c]        @ 0x13aa0ac0 <.text+0xac0>
13aa0894: 2404         	movs	r4, #0x4
13aa0896: 189b         	adds	r3, r3, r2
13aa0898: 4264         	rsbs	r4, r4, #0
13aa089a: 350c         	adds	r5, #0xc
13aa089c: 2b09         	cmp	r3, #0x9
13aa089e: d900         	bls	0x13aa08a2 <.text+0x8a2> @ imm = #0x0
13aa08a0: e09f         	b	0x13aa09e2 <.text+0x9e2> @ imm = #0x13e
13aa08a2: 4a88         	ldr	r2, [pc, #0x220]        @ 0x13aa0ac4 <.text+0xac4>
13aa08a4: 009b         	lsls	r3, r3, #0x2
13aa08a6: 589b         	ldr	r3, [r3, r2]
13aa08a8: 469f         	mov	pc, r3
13aa08aa: 4c84         	ldr	r4, [pc, #0x210]        @ 0x13aa0abc <.text+0xabc>
13aa08ac: 1c05         	adds	r5, r0, #0x0
13aa08ae: 2104         	movs	r1, #0x4
13aa08b0: 6f60         	ldr	r0, [r4, #0x74]
13aa08b2: 2200         	movs	r2, #0x0
13aa08b4: f002 f884    	bl	0x13aa29c0 <mq_send> @ imm = #0x2108
13aa08b8: 2800         	cmp	r0, #0x0
13aa08ba: d1c2         	bne	0x13aa0842 <.text+0x842> @ imm = #-0x7c
13aa08bc: 6f20         	ldr	r0, [r4, #0x70]
13aa08be: 2100         	movs	r1, #0x0
13aa08c0: f002 f8a2    	bl	0x13aa2a08 <thread_join> @ imm = #0x2144
13aa08c4: e7bd         	b	0x13aa0842 <.text+0x842> @ imm = #-0x86
13aa08c6: 7020         	strb	r0, [r4]
13aa08c8: 2140         	movs	r1, #0x40
13aa08ca: 2000         	movs	r0, #0x0
13aa08cc: f002 f8c4    	bl	0x13aa2a58 <thread_set_prio> @ imm = #0x2188
13aa08d0: 2800         	cmp	r0, #0x0
13aa08d2: d1d5         	bne	0x13aa0880 <.text+0x880> @ imm = #-0x56
13aa08d4: 6863         	ldr	r3, [r4, #0x4]
13aa08d6: 2b00         	cmp	r3, #0x0
13aa08d8: db04         	blt	0x13aa08e4 <.text+0x8e4> @ imm = #0x8
13aa08da: 6860         	ldr	r0, [r4, #0x4]
13aa08dc: f002 f8c0    	bl	0x13aa2a60 <ios_close> @ imm = #0x2180
13aa08e0: 2800         	cmp	r0, #0x0
13aa08e2: d1cd         	bne	0x13aa0880 <.text+0x880> @ imm = #-0x66
13aa08e4: 2301         	movs	r3, #0x1
13aa08e6: 425b         	rsbs	r3, r3, #0
13aa08e8: 6063         	str	r3, [r4, #0x4]
13aa08ea: 1c05         	adds	r5, r0, #0x0
13aa08ec: 2300         	movs	r3, #0x0
13aa08ee: 70a3         	strb	r3, [r4, #0x2]
13aa08f0: e7c7         	b	0x13aa0882 <.text+0x882> @ imm = #-0x72
13aa08f2: 320c         	adds	r2, #0xc
13aa08f4: 2401         	movs	r4, #0x1
13aa08f6: 4264         	rsbs	r4, r4, #0
13aa08f8: 9202         	str	r2, [sp, #0x8]
13aa08fa: 1c38         	adds	r0, r7, #0x0
13aa08fc: 2200         	movs	r2, #0x0
13aa08fe: 4692         	mov	r10, r2
13aa0900: 707a         	strb	r2, [r7, #0x1]
13aa0902: 2100         	movs	r1, #0x0
13aa0904: 70bb         	strb	r3, [r7, #0x2]
13aa0906: 2224         	movs	r2, #0x24
13aa0908: 607c         	str	r4, [r7, #0x4]
13aa090a: 3010         	adds	r0, #0x10
13aa090c: f001 fcd8    	bl	0x13aa22c0 <fn_13aa22c0> @ imm = #0x19b0
13aa0910: 1c38         	adds	r0, r7, #0x0
13aa0912: 2100         	movs	r1, #0x0
13aa0914: 220c         	movs	r2, #0xc
13aa0916: 3034         	adds	r0, #0x34
13aa0918: f001 fcd2    	bl	0x13aa22c0 <fn_13aa22c0> @ imm = #0x19a4
13aa091c: 1c38         	adds	r0, r7, #0x0
13aa091e: 2100         	movs	r1, #0x0
13aa0920: 220c         	movs	r2, #0xc
13aa0922: 3040         	adds	r0, #0x40
13aa0924: f001 fccc    	bl	0x13aa22c0 <fn_13aa22c0> @ imm = #0x1998
13aa0928: 1c3b         	adds	r3, r7, #0x0
13aa092a: 334c         	adds	r3, #0x4c
13aa092c: 4652         	mov	r2, r10
13aa092e: 1c38         	adds	r0, r7, #0x0
13aa0930: 701a         	strb	r2, [r3]
13aa0932: 2100         	movs	r1, #0x0
13aa0934: 2220         	movs	r2, #0x20
13aa0936: 3050         	adds	r0, #0x50
13aa0938: f001 fcc2    	bl	0x13aa22c0 <fn_13aa22c0> @ imm = #0x1984
13aa093c: 1c3b         	adds	r3, r7, #0x0
13aa093e: 3380         	adds	r3, #0x80
13aa0940: 4652         	mov	r2, r10
13aa0942: 673c         	str	r4, [r7, #0x70]
13aa0944: 677c         	str	r4, [r7, #0x74]
13aa0946: 67bc         	str	r4, [r7, #0x78]
13aa0948: 701a         	strb	r2, [r3]
13aa094a: 3304         	adds	r3, #0x4
13aa094c: 601c         	str	r4, [r3]
13aa094e: 2398         	movs	r3, #0x98
13aa0950: 19db         	adds	r3, r3, r7
13aa0952: 601c         	str	r4, [r3]
13aa0954: 4699         	mov	r9, r3
13aa0956: 233f         	movs	r3, #0x3f
13aa0958: 9300         	str	r3, [sp]
13aa095a: 4652         	mov	r2, r10
13aa095c: 2380         	movs	r3, #0x80
13aa095e: 9201         	str	r2, [sp, #0x4]
13aa0960: 011b         	lsls	r3, r3, #0x4
13aa0962: 4859         	ldr	r0, [pc, #0x164]        @ 0x13aa0ac8 <.text+0xac8>
13aa0964: 1c39         	adds	r1, r7, #0x0
13aa0966: 4a59         	ldr	r2, [pc, #0x164]        @ 0x13aa0acc <.text+0xacc>
13aa0968: f002 f86e    	bl	0x13aa2a48 <thread_create> @ imm = #0x20dc
13aa096c: 6738         	str	r0, [r7, #0x70]
13aa096e: 6f3b         	ldr	r3, [r7, #0x70]
13aa0970: 2b00         	cmp	r3, #0x0
13aa0972: da00         	bge	0x13aa0976 <.text+0x976> @ imm = #0x0
13aa0974: e15e         	b	0x13aa0c34 <.text+0xc34> @ imm = #0x2bc
13aa0976: 6f38         	ldr	r0, [r7, #0x70]
13aa0978: f002 f862    	bl	0x13aa2a40 <thread_continue> @ imm = #0x20c4
13aa097c: 2800         	cmp	r0, #0x0
13aa097e: d000         	beq	0x13aa0982 <.text+0x982> @ imm = #0x0
13aa0980: e74c         	b	0x13aa081c <.text+0x81c> @ imm = #-0x168
13aa0982: 464a         	mov	r2, r9
13aa0984: 6813         	ldr	r3, [r2]
13aa0986: 3301         	adds	r3, #0x1
13aa0988: d100         	bne	0x13aa098c <.text+0x98c> @ imm = #0x0
13aa098a: e157         	b	0x13aa0c3c <.text+0xc3c> @ imm = #0x2ae
13aa098c: 9a02         	ldr	r2, [sp, #0x8]
13aa098e: 6893         	ldr	r3, [r2, #0x8]
13aa0990: 2b09         	cmp	r3, #0x9
13aa0992: d100         	bne	0x13aa0996 <.text+0x996> @ imm = #0x0
13aa0994: e15d         	b	0x13aa0c52 <.text+0xc52> @ imm = #0x2ba
13aa0996: 2501         	movs	r5, #0x1
13aa0998: 426d         	rsbs	r5, r5, #0
13aa099a: e73f         	b	0x13aa081c <.text+0x81c> @ imm = #-0x182
13aa099c: 686b         	ldr	r3, [r5, #0x4]
13aa099e: 2b01         	cmp	r3, #0x1
13aa09a0: d11f         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #0x3e
13aa09a2: 68ab         	ldr	r3, [r5, #0x8]
13aa09a4: 2b00         	cmp	r3, #0x0
13aa09a6: d11c         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #0x38
13aa09a8: 68ea         	ldr	r2, [r5, #0xc]
13aa09aa: 6813         	ldr	r3, [r2]
13aa09ac: 2b00         	cmp	r3, #0x0
13aa09ae: d018         	beq	0x13aa09e2 <.text+0x9e2> @ imm = #0x30
13aa09b0: 6853         	ldr	r3, [r2, #0x4]
13aa09b2: 2b06         	cmp	r3, #0x6
13aa09b4: d115         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #0x2a
13aa09b6: 7873         	ldrb	r3, [r6, #0x1]
13aa09b8: 061b         	lsls	r3, r3, #0x18
13aa09ba: 2b00         	cmp	r3, #0x0
13aa09bc: d100         	bne	0x13aa09c0 <.text+0x9c0> @ imm = #0x0
13aa09be: e1a0         	b	0x13aa0d02 <.text+0xd02> @ imm = #0x340
13aa09c0: 4c3a         	ldr	r4, [pc, #0xe8]         @ 0x13aa0aac <.text+0xaac>
13aa09c2: 6820         	ldr	r0, [r4]
13aa09c4: f7ff fb5a    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x94c
13aa09c8: 68eb         	ldr	r3, [r5, #0xc]
13aa09ca: 1c30         	adds	r0, r6, #0x0
13aa09cc: 309c         	adds	r0, #0x9c
13aa09ce: 6819         	ldr	r1, [r3]
13aa09d0: f000 fb2c    	bl	0x13aa102c <fn_13aa102c> @ imm = #0x658
13aa09d4: 2800         	cmp	r0, #0x0
13aa09d6: da21         	bge	0x13aa0a1c <.text+0xa1c> @ imm = #0x42
13aa09d8: 6820         	ldr	r0, [r4]
13aa09da: f7ff fb59    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x94e
13aa09de: 2415         	movs	r4, #0x15
13aa09e0: 4264         	rsbs	r4, r4, #0
13aa09e2: 4640         	mov	r0, r8
13aa09e4: 1c21         	adds	r1, r4, #0x0
13aa09e6: f002 f81b    	bl	0x13aa2a20 <resource_reply> @ imm = #0x2036
13aa09ea: e71b         	b	0x13aa0824 <.text+0x824> @ imm = #-0x1ca
13aa09ec: 686b         	ldr	r3, [r5, #0x4]
13aa09ee: 2b00         	cmp	r3, #0x0
13aa09f0: d1f7         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #-0x12
13aa09f2: 68ab         	ldr	r3, [r5, #0x8]
13aa09f4: 2b01         	cmp	r3, #0x1
13aa09f6: d1f4         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #-0x18
13aa09f8: 68ea         	ldr	r2, [r5, #0xc]
13aa09fa: 6813         	ldr	r3, [r2]
13aa09fc: 2b00         	cmp	r3, #0x0
13aa09fe: d0f0         	beq	0x13aa09e2 <.text+0x9e2> @ imm = #-0x20
13aa0a00: 6853         	ldr	r3, [r2, #0x4]
13aa0a02: 2b0c         	cmp	r3, #0xc
13aa0a04: d1ed         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #-0x26
13aa0a06: 4c29         	ldr	r4, [pc, #0xa4]         @ 0x13aa0aac <.text+0xaac>
13aa0a08: 6820         	ldr	r0, [r4]
13aa0a0a: f7ff fb37    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0x992
13aa0a0e: 68eb         	ldr	r3, [r5, #0xc]
13aa0a10: 1c31         	adds	r1, r6, #0x0
13aa0a12: 6818         	ldr	r0, [r3]
13aa0a14: 3140         	adds	r1, #0x40
13aa0a16: 220c         	movs	r2, #0xc
13aa0a18: f001 ffe6    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x1fcc
13aa0a1c: 6820         	ldr	r0, [r4]
13aa0a1e: f7ff fb37    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0x992
13aa0a22: 2400         	movs	r4, #0x0
13aa0a24: 4640         	mov	r0, r8
13aa0a26: 1c21         	adds	r1, r4, #0x0
13aa0a28: e7dd         	b	0x13aa09e6 <.text+0x9e6> @ imm = #-0x46
13aa0a2a: 686b         	ldr	r3, [r5, #0x4]
13aa0a2c: 2b01         	cmp	r3, #0x1
13aa0a2e: d1d8         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #-0x50
13aa0a30: 68ab         	ldr	r3, [r5, #0x8]
13aa0a32: 2b00         	cmp	r3, #0x0
13aa0a34: d1d5         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #-0x56
13aa0a36: 68eb         	ldr	r3, [r5, #0xc]
13aa0a38: 6819         	ldr	r1, [r3]
13aa0a3a: 2900         	cmp	r1, #0x0
13aa0a3c: d0d1         	beq	0x13aa09e2 <.text+0x9e2> @ imm = #-0x5e
13aa0a3e: 685b         	ldr	r3, [r3, #0x4]
13aa0a40: 2b0c         	cmp	r3, #0xc
13aa0a42: d1ce         	bne	0x13aa09e2 <.text+0x9e2> @ imm = #-0x64
13aa0a44: 7873         	ldrb	r3, [r6, #0x1]
13aa0a46: 061b         	lsls	r3, r3, #0x18
13aa0a48: 0e1c         	lsrs	r4, r3, #0x18
13aa0a4a: 2c01         	cmp	r4, #0x1
13aa0a4c: d000         	beq	0x13aa0a50 <.text+0xa50> @ imm = #0x0
13aa0a4e: e158         	b	0x13aa0d02 <.text+0xd02> @ imm = #0x2b0
13aa0a50: 6808         	ldr	r0, [r1]
13aa0a52: 6b73         	ldr	r3, [r6, #0x34]
13aa0a54: 1c37         	adds	r7, r6, #0x0
13aa0a56: 3734         	adds	r7, #0x34
13aa0a58: 4298         	cmp	r0, r3
13aa0a5a: d000         	beq	0x13aa0a5e <.text+0xa5e> @ imm = #0x0
13aa0a5c: e14c         	b	0x13aa0cf8 <.text+0xcf8> @ imm = #0x298
13aa0a5e: 684a         	ldr	r2, [r1, #0x4]
13aa0a60: 1c13         	adds	r3, r2, #0x0
13aa0a62: 4383         	bics	r3, r0
13aa0a64: d000         	beq	0x13aa0a68 <.text+0xa68> @ imm = #0x0
13aa0a66: e147         	b	0x13aa0cf8 <.text+0xcf8> @ imm = #0x28e
13aa0a68: 7acb         	ldrb	r3, [r1, #0xb]
13aa0a6a: 2b00         	cmp	r3, #0x0
13aa0a6c: d100         	bne	0x13aa0a70 <.text+0xa70> @ imm = #0x0
13aa0a6e: e126         	b	0x13aa0cbe <.text+0xcbe> @ imm = #0x24c
13aa0a70: 0983         	lsrs	r3, r0, #0x6
13aa0a72: 4223         	tst	r3, r4
13aa0a74: d100         	bne	0x13aa0a78 <.text+0xa78> @ imm = #0x0
13aa0a76: e13f         	b	0x13aa0cf8 <.text+0xcf8> @ imm = #0x27e
13aa0a78: 0993         	lsrs	r3, r2, #0x6
13aa0a7a: 4223         	tst	r3, r4
13aa0a7c: d100         	bne	0x13aa0a80 <.text+0xa80> @ imm = #0x0
13aa0a7e: e13b         	b	0x13aa0cf8 <.text+0xcf8> @ imm = #0x276
13aa0a80: 4c0a         	ldr	r4, [pc, #0x28]         @ 0x13aa0aac <.text+0xaac>
13aa0a82: 6820         	ldr	r0, [r4]
13aa0a84: f7ff fafa    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0xa0c
13aa0a88: 68eb         	ldr	r3, [r5, #0xc]
13aa0a8a: 1c30         	adds	r0, r6, #0x0
13aa0a8c: 6819         	ldr	r1, [r3]
13aa0a8e: 3040         	adds	r0, #0x40
13aa0a90: e7c1         	b	0x13aa0a16 <.text+0xa16> @ imm = #-0x7e
13aa0a92: 7873         	ldrb	r3, [r6, #0x1]
13aa0a94: 061b         	lsls	r3, r3, #0x18
13aa0a96: 682d         	ldr	r5, [r5]
13aa0a98: 2b00         	cmp	r3, #0x0
13aa0a9a: d123         	bne	0x13aa0ae4 <.text+0xae4> @ imm = #0x46
13aa0a9c: 2400         	movs	r4, #0x0
13aa0a9e: e01a         	b	0x13aa0ad6 <.text+0xad6> @ imm = #0x34
13aa0aa0: 13aa         	asrs	r2, r5, #0xe
13aa0aa2: 2a98         	cmp	r2, #0x98
13aa0aa4: 13aa         	asrs	r2, r5, #0xe
13aa0aa6: 2afc         	cmp	r2, #0xfc
13aa0aa8: 13aa         	asrs	r2, r5, #0xe
13aa0aaa: 40e0         	lsrs	r0, r4
13aa0aac: 13aa         	asrs	r2, r5, #0xe
13aa0aae: 40e4         	lsrs	r4, r4
13aa0ab0: 13aa         	asrs	r2, r5, #0xe
13aa0ab2: 40e8         	lsrs	r0, r5
13aa0ab4: 13aa         	asrs	r2, r5, #0xe
13aa0ab6: 40ec         	lsrs	r4, r5
13aa0ab8: 13aa         	asrs	r2, r5, #0xe
13aa0aba: 2b00         	cmp	r3, #0x0
13aa0abc: 13aa         	asrs	r2, r5, #0xe
13aa0abe: 3000         	adds	r0, #0x0
13aa0ac0: fffd ffff    	<unknown>
13aa0ac4: 13aa         	asrs	r2, r5, #0xe
13aa0ac6: 2ac4         	cmp	r2, #0xc4
13aa0ac8: 13aa         	asrs	r2, r5, #0xe
13aa0aca: 04e9         	lsls	r1, r5, #0x13
13aa0acc: 13aa         	asrs	r2, r5, #0xe
13aa0ace: 40e0         	lsrs	r0, r4
13aa0ad0: 3401         	adds	r4, #0x1
13aa0ad2: 2c63         	cmp	r4, #0x63
13aa0ad4: d806         	bhi	0x13aa0ae4 <.text+0xae4> @ imm = #0xc
13aa0ad6: 48aa         	ldr	r0, [pc, #0x2a8]        @ 0x13aa0d80 <.text+0xd80>
13aa0ad8: f001 fc8c    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x1918
13aa0adc: 7873         	ldrb	r3, [r6, #0x1]
13aa0ade: 061b         	lsls	r3, r3, #0x18
13aa0ae0: 2b00         	cmp	r3, #0x0
13aa0ae2: d0f5         	beq	0x13aa0ad0 <.text+0xad0> @ imm = #-0x16
13aa0ae4: 4ba7         	ldr	r3, [pc, #0x29c]        @ 0x13aa0d84 <.text+0xd84>
13aa0ae6: 6818         	ldr	r0, [r3]
13aa0ae8: f7ff fac8    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0xa70
13aa0aec: 4ba6         	ldr	r3, [pc, #0x298]        @ 0x13aa0d88 <.text+0xd88>
13aa0aee: 4642         	mov	r2, r8
13aa0af0: 601a         	str	r2, [r3]
13aa0af2: 4ba6         	ldr	r3, [pc, #0x298]        @ 0x13aa0d8c <.text+0xd8c>
13aa0af4: 6f70         	ldr	r0, [r6, #0x74]
13aa0af6: 429d         	cmp	r5, r3
13aa0af8: d100         	bne	0x13aa0afc <.text+0xafc> @ imm = #0x0
13aa0afa: e0a8         	b	0x13aa0c4e <.text+0xc4e> @ imm = #0x150
13aa0afc: 2102         	movs	r1, #0x2
13aa0afe: 2200         	movs	r2, #0x0
13aa0b00: f001 ff5e    	bl	0x13aa29c0 <mq_send> @ imm = #0x1ebc
13aa0b04: 4b9f         	ldr	r3, [pc, #0x27c]        @ 0x13aa0d84 <.text+0xd84>
13aa0b06: 1c04         	adds	r4, r0, #0x0
13aa0b08: 6818         	ldr	r0, [r3]
13aa0b0a: f7ff fac1    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0xa7e
13aa0b0e: 2c00         	cmp	r4, #0x0
13aa0b10: db00         	blt	0x13aa0b14 <.text+0xb14> @ imm = #0x0
13aa0b12: e66b         	b	0x13aa07ec <.text+0x7ec> @ imm = #-0x32a
13aa0b14: 4640         	mov	r0, r8
13aa0b16: 1c21         	adds	r1, r4, #0x0
13aa0b18: e765         	b	0x13aa09e6 <.text+0x9e6> @ imm = #-0x136
13aa0b1a: 686b         	ldr	r3, [r5, #0x4]
13aa0b1c: 2b01         	cmp	r3, #0x1
13aa0b1e: d000         	beq	0x13aa0b22 <.text+0xb22> @ imm = #0x0
13aa0b20: e75f         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x142
13aa0b22: 68ab         	ldr	r3, [r5, #0x8]
13aa0b24: 2b00         	cmp	r3, #0x0
13aa0b26: d000         	beq	0x13aa0b2a <.text+0xb2a> @ imm = #0x0
13aa0b28: e75b         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x14a
13aa0b2a: 68eb         	ldr	r3, [r5, #0xc]
13aa0b2c: 681d         	ldr	r5, [r3]
13aa0b2e: 2d00         	cmp	r5, #0x0
13aa0b30: d100         	bne	0x13aa0b34 <.text+0xb34> @ imm = #0x0
13aa0b32: e756         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x154
13aa0b34: 685b         	ldr	r3, [r3, #0x4]
13aa0b36: 2b28         	cmp	r3, #0x28
13aa0b38: d000         	beq	0x13aa0b3c <.text+0xb3c> @ imm = #0x0
13aa0b3a: e752         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x15c
13aa0b3c: 1c33         	adds	r3, r6, #0x0
13aa0b3e: 334c         	adds	r3, #0x4c
13aa0b40: 781b         	ldrb	r3, [r3]
13aa0b42: 061b         	lsls	r3, r3, #0x18
13aa0b44: 0e1b         	lsrs	r3, r3, #0x18
13aa0b46: 2b01         	cmp	r3, #0x1
13aa0b48: d000         	beq	0x13aa0b4c <.text+0xb4c> @ imm = #0x0
13aa0b4a: e0d7         	b	0x13aa0cfc <.text+0xcfc> @ imm = #0x1ae
13aa0b4c: 8aeb         	ldrh	r3, [r5, #0x16]
13aa0b4e: 3b0e         	subs	r3, #0xe
13aa0b50: 041b         	lsls	r3, r3, #0x10
13aa0b52: 4a8f         	ldr	r2, [pc, #0x23c]        @ 0x13aa0d90 <.text+0xd90>
13aa0b54: 0c1b         	lsrs	r3, r3, #0x10
13aa0b56: 4293         	cmp	r3, r2
13aa0b58: d800         	bhi	0x13aa0b5c <.text+0xb5c> @ imm = #0x0
13aa0b5a: e0d4         	b	0x13aa0d06 <.text+0xd06> @ imm = #0x1a8
13aa0b5c: 6af3         	ldr	r3, [r6, #0x2c]
13aa0b5e: 3301         	adds	r3, #0x1
13aa0b60: 62f3         	str	r3, [r6, #0x2c]
13aa0b62: 2417         	movs	r4, #0x17
13aa0b64: e73c         	b	0x13aa09e0 <.text+0x9e0> @ imm = #-0x188
13aa0b66: 686b         	ldr	r3, [r5, #0x4]
13aa0b68: 2b00         	cmp	r3, #0x0
13aa0b6a: d000         	beq	0x13aa0b6e <.text+0xb6e> @ imm = #0x0
13aa0b6c: e739         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x18e
13aa0b6e: 68ab         	ldr	r3, [r5, #0x8]
13aa0b70: 2b01         	cmp	r3, #0x1
13aa0b72: d000         	beq	0x13aa0b76 <.text+0xb76> @ imm = #0x0
13aa0b74: e735         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x196
13aa0b76: 68eb         	ldr	r3, [r5, #0xc]
13aa0b78: 6818         	ldr	r0, [r3]
13aa0b7a: 2800         	cmp	r0, #0x0
13aa0b7c: d100         	bne	0x13aa0b80 <.text+0xb80> @ imm = #0x0
13aa0b7e: e730         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x1a0
13aa0b80: 685b         	ldr	r3, [r3, #0x4]
13aa0b82: 2b24         	cmp	r3, #0x24
13aa0b84: d000         	beq	0x13aa0b88 <.text+0xb88> @ imm = #0x0
13aa0b86: e72c         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x1a8
13aa0b88: 1c31         	adds	r1, r6, #0x0
13aa0b8a: 3110         	adds	r1, #0x10
13aa0b8c: 2224         	movs	r2, #0x24
13aa0b8e: f001 ff2b    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x1e56
13aa0b92: e746         	b	0x13aa0a22 <.text+0xa22> @ imm = #-0x174
13aa0b94: 686b         	ldr	r3, [r5, #0x4]
13aa0b96: 2b00         	cmp	r3, #0x0
13aa0b98: d000         	beq	0x13aa0b9c <.text+0xb9c> @ imm = #0x0
13aa0b9a: e722         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x1bc
13aa0b9c: 68ab         	ldr	r3, [r5, #0x8]
13aa0b9e: 2b01         	cmp	r3, #0x1
13aa0ba0: d000         	beq	0x13aa0ba4 <.text+0xba4> @ imm = #0x0
13aa0ba2: e71e         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x1c4
13aa0ba4: 68ea         	ldr	r2, [r5, #0xc]
13aa0ba6: 6813         	ldr	r3, [r2]
13aa0ba8: 2b00         	cmp	r3, #0x0
13aa0baa: d100         	bne	0x13aa0bae <.text+0xbae> @ imm = #0x0
13aa0bac: e719         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x1ce
13aa0bae: 6853         	ldr	r3, [r2, #0x4]
13aa0bb0: 2b06         	cmp	r3, #0x6
13aa0bb2: d000         	beq	0x13aa0bb6 <.text+0xbb6> @ imm = #0x0
13aa0bb4: e715         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x1d6
13aa0bb6: 7873         	ldrb	r3, [r6, #0x1]
13aa0bb8: 061b         	lsls	r3, r3, #0x18
13aa0bba: 2b00         	cmp	r3, #0x0
13aa0bbc: d100         	bne	0x13aa0bc0 <.text+0xbc0> @ imm = #0x0
13aa0bbe: e0a0         	b	0x13aa0d02 <.text+0xd02> @ imm = #0x140
13aa0bc0: 4c74         	ldr	r4, [pc, #0x1d0]        @ 0x13aa0d94 <.text+0xd94>
13aa0bc2: 6820         	ldr	r0, [r4]
13aa0bc4: f7ff fa5a    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0xb4c
13aa0bc8: 68eb         	ldr	r3, [r5, #0xc]
13aa0bca: 1c30         	adds	r0, r6, #0x0
13aa0bcc: 6819         	ldr	r1, [r3]
13aa0bce: 309c         	adds	r0, #0x9c
13aa0bd0: f000 fa0c    	bl	0x13aa0fec <fn_13aa0fec> @ imm = #0x418
13aa0bd4: e6fe         	b	0x13aa09d4 <.text+0x9d4> @ imm = #-0x204
13aa0bd6: 686b         	ldr	r3, [r5, #0x4]
13aa0bd8: 2b01         	cmp	r3, #0x1
13aa0bda: d000         	beq	0x13aa0bde <.text+0xbde> @ imm = #0x0
13aa0bdc: e701         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x1fe
13aa0bde: 68ab         	ldr	r3, [r5, #0x8]
13aa0be0: 2b00         	cmp	r3, #0x0
13aa0be2: d000         	beq	0x13aa0be6 <.text+0xbe6> @ imm = #0x0
13aa0be4: e6fd         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x206
13aa0be6: 68eb         	ldr	r3, [r5, #0xc]
13aa0be8: 6819         	ldr	r1, [r3]
13aa0bea: 2900         	cmp	r1, #0x0
13aa0bec: d100         	bne	0x13aa0bf0 <.text+0xbf0> @ imm = #0x0
13aa0bee: e6f8         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x210
13aa0bf0: 685b         	ldr	r3, [r3, #0x4]
13aa0bf2: 2b20         	cmp	r3, #0x20
13aa0bf4: d000         	beq	0x13aa0bf8 <.text+0xbf8> @ imm = #0x0
13aa0bf6: e6f4         	b	0x13aa09e2 <.text+0x9e2> @ imm = #-0x218
13aa0bf8: 684b         	ldr	r3, [r1, #0x4]
13aa0bfa: 2b04         	cmp	r3, #0x4
13aa0bfc: d8b1         	bhi	0x13aa0b62 <.text+0xb62> @ imm = #-0x9e
13aa0bfe: 1c34         	adds	r4, r6, #0x0
13aa0c00: 3450         	adds	r4, #0x50
13aa0c02: 1c20         	adds	r0, r4, #0x0
13aa0c04: 2220         	movs	r2, #0x20
13aa0c06: f001 feef    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x1dde
13aa0c0a: 7873         	ldrb	r3, [r6, #0x1]
13aa0c0c: 061b         	lsls	r3, r3, #0x18
13aa0c0e: 2b00         	cmp	r3, #0x0
13aa0c10: d077         	beq	0x13aa0d02 <.text+0xd02> @ imm = #0xee
13aa0c12: 4d60         	ldr	r5, [pc, #0x180]        @ 0x13aa0d94 <.text+0xd94>
13aa0c14: 6828         	ldr	r0, [r5]
13aa0c16: f7ff fa31    	bl	0x13aa007c <fn_13aa007c> @ imm = #-0xb9e
13aa0c1a: 1c30         	adds	r0, r6, #0x0
13aa0c1c: 1c21         	adds	r1, r4, #0x0
13aa0c1e: 309c         	adds	r0, #0x9c
13aa0c20: f000 fa22    	bl	0x13aa1068 <fn_13aa1068> @ imm = #0x444
13aa0c24: 1e04         	subs	r4, r0, #0x0
13aa0c26: d1ff         	bne	0x13aa0c28 <.text+0xc28> @ imm = #-0x2
13aa0c28: 6828         	ldr	r0, [r5]
13aa0c2a: f7ff fa31    	bl	0x13aa0090 <fn_13aa0090> @ imm = #-0xb9e
13aa0c2e: 4640         	mov	r0, r8
13aa0c30: 1c21         	adds	r1, r4, #0x0
13aa0c32: e6d8         	b	0x13aa09e6 <.text+0x9e6> @ imm = #-0x250
13aa0c34: 6f3e         	ldr	r6, [r7, #0x70]
13aa0c36: 4640         	mov	r0, r8
13aa0c38: 1c29         	adds	r1, r5, #0x0
13aa0c3a: e5f1         	b	0x13aa0820 <.text+0x820> @ imm = #-0x41e
13aa0c3c: 464c         	mov	r4, r9
13aa0c3e: 20fa         	movs	r0, #0xfa
13aa0c40: 0080         	lsls	r0, r0, #0x2
13aa0c42: f001 fbd7    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x17ae
13aa0c46: 6823         	ldr	r3, [r4]
13aa0c48: 3301         	adds	r3, #0x1
13aa0c4a: d0f8         	beq	0x13aa0c3e <.text+0xc3e> @ imm = #-0x10
13aa0c4c: e69e         	b	0x13aa098c <.text+0x98c> @ imm = #-0x2c4
13aa0c4e: 2101         	movs	r1, #0x1
13aa0c50: e755         	b	0x13aa0afe <.text+0xafe> @ imm = #-0x156
13aa0c52: 4643         	mov	r3, r8
13aa0c54: 68d8         	ldr	r0, [r3, #0xc]
13aa0c56: 4950         	ldr	r1, [pc, #0x140]        @ 0x13aa0d98 <.text+0xd98>
13aa0c58: 2214         	movs	r2, #0x14
13aa0c5a: f001 fb9b    	bl	0x13aa2394 <fn_13aa2394> @ imm = #0x1736
13aa0c5e: 2800         	cmp	r0, #0x0
13aa0c60: d12a         	bne	0x13aa0cb8 <.text+0xcb8> @ imm = #0x54
13aa0c62: 4a4e         	ldr	r2, [pc, #0x138]        @ 0x13aa0d9c <.text+0xd9c>
13aa0c64: 7813         	ldrb	r3, [r2]
13aa0c66: 061b         	lsls	r3, r3, #0x18
13aa0c68: 2b00         	cmp	r3, #0x0
13aa0c6a: d005         	beq	0x13aa0c78 <.text+0xc78> @ imm = #0xa
13aa0c6c: 2405         	movs	r4, #0x5
13aa0c6e: 4264         	rsbs	r4, r4, #0
13aa0c70: 1c25         	adds	r5, r4, #0x0
13aa0c72: 4640         	mov	r0, r8
13aa0c74: 1c29         	adds	r1, r5, #0x0
13aa0c76: e5d3         	b	0x13aa0820 <.text+0x820> @ imm = #-0x45a
13aa0c78: 2301         	movs	r3, #0x1
13aa0c7a: 7013         	strb	r3, [r2]
13aa0c7c: 2301         	movs	r3, #0x1
13aa0c7e: 425b         	rsbs	r3, r3, #0
13aa0c80: 6053         	str	r3, [r2, #0x4]
13aa0c82: 4847         	ldr	r0, [pc, #0x11c]        @ 0x13aa0da0 <.text+0xda0>
13aa0c84: 2100         	movs	r1, #0x0
13aa0c86: 1c15         	adds	r5, r2, #0x0
13aa0c88: f001 fec2    	bl	0x13aa2a10 <ios_open> @ imm = #0x1d84
13aa0c8c: 6068         	str	r0, [r5, #0x4]
13aa0c8e: 686b         	ldr	r3, [r5, #0x4]
13aa0c90: 1c04         	adds	r4, r0, #0x0
13aa0c92: 2b00         	cmp	r3, #0x0
13aa0c94: db06         	blt	0x13aa0ca4 <.text+0xca4> @ imm = #0xc
13aa0c96: 2000         	movs	r0, #0x0
13aa0c98: 213e         	movs	r1, #0x3e
13aa0c9a: f001 fedd    	bl	0x13aa2a58 <thread_set_prio> @ imm = #0x1dba
13aa0c9e: 1e04         	subs	r4, r0, #0x0
13aa0ca0: d100         	bne	0x13aa0ca4 <.text+0xca4> @ imm = #0x0
13aa0ca2: 1c2c         	adds	r4, r5, #0x0
13aa0ca4: 2c00         	cmp	r4, #0x0
13aa0ca6: dae3         	bge	0x13aa0c70 <.text+0xc70> @ imm = #-0x3a
13aa0ca8: 686b         	ldr	r3, [r5, #0x4]
13aa0caa: 2b00         	cmp	r3, #0x0
13aa0cac: dbe0         	blt	0x13aa0c70 <.text+0xc70> @ imm = #-0x40
13aa0cae: 6868         	ldr	r0, [r5, #0x4]
13aa0cb0: f001 fed6    	bl	0x13aa2a60 <ios_close> @ imm = #0x1dac
13aa0cb4: 1c25         	adds	r5, r4, #0x0
13aa0cb6: e7dc         	b	0x13aa0c72 <.text+0xc72> @ imm = #-0x48
13aa0cb8: 2406         	movs	r4, #0x6
13aa0cba: 4264         	rsbs	r4, r4, #0
13aa0cbc: e7d8         	b	0x13aa0c70 <.text+0xc70> @ imm = #-0x50
13aa0cbe: 890b         	ldrh	r3, [r1, #0x8]
13aa0cc0: 041a         	lsls	r2, r3, #0x10
13aa0cc2: 0c13         	lsrs	r3, r2, #0x10
13aa0cc4: 2b0a         	cmp	r3, #0xa
13aa0cc6: d04d         	beq	0x13aa0d64 <.text+0xd64> @ imm = #0x9a
13aa0cc8: 0c13         	lsrs	r3, r2, #0x10
13aa0cca: 2b64         	cmp	r3, #0x64
13aa0ccc: d03c         	beq	0x13aa0d48 <.text+0xd48> @ imm = #0x78
13aa0cce: 23fa         	movs	r3, #0xfa
13aa0cd0: 0c12         	lsrs	r2, r2, #0x10
13aa0cd2: 009b         	lsls	r3, r3, #0x2
13aa0cd4: 429a         	cmp	r2, r3
13aa0cd6: d10f         	bne	0x13aa0cf8 <.text+0xcf8> @ imm = #0x1e
13aa0cd8: 7a8a         	ldrb	r2, [r1, #0xa]
13aa0cda: 2a00         	cmp	r2, #0x0
13aa0cdc: d102         	bne	0x13aa0ce4 <.text+0xce4> @ imm = #0x4
13aa0cde: 0903         	lsrs	r3, r0, #0x4
13aa0ce0: 4223         	tst	r3, r4
13aa0ce2: d009         	beq	0x13aa0cf8 <.text+0xcf8> @ imm = #0x12
13aa0ce4: 0613         	lsls	r3, r2, #0x18
13aa0ce6: 0e1a         	lsrs	r2, r3, #0x18
13aa0ce8: 2a01         	cmp	r2, #0x1
13aa0cea: d000         	beq	0x13aa0cee <.text+0xcee> @ imm = #0x0
13aa0cec: e6c8         	b	0x13aa0a80 <.text+0xa80> @ imm = #-0x270
13aa0cee: 683b         	ldr	r3, [r7]
13aa0cf0: 095b         	lsrs	r3, r3, #0x5
13aa0cf2: 4213         	tst	r3, r2
13aa0cf4: d000         	beq	0x13aa0cf8 <.text+0xcf8> @ imm = #0x0
13aa0cf6: e6c3         	b	0x13aa0a80 <.text+0xa80> @ imm = #-0x27a
13aa0cf8: 2410         	movs	r4, #0x10
13aa0cfa: e671         	b	0x13aa09e0 <.text+0x9e0> @ imm = #-0x31e
13aa0cfc: 6af3         	ldr	r3, [r6, #0x2c]
13aa0cfe: 3301         	adds	r3, #0x1
13aa0d00: 62f3         	str	r3, [r6, #0x2c]
13aa0d02: 240a         	movs	r4, #0xa
13aa0d04: e66c         	b	0x13aa09e0 <.text+0x9e0> @ imm = #-0x328
13aa0d06: 1c30         	adds	r0, r6, #0x0
13aa0d08: 309c         	adds	r0, #0x9c
13aa0d0a: 1c29         	adds	r1, r5, #0x0
13aa0d0c: f000 fa5e    	bl	0x13aa11cc <fn_13aa11cc> @ imm = #0x4bc
13aa0d10: 1c03         	adds	r3, r0, #0x0
13aa0d12: 3316         	adds	r3, #0x16
13aa0d14: d014         	beq	0x13aa0d40 <.text+0xd40> @ imm = #0x28
13aa0d16: 2800         	cmp	r0, #0x0
13aa0d18: db0e         	blt	0x13aa0d38 <.text+0xd38> @ imm = #0x1c
13aa0d1a: 692b         	ldr	r3, [r5, #0x10]
13aa0d1c: 781b         	ldrb	r3, [r3]
13aa0d1e: 07da         	lsls	r2, r3, #0x1f
13aa0d20: d406         	bmi	0x13aa0d30 <.text+0xd30> @ imm = #0xc
13aa0d22: 6a33         	ldr	r3, [r6, #0x20]
13aa0d24: 3301         	adds	r3, #0x1
13aa0d26: 6233         	str	r3, [r6, #0x20]
13aa0d28: 1c28         	adds	r0, r5, #0x0
13aa0d2a: f001 fe65    	bl	0x13aa29f8 <sc_37> @ imm = #0x1cca
13aa0d2e: e678         	b	0x13aa0a22 <.text+0xa22> @ imm = #-0x310
13aa0d30: 6a73         	ldr	r3, [r6, #0x24]
13aa0d32: 3301         	adds	r3, #0x1
13aa0d34: 6273         	str	r3, [r6, #0x24]
13aa0d36: e7f7         	b	0x13aa0d28 <.text+0xd28> @ imm = #-0x12
13aa0d38: 6af3         	ldr	r3, [r6, #0x2c]
13aa0d3a: 3301         	adds	r3, #0x1
13aa0d3c: 62f3         	str	r3, [r6, #0x2c]
13aa0d3e: e64e         	b	0x13aa09de <.text+0x9de> @ imm = #-0x364
13aa0d40: 6ab3         	ldr	r3, [r6, #0x28]
13aa0d42: 3301         	adds	r3, #0x1
13aa0d44: 62b3         	str	r3, [r6, #0x28]
13aa0d46: e64a         	b	0x13aa09de <.text+0x9de> @ imm = #-0x36c
13aa0d48: 7a8a         	ldrb	r2, [r1, #0xa]
13aa0d4a: 2a00         	cmp	r2, #0x0
13aa0d4c: d102         	bne	0x13aa0d54 <.text+0xd54> @ imm = #0x4
13aa0d4e: 0883         	lsrs	r3, r0, #0x2
13aa0d50: 4223         	tst	r3, r4
13aa0d52: d0d1         	beq	0x13aa0cf8 <.text+0xcf8> @ imm = #-0x5e
13aa0d54: 0613         	lsls	r3, r2, #0x18
13aa0d56: 0e1a         	lsrs	r2, r3, #0x18
13aa0d58: 2a01         	cmp	r2, #0x1
13aa0d5a: d000         	beq	0x13aa0d5e <.text+0xd5e> @ imm = #0x0
13aa0d5c: e690         	b	0x13aa0a80 <.text+0xa80> @ imm = #-0x2e0
13aa0d5e: 683b         	ldr	r3, [r7]
13aa0d60: 08db         	lsrs	r3, r3, #0x3
13aa0d62: e7c6         	b	0x13aa0cf2 <.text+0xcf2> @ imm = #-0x74
13aa0d64: 7a8a         	ldrb	r2, [r1, #0xa]
13aa0d66: 2a00         	cmp	r2, #0x0
13aa0d68: d101         	bne	0x13aa0d6e <.text+0xd6e> @ imm = #0x2
13aa0d6a: 4220         	tst	r0, r4
13aa0d6c: d0c4         	beq	0x13aa0cf8 <.text+0xcf8> @ imm = #-0x78
13aa0d6e: 0613         	lsls	r3, r2, #0x18
13aa0d70: 0e1a         	lsrs	r2, r3, #0x18
13aa0d72: 2a01         	cmp	r2, #0x1
13aa0d74: d000         	beq	0x13aa0d78 <.text+0xd78> @ imm = #0x0
13aa0d76: e683         	b	0x13aa0a80 <.text+0xa80> @ imm = #-0x2fa
13aa0d78: 683b         	ldr	r3, [r7]
13aa0d7a: 085b         	lsrs	r3, r3, #0x1
13aa0d7c: e7b9         	b	0x13aa0cf2 <.text+0xcf2> @ imm = #-0x8e
13aa0d7e: 0000         	movs	r0, r0
13aa0d80: 0000         	movs	r0, r0
13aa0d82: 2710         	movs	r7, #0x10
13aa0d84: 13aa         	asrs	r2, r5, #0xe
13aa0d86: 40ec         	lsrs	r4, r5
13aa0d88: 13aa         	asrs	r2, r5, #0xe
13aa0d8a: 40f0         	lsrs	r0, r6
13aa0d8c: 0002         	movs	r2, r0
13aa0d8e: 0002         	movs	r2, r0
13aa0d90: 0000         	movs	r0, r0
13aa0d92: 05dc         	lsls	r4, r3, #0x17
13aa0d94: 13aa         	asrs	r2, r5, #0xe
13aa0d96: 40e4         	lsrs	r4, r4
13aa0d98: 13aa         	asrs	r2, r5, #0xe
13aa0d9a: 2b00         	cmp	r3, #0x0
13aa0d9c: 13aa         	asrs	r2, r5, #0xe
13aa0d9e: 3000         	adds	r0, #0x0
13aa0da0: 13aa         	asrs	r2, r5, #0xe
13aa0da2: 2b14         	cmp	r3, #0x14
13aa0da4: b530         	push	{r4, r5, lr}
13aa0da6: 4b0a         	ldr	r3, [pc, #0x28]         @ 0x13aa0dd0 <.text+0xdd0>
13aa0da8: b084         	sub	sp, #0x10
13aa0daa: 1c0d         	adds	r5, r1, #0x0
13aa0dac: 6819         	ldr	r1, [r3]
13aa0dae: 2300         	movs	r3, #0x0
13aa0db0: 4c08         	ldr	r4, [pc, #0x20]         @ 0x13aa0dd4 <.text+0xdd4>
13aa0db2: 9300         	str	r3, [sp]
13aa0db4: 9301         	str	r3, [sp, #0x4]
13aa0db6: 2301         	movs	r3, #0x1
13aa0db8: 9302         	str	r3, [sp, #0x8]
13aa0dba: 22c0         	movs	r2, #0xc0
13aa0dbc: 2309         	movs	r3, #0x9
13aa0dbe: 9403         	str	r4, [sp, #0xc]
13aa0dc0: f000 fe7e    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xcfc
13aa0dc4: 7823         	ldrb	r3, [r4]
13aa0dc6: b004         	add	sp, #0x10
13aa0dc8: 702b         	strb	r3, [r5]
13aa0dca: bc30         	pop	{r4, r5}
13aa0dcc: bc02         	pop	{r1}
13aa0dce: 4708         	bx	r1
13aa0dd0: 13ab         	asrs	r3, r5, #0xe
13aa0dd2: 0188         	lsls	r0, r1, #0x6
13aa0dd4: 13aa         	asrs	r2, r5, #0xe
13aa0dd6: 8120         	strh	r0, [r4, #0x8]
13aa0dd8: b570         	push	{r4, r5, r6, lr}
13aa0dda: 1c1e         	adds	r6, r3, #0x0
13aa0ddc: 4b0d         	ldr	r3, [pc, #0x34]         @ 0x13aa0e14 <.text+0xe14>
13aa0dde: 0409         	lsls	r1, r1, #0x10
13aa0de0: 681d         	ldr	r5, [r3]
13aa0de2: 0412         	lsls	r2, r2, #0x10
13aa0de4: b084         	sub	sp, #0x10
13aa0de6: 4c0c         	ldr	r4, [pc, #0x30]         @ 0x13aa0e18 <.text+0xe18>
13aa0de8: 0c09         	lsrs	r1, r1, #0x10
13aa0dea: 0c12         	lsrs	r2, r2, #0x10
13aa0dec: 2302         	movs	r3, #0x2
13aa0dee: 9100         	str	r1, [sp]
13aa0df0: 9201         	str	r2, [sp, #0x4]
13aa0df2: 9302         	str	r3, [sp, #0x8]
13aa0df4: 1c29         	adds	r1, r5, #0x0
13aa0df6: 22c0         	movs	r2, #0xc0
13aa0df8: 2307         	movs	r3, #0x7
13aa0dfa: 9403         	str	r4, [sp, #0xc]
13aa0dfc: f000 fe60    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xcc0
13aa0e00: 8822         	ldrh	r2, [r4]
13aa0e02: 7863         	ldrb	r3, [r4, #0x1]
13aa0e04: 0a12         	lsrs	r2, r2, #0x8
13aa0e06: 021b         	lsls	r3, r3, #0x8
13aa0e08: 4313         	orrs	r3, r2
13aa0e0a: b004         	add	sp, #0x10
13aa0e0c: 8033         	strh	r3, [r6]
13aa0e0e: bc70         	pop	{r4, r5, r6}
13aa0e10: bc02         	pop	{r1}
13aa0e12: 4708         	bx	r1
13aa0e14: 13ab         	asrs	r3, r5, #0xe
13aa0e16: 0188         	lsls	r0, r1, #0x6
13aa0e18: 13aa         	asrs	r2, r5, #0xe
13aa0e1a: 8120         	strh	r0, [r4, #0x8]
13aa0e1c: b530         	push	{r4, r5, lr}
13aa0e1e: 881c         	ldrh	r4, [r3]
13aa0e20: 785b         	ldrb	r3, [r3, #0x1]
13aa0e22: 4d0d         	ldr	r5, [pc, #0x34]         @ 0x13aa0e58 <.text+0xe58>
13aa0e24: 0a24         	lsrs	r4, r4, #0x8
13aa0e26: 021b         	lsls	r3, r3, #0x8
13aa0e28: 4323         	orrs	r3, r4
13aa0e2a: 802b         	strh	r3, [r5]
13aa0e2c: 4b0b         	ldr	r3, [pc, #0x2c]         @ 0x13aa0e5c <.text+0xe5c>
13aa0e2e: 0409         	lsls	r1, r1, #0x10
13aa0e30: 681c         	ldr	r4, [r3]
13aa0e32: 0412         	lsls	r2, r2, #0x10
13aa0e34: b084         	sub	sp, #0x10
13aa0e36: 0c09         	lsrs	r1, r1, #0x10
13aa0e38: 0c12         	lsrs	r2, r2, #0x10
13aa0e3a: 2302         	movs	r3, #0x2
13aa0e3c: 9100         	str	r1, [sp]
13aa0e3e: 9201         	str	r2, [sp, #0x4]
13aa0e40: 9302         	str	r3, [sp, #0x8]
13aa0e42: 1c21         	adds	r1, r4, #0x0
13aa0e44: 2240         	movs	r2, #0x40
13aa0e46: 2308         	movs	r3, #0x8
13aa0e48: 9503         	str	r5, [sp, #0xc]
13aa0e4a: f000 fe39    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xc72
13aa0e4e: b004         	add	sp, #0x10
13aa0e50: bc30         	pop	{r4, r5}
13aa0e52: bc02         	pop	{r1}
13aa0e54: 4708         	bx	r1
13aa0e56: 0000         	movs	r0, r0
13aa0e58: 13aa         	asrs	r2, r5, #0xe
13aa0e5a: 8120         	strh	r0, [r4, #0x8]
13aa0e5c: 13ab         	asrs	r3, r5, #0xe
13aa0e5e: 0188         	lsls	r0, r1, #0x6
13aa0e60: b530         	push	{r4, r5, lr}
13aa0e62: 4b0c         	ldr	r3, [pc, #0x30]         @ 0x13aa0e94 <.text+0xe94>
13aa0e64: b084         	sub	sp, #0x10
13aa0e66: 1c0d         	adds	r5, r1, #0x0
13aa0e68: 6819         	ldr	r1, [r3]
13aa0e6a: 2300         	movs	r3, #0x0
13aa0e6c: 4c0a         	ldr	r4, [pc, #0x28]         @ 0x13aa0e98 <.text+0xe98>
13aa0e6e: 9300         	str	r3, [sp]
13aa0e70: 9301         	str	r3, [sp, #0x4]
13aa0e72: 2302         	movs	r3, #0x2
13aa0e74: 9302         	str	r3, [sp, #0x8]
13aa0e76: 22c0         	movs	r2, #0xc0
13aa0e78: 230f         	movs	r3, #0xf
13aa0e7a: 9403         	str	r4, [sp, #0xc]
13aa0e7c: f000 fe20    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xc40
13aa0e80: 8822         	ldrh	r2, [r4]
13aa0e82: 7863         	ldrb	r3, [r4, #0x1]
13aa0e84: 0a12         	lsrs	r2, r2, #0x8
13aa0e86: 021b         	lsls	r3, r3, #0x8
13aa0e88: 4313         	orrs	r3, r2
13aa0e8a: b004         	add	sp, #0x10
13aa0e8c: 802b         	strh	r3, [r5]
13aa0e8e: bc30         	pop	{r4, r5}
13aa0e90: bc02         	pop	{r1}
13aa0e92: 4708         	bx	r1
13aa0e94: 13ab         	asrs	r3, r5, #0xe
13aa0e96: 0188         	lsls	r0, r1, #0x6
13aa0e98: 13aa         	asrs	r2, r5, #0xe
13aa0e9a: 8120         	strh	r0, [r4, #0x8]
13aa0e9c: b500         	push	{lr}
13aa0e9e: 4b09         	ldr	r3, [pc, #0x24]         @ 0x13aa0ec4 <.text+0xec4>
13aa0ea0: 0409         	lsls	r1, r1, #0x10
13aa0ea2: 681a         	ldr	r2, [r3]
13aa0ea4: b084         	sub	sp, #0x10
13aa0ea6: 2300         	movs	r3, #0x0
13aa0ea8: 0c09         	lsrs	r1, r1, #0x10
13aa0eaa: 9100         	str	r1, [sp]
13aa0eac: 9301         	str	r3, [sp, #0x4]
13aa0eae: 9302         	str	r3, [sp, #0x8]
13aa0eb0: 9303         	str	r3, [sp, #0xc]
13aa0eb2: 1c11         	adds	r1, r2, #0x0
13aa0eb4: 2310         	movs	r3, #0x10
13aa0eb6: 2240         	movs	r2, #0x40
13aa0eb8: f000 fe02    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xc04
13aa0ebc: b004         	add	sp, #0x10
13aa0ebe: bc02         	pop	{r1}
13aa0ec0: 4708         	bx	r1
13aa0ec2: 0000         	movs	r0, r0
13aa0ec4: 13ab         	asrs	r3, r5, #0xe
13aa0ec6: 0188         	lsls	r0, r1, #0x6
13aa0ec8: b500         	push	{lr}
13aa0eca: 4b08         	ldr	r3, [pc, #0x20]         @ 0x13aa0eec <.text+0xeec>
13aa0ecc: b084         	sub	sp, #0x10
13aa0ece: 681a         	ldr	r2, [r3]
13aa0ed0: 2300         	movs	r3, #0x0
13aa0ed2: 9300         	str	r3, [sp]
13aa0ed4: 9301         	str	r3, [sp, #0x4]
13aa0ed6: 2303         	movs	r3, #0x3
13aa0ed8: 9302         	str	r3, [sp, #0x8]
13aa0eda: 9103         	str	r1, [sp, #0xc]
13aa0edc: 2311         	movs	r3, #0x11
13aa0ede: 1c11         	adds	r1, r2, #0x0
13aa0ee0: 22c0         	movs	r2, #0xc0
13aa0ee2: f000 fded    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xbda
13aa0ee6: b004         	add	sp, #0x10
13aa0ee8: bc02         	pop	{r1}
13aa0eea: 4708         	bx	r1
13aa0eec: 13ab         	asrs	r3, r5, #0xe
13aa0eee: 0188         	lsls	r0, r1, #0x6
13aa0ef0: b500         	push	{lr}
13aa0ef2: 4b09         	ldr	r3, [pc, #0x24]         @ 0x13aa0f18 <.text+0xf18>
13aa0ef4: 0409         	lsls	r1, r1, #0x10
13aa0ef6: 681a         	ldr	r2, [r3]
13aa0ef8: b084         	sub	sp, #0x10
13aa0efa: 2300         	movs	r3, #0x0
13aa0efc: 0c09         	lsrs	r1, r1, #0x10
13aa0efe: 9100         	str	r1, [sp]
13aa0f00: 9301         	str	r3, [sp, #0x4]
13aa0f02: 9302         	str	r3, [sp, #0x8]
13aa0f04: 9303         	str	r3, [sp, #0xc]
13aa0f06: 1c11         	adds	r1, r2, #0x0
13aa0f08: 231b         	movs	r3, #0x1b
13aa0f0a: 2240         	movs	r2, #0x40
13aa0f0c: f000 fdd8    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xbb0
13aa0f10: b004         	add	sp, #0x10
13aa0f12: bc02         	pop	{r1}
13aa0f14: 4708         	bx	r1
13aa0f16: 0000         	movs	r0, r0
13aa0f18: 13ab         	asrs	r3, r5, #0xe
13aa0f1a: 0188         	lsls	r0, r1, #0x6
13aa0f1c: b500         	push	{lr}
13aa0f1e: 4b09         	ldr	r3, [pc, #0x24]         @ 0x13aa0f44 <.text+0xf44>
13aa0f20: 0409         	lsls	r1, r1, #0x10
13aa0f22: 681a         	ldr	r2, [r3]
13aa0f24: b084         	sub	sp, #0x10
13aa0f26: 2300         	movs	r3, #0x0
13aa0f28: 0c09         	lsrs	r1, r1, #0x10
13aa0f2a: 9100         	str	r1, [sp]
13aa0f2c: 9301         	str	r3, [sp, #0x4]
13aa0f2e: 9302         	str	r3, [sp, #0x8]
13aa0f30: 9303         	str	r3, [sp, #0xc]
13aa0f32: 1c11         	adds	r1, r2, #0x0
13aa0f34: 2320         	movs	r3, #0x20
13aa0f36: 2240         	movs	r2, #0x40
13aa0f38: f000 fdc2    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xb84
13aa0f3c: b004         	add	sp, #0x10
13aa0f3e: bc02         	pop	{r1}
13aa0f40: 4708         	bx	r1
13aa0f42: 0000         	movs	r0, r0
13aa0f44: 13ab         	asrs	r3, r5, #0xe
13aa0f46: 0188         	lsls	r0, r1, #0x6
13aa0f48: b5f0         	push	{r4, r5, r6, r7, lr}
13aa0f4a: 6807         	ldr	r7, [r0]
13aa0f4c: 3026         	adds	r0, #0x26
13aa0f4e: 7803         	ldrb	r3, [r0]
13aa0f50: b081         	sub	sp, #0x4
13aa0f52: 061b         	lsls	r3, r3, #0x18
13aa0f54: 466c         	mov	r4, sp
13aa0f56: 0e1e         	lsrs	r6, r3, #0x18
13aa0f58: 3402         	adds	r4, #0x2
13aa0f5a: 1c0d         	adds	r5, r1, #0x0
13aa0f5c: 1c38         	adds	r0, r7, #0x0
13aa0f5e: 1c31         	adds	r1, r6, #0x0
13aa0f60: 2204         	movs	r2, #0x4
13aa0f62: 1c23         	adds	r3, r4, #0x0
13aa0f64: f7ff ff38    	bl	0x13aa0dd8 <fn_13aa0dd8> @ imm = #-0x190
13aa0f68: 2800         	cmp	r0, #0x0
13aa0f6a: db21         	blt	0x13aa0fb0 <.text+0xfb0> @ imm = #0x42
13aa0f6c: 6869         	ldr	r1, [r5, #0x4]
13aa0f6e: 070b         	lsls	r3, r1, #0x1c
13aa0f70: d422         	bmi	0x13aa0fb8 <.text+0xfb8> @ imm = #0x44
13aa0f72: 8822         	ldrh	r2, [r4]
13aa0f74: 4b1c         	ldr	r3, [pc, #0x70]         @ 0x13aa0fe8 <.text+0xfe8>
13aa0f76: 4013         	ands	r3, r2
13aa0f78: 8023         	strh	r3, [r4]
13aa0f7a: 074b         	lsls	r3, r1, #0x1d
13aa0f7c: d523         	bpl	0x13aa0fc6 <.text+0xfc6> @ imm = #0x46
13aa0f7e: 8823         	ldrh	r3, [r4]
13aa0f80: 2280         	movs	r2, #0x80
13aa0f82: 4313         	orrs	r3, r2
13aa0f84: 8023         	strh	r3, [r4]
13aa0f86: 078b         	lsls	r3, r1, #0x1e
13aa0f88: d523         	bpl	0x13aa0fd2 <.text+0xfd2> @ imm = #0x46
13aa0f8a: 8823         	ldrh	r3, [r4]
13aa0f8c: 2240         	movs	r2, #0x40
13aa0f8e: 4313         	orrs	r3, r2
13aa0f90: 8023         	strh	r3, [r4]
13aa0f92: 07cb         	lsls	r3, r1, #0x1f
13aa0f94: d523         	bpl	0x13aa0fde <.text+0xfde> @ imm = #0x46
13aa0f96: 8823         	ldrh	r3, [r4]
13aa0f98: 2220         	movs	r2, #0x20
13aa0f9a: 4313         	orrs	r3, r2
13aa0f9c: 8023         	strh	r3, [r4]
13aa0f9e: 1c38         	adds	r0, r7, #0x0
13aa0fa0: 1c31         	adds	r1, r6, #0x0
13aa0fa2: 2204         	movs	r2, #0x4
13aa0fa4: 1c23         	adds	r3, r4, #0x0
13aa0fa6: f7ff ff39    	bl	0x13aa0e1c <fn_13aa0e1c> @ imm = #-0x18e
13aa0faa: 2800         	cmp	r0, #0x0
13aa0fac: db00         	blt	0x13aa0fb0 <.text+0xfb0> @ imm = #0x0
13aa0fae: 2000         	movs	r0, #0x0
13aa0fb0: b001         	add	sp, #0x4
13aa0fb2: bcf0         	pop	{r4, r5, r6, r7}
13aa0fb4: bc02         	pop	{r1}
13aa0fb6: 4708         	bx	r1
13aa0fb8: 8823         	ldrh	r3, [r4]
13aa0fba: 2280         	movs	r2, #0x80
13aa0fbc: 0052         	lsls	r2, r2, #0x1
13aa0fbe: 4313         	orrs	r3, r2
13aa0fc0: 8023         	strh	r3, [r4]
13aa0fc2: 074b         	lsls	r3, r1, #0x1d
13aa0fc4: d4db         	bmi	0x13aa0f7e <.text+0xf7e> @ imm = #-0x4a
13aa0fc6: 8823         	ldrh	r3, [r4]
13aa0fc8: 2280         	movs	r2, #0x80
13aa0fca: 4393         	bics	r3, r2
13aa0fcc: 8023         	strh	r3, [r4]
13aa0fce: 078b         	lsls	r3, r1, #0x1e
13aa0fd0: d4db         	bmi	0x13aa0f8a <.text+0xf8a> @ imm = #-0x4a
13aa0fd2: 8823         	ldrh	r3, [r4]
13aa0fd4: 2240         	movs	r2, #0x40
13aa0fd6: 4393         	bics	r3, r2
13aa0fd8: 8023         	strh	r3, [r4]
13aa0fda: 07cb         	lsls	r3, r1, #0x1f
13aa0fdc: d4db         	bmi	0x13aa0f96 <.text+0xf96> @ imm = #-0x4a
13aa0fde: 8823         	ldrh	r3, [r4]
13aa0fe0: 2220         	movs	r2, #0x20
13aa0fe2: 4393         	bics	r3, r2
13aa0fe4: e7da         	b	0x13aa0f9c <.text+0xf9c> @ imm = #-0x4c
13aa0fe6: 0000         	movs	r0, r0
13aa0fe8: ffff feff    	<unknown>
13aa0fec: b570         	push	{r4, r5, r6, lr}
13aa0fee: 4b0d         	ldr	r3, [pc, #0x34]         @ 0x13aa1024 <.text+0x1024>
13aa0ff0: b084         	sub	sp, #0x10
13aa0ff2: 1c0e         	adds	r6, r1, #0x0
13aa0ff4: 6819         	ldr	r1, [r3]
13aa0ff6: 2300         	movs	r3, #0x0
13aa0ff8: 6800         	ldr	r0, [r0]
13aa0ffa: 4d0b         	ldr	r5, [pc, #0x2c]         @ 0x13aa1028 <.text+0x1028>
13aa0ffc: 9300         	str	r3, [sp]
13aa0ffe: 9301         	str	r3, [sp, #0x4]
13aa1000: 2306         	movs	r3, #0x6
13aa1002: 9302         	str	r3, [sp, #0x8]
13aa1004: 22c0         	movs	r2, #0xc0
13aa1006: 2313         	movs	r3, #0x13
13aa1008: 9503         	str	r5, [sp, #0xc]
13aa100a: f000 fd59    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xab2
13aa100e: 1c29         	adds	r1, r5, #0x0
13aa1010: 1c04         	adds	r4, r0, #0x0
13aa1012: 2206         	movs	r2, #0x6
13aa1014: 1c30         	adds	r0, r6, #0x0
13aa1016: f001 fce7    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x19ce
13aa101a: 1c20         	adds	r0, r4, #0x0
13aa101c: b004         	add	sp, #0x10
13aa101e: bc70         	pop	{r4, r5, r6}
13aa1020: bc02         	pop	{r1}
13aa1022: 4708         	bx	r1
13aa1024: 13ab         	asrs	r3, r5, #0xe
13aa1026: 0188         	lsls	r0, r1, #0x6
13aa1028: 13aa         	asrs	r2, r5, #0xe
13aa102a: 8120         	strh	r0, [r4, #0x8]
13aa102c: b530         	push	{r4, r5, lr}
13aa102e: 4d0c         	ldr	r5, [pc, #0x30]         @ 0x13aa1060 <.text+0x1060>
13aa1030: b084         	sub	sp, #0x10
13aa1032: 1c04         	adds	r4, r0, #0x0
13aa1034: 2206         	movs	r2, #0x6
13aa1036: 1c28         	adds	r0, r5, #0x0
13aa1038: f001 fcd6    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x19ac
13aa103c: 4b09         	ldr	r3, [pc, #0x24]         @ 0x13aa1064 <.text+0x1064>
13aa103e: 6819         	ldr	r1, [r3]
13aa1040: 2300         	movs	r3, #0x0
13aa1042: 9300         	str	r3, [sp]
13aa1044: 9301         	str	r3, [sp, #0x4]
13aa1046: 2306         	movs	r3, #0x6
13aa1048: 9302         	str	r3, [sp, #0x8]
13aa104a: 6820         	ldr	r0, [r4]
13aa104c: 2240         	movs	r2, #0x40
13aa104e: 2314         	movs	r3, #0x14
13aa1050: 9503         	str	r5, [sp, #0xc]
13aa1052: f000 fd35    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0xa6a
13aa1056: b004         	add	sp, #0x10
13aa1058: bc30         	pop	{r4, r5}
13aa105a: bc02         	pop	{r1}
13aa105c: 4708         	bx	r1
13aa105e: 0000         	movs	r0, r0
13aa1060: 13aa         	asrs	r2, r5, #0xe
13aa1062: 8120         	strh	r0, [r4, #0x8]
13aa1064: 13ab         	asrs	r3, r5, #0xe
13aa1066: 0188         	lsls	r0, r1, #0x6
13aa1068: b5f0         	push	{r4, r5, r6, r7, lr}
13aa106a: 4657         	mov	r7, r10
13aa106c: 464e         	mov	r6, r9
13aa106e: 4645         	mov	r5, r8
13aa1070: b4e0         	push	{r5, r6, r7}
13aa1072: b087         	sub	sp, #0x1c
13aa1074: 466e         	mov	r6, sp
13aa1076: 361a         	adds	r6, #0x1a
13aa1078: 4681         	mov	r9, r0
13aa107a: 1c0c         	adds	r4, r1, #0x0
13aa107c: 6800         	ldr	r0, [r0]
13aa107e: 1c31         	adds	r1, r6, #0x0
13aa1080: f7ff feee    	bl	0x13aa0e60 <fn_13aa0e60> @ imm = #-0x224
13aa1084: 2800         	cmp	r0, #0x0
13aa1086: da00         	bge	0x13aa108a <.text+0x108a> @ imm = #0x0
13aa1088: e06f         	b	0x13aa116a <.text+0x116a> @ imm = #0xde
13aa108a: 6821         	ldr	r1, [r4]
13aa108c: 8832         	ldrh	r2, [r6]
13aa108e: 0708         	lsls	r0, r1, #0x1c
13aa1090: d462         	bmi	0x13aa1158 <.text+0x1158> @ imm = #0xc4
13aa1092: 4b37         	ldr	r3, [pc, #0xdc]         @ 0x13aa1170 <.text+0x1170>
13aa1094: 401a         	ands	r2, r3
13aa1096: 06cb         	lsls	r3, r1, #0x1b
13aa1098: d564         	bpl	0x13aa1164 <.text+0x1164> @ imm = #0xc8
13aa109a: 2302         	movs	r3, #0x2
13aa109c: 431a         	orrs	r2, r3
13aa109e: 0413         	lsls	r3, r2, #0x10
13aa10a0: 0c1a         	lsrs	r2, r3, #0x10
13aa10a2: 8831         	ldrh	r1, [r6]
13aa10a4: 4291         	cmp	r1, r2
13aa10a6: d005         	beq	0x13aa10b4 <.text+0x10b4> @ imm = #0xa
13aa10a8: 464b         	mov	r3, r9
13aa10aa: 6818         	ldr	r0, [r3]
13aa10ac: f7ff fef6    	bl	0x13aa0e9c <fn_13aa0e9c> @ imm = #-0x214
13aa10b0: 2800         	cmp	r0, #0x0
13aa10b2: db5a         	blt	0x13aa116a <.text+0x116a> @ imm = #0xb4
13aa10b4: a804         	add	r0, sp, #0x10
13aa10b6: 2100         	movs	r1, #0x0
13aa10b8: 2208         	movs	r2, #0x8
13aa10ba: 4682         	mov	r10, r0
13aa10bc: f001 f900    	bl	0x13aa22c0 <fn_13aa22c0> @ imm = #0x1200
13aa10c0: 6860         	ldr	r0, [r4, #0x4]
13aa10c2: 2300         	movs	r3, #0x0
13aa10c4: 469c         	mov	r12, r3
13aa10c6: 4680         	mov	r8, r0
13aa10c8: 2800         	cmp	r0, #0x0
13aa10ca: d925         	bls	0x13aa1118 <.text+0x1118> @ imm = #0x4a
13aa10cc: 1c26         	adds	r6, r4, #0x0
13aa10ce: 4f29         	ldr	r7, [pc, #0xa4]         @ 0x13aa1174 <.text+0x1174>
13aa10d0: 2101         	movs	r1, #0x1
13aa10d2: 3608         	adds	r6, #0x8
13aa10d4: 2301         	movs	r3, #0x1
13aa10d6: 425b         	rsbs	r3, r3, #0
13aa10d8: 2500         	movs	r5, #0x0
13aa10da: 5d74         	ldrb	r4, [r6, r5]
13aa10dc: 2001         	movs	r0, #0x1
13aa10de: 1c1a         	adds	r2, r3, #0x0
13aa10e0: 400a         	ands	r2, r1
13aa10e2: 085b         	lsrs	r3, r3, #0x1
13aa10e4: 4204         	tst	r4, r0
13aa10e6: d000         	beq	0x13aa10ea <.text+0x10ea> @ imm = #0x0
13aa10e8: 404a         	eors	r2, r1
13aa10ea: 2a00         	cmp	r2, #0x0
13aa10ec: d000         	beq	0x13aa10f0 <.text+0x10f0> @ imm = #0x0
13aa10ee: 407b         	eors	r3, r7
13aa10f0: 0040         	lsls	r0, r0, #0x1
13aa10f2: 2880         	cmp	r0, #0x80
13aa10f4: ddf3         	ble	0x13aa10de <.text+0x10de> @ imm = #-0x1a
13aa10f6: 3501         	adds	r5, #0x1
13aa10f8: 2d06         	cmp	r5, #0x6
13aa10fa: dbee         	blt	0x13aa10da <.text+0x10da> @ imm = #-0x24
13aa10fc: 43db         	mvns	r3, r3
13aa10fe: 0f5a         	lsrs	r2, r3, #0x1d
13aa1100: 00db         	lsls	r3, r3, #0x3
13aa1102: 0f5b         	lsrs	r3, r3, #0x1d
13aa1104: 1c08         	adds	r0, r1, #0x0
13aa1106: 4098         	lsls	r0, r3
13aa1108: 1c03         	adds	r3, r0, #0x0
13aa110a: 4650         	mov	r0, r10
13aa110c: 5483         	strb	r3, [r0, r2]
13aa110e: 2301         	movs	r3, #0x1
13aa1110: 449c         	add	r12, r3
13aa1112: 3606         	adds	r6, #0x6
13aa1114: 45c4         	cmp	r12, r8
13aa1116: d3dd         	blo	0x13aa10d4 <.text+0x10d4> @ imm = #-0x46
13aa1118: 4c17         	ldr	r4, [pc, #0x5c]         @ 0x13aa1178 <.text+0x1178>
13aa111a: 4648         	mov	r0, r9
13aa111c: 6805         	ldr	r5, [r0]
13aa111e: 4651         	mov	r1, r10
13aa1120: 2208         	movs	r2, #0x8
13aa1122: 1c20         	adds	r0, r4, #0x0
13aa1124: f001 fc60    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x18c0
13aa1128: 4b14         	ldr	r3, [pc, #0x50]         @ 0x13aa117c <.text+0x117c>
13aa112a: 6819         	ldr	r1, [r3]
13aa112c: 2300         	movs	r3, #0x0
13aa112e: 9300         	str	r3, [sp]
13aa1130: 9301         	str	r3, [sp, #0x4]
13aa1132: 2308         	movs	r3, #0x8
13aa1134: 9302         	str	r3, [sp, #0x8]
13aa1136: 1c28         	adds	r0, r5, #0x0
13aa1138: 2240         	movs	r2, #0x40
13aa113a: 2316         	movs	r3, #0x16
13aa113c: 9403         	str	r4, [sp, #0xc]
13aa113e: f000 fcbf    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x97e
13aa1142: 2800         	cmp	r0, #0x0
13aa1144: db11         	blt	0x13aa116a <.text+0x116a> @ imm = #0x22
13aa1146: 2000         	movs	r0, #0x0
13aa1148: b007         	add	sp, #0x1c
13aa114a: bc38         	pop	{r3, r4, r5}
13aa114c: 4698         	mov	r8, r3
13aa114e: 46a1         	mov	r9, r4
13aa1150: 46aa         	mov	r10, r5
13aa1152: bcf0         	pop	{r4, r5, r6, r7}
13aa1154: bc02         	pop	{r1}
13aa1156: 4708         	bx	r1
13aa1158: 2301         	movs	r3, #0x1
13aa115a: 431a         	orrs	r2, r3
13aa115c: 0413         	lsls	r3, r2, #0x10
13aa115e: 0c1a         	lsrs	r2, r3, #0x10
13aa1160: 06cb         	lsls	r3, r1, #0x1b
13aa1162: d49a         	bmi	0x13aa109a <.text+0x109a> @ imm = #-0xcc
13aa1164: 4b06         	ldr	r3, [pc, #0x18]         @ 0x13aa1180 <.text+0x1180>
13aa1166: 401a         	ands	r2, r3
13aa1168: e79b         	b	0x13aa10a2 <.text+0x10a2> @ imm = #-0xca
13aa116a: 2015         	movs	r0, #0x15
13aa116c: 4240         	rsbs	r0, r0, #0
13aa116e: e7eb         	b	0x13aa1148 <.text+0x1148> @ imm = #-0x2a
13aa1170: 0000         	movs	r0, r0
13aa1172: fffe edb8    	<unknown>
13aa1176: 8320         	strh	r0, [r4, #0x18]
13aa1178: 13aa         	asrs	r2, r5, #0xe
13aa117a: 8120         	strh	r0, [r4, #0x8]
13aa117c: 13ab         	asrs	r3, r5, #0xe
13aa117e: 0188         	lsls	r0, r1, #0x6
13aa1180: 0000         	movs	r0, r0
13aa1182: fffd b570    	<unknown>
13aa1186: 4b0f         	ldr	r3, [pc, #0x3c]         @ 0x13aa11c4 <.text+0x11c4>
13aa1188: 4d0f         	ldr	r5, [pc, #0x3c]         @ 0x13aa11c8 <.text+0x11c8>
13aa118a: 6819         	ldr	r1, [r3]
13aa118c: b083         	sub	sp, #0xc
13aa118e: 2381         	movs	r3, #0x81
13aa1190: 6800         	ldr	r0, [r0]
13aa1192: 1c2a         	adds	r2, r5, #0x0
13aa1194: 9300         	str	r3, [sp]
13aa1196: 2308         	movs	r3, #0x8
13aa1198: f000 fcc4    	bl	0x13aa1b24 <fn_13aa1b24> @ imm = #0x988
13aa119c: ae01         	add	r6, sp, #0x4
13aa119e: 1c04         	adds	r4, r0, #0x0
13aa11a0: 1c29         	adds	r1, r5, #0x0
13aa11a2: 1c30         	adds	r0, r6, #0x0
13aa11a4: 2208         	movs	r2, #0x8
13aa11a6: f001 fc1f    	bl	0x13aa29e8 <arm_13aa1c20> @ imm = #0x183e
13aa11aa: 1e20         	subs	r0, r4, #0x0
13aa11ac: db04         	blt	0x13aa11b8 <.text+0x11b8> @ imm = #0x8
13aa11ae: 78b3         	ldrb	r3, [r6, #0x2]
13aa11b0: 07da         	lsls	r2, r3, #0x1f
13aa11b2: d405         	bmi	0x13aa11c0 <.text+0x11c0> @ imm = #0xa
13aa11b4: 2018         	movs	r0, #0x18
13aa11b6: 4240         	rsbs	r0, r0, #0
13aa11b8: b003         	add	sp, #0xc
13aa11ba: bc70         	pop	{r4, r5, r6}
13aa11bc: bc02         	pop	{r1}
13aa11be: 4708         	bx	r1
13aa11c0: 2000         	movs	r0, #0x0
13aa11c2: e7f9         	b	0x13aa11b8 <.text+0x11b8> @ imm = #-0xe
13aa11c4: 13ab         	asrs	r3, r5, #0xe
13aa11c6: 0188         	lsls	r0, r1, #0x6
13aa11c8: 13aa         	asrs	r2, r5, #0xe
13aa11ca: 8120         	strh	r0, [r4, #0x8]
13aa11cc: b570         	push	{r4, r5, r6, lr}
13aa11ce: 1c06         	adds	r6, r0, #0x0
13aa11d0: 1c0d         	adds	r5, r1, #0x0
13aa11d2: 1c08         	adds	r0, r1, #0x0
13aa11d4: b081         	sub	sp, #0x4
13aa11d6: 2104         	movs	r1, #0x4
13aa11d8: f001 fc46    	bl	0x13aa2a68 <sc_3b> @ imm = #0x188c
13aa11dc: 1e04         	subs	r4, r0, #0x0
13aa11de: d021         	beq	0x13aa1224 <.text+0x1224> @ imm = #0x42
13aa11e0: 8aea         	ldrh	r2, [r5, #0x16]
13aa11e2: 4912         	ldr	r1, [pc, #0x48]         @ 0x13aa122c <.text+0x122c>
13aa11e4: 0412         	lsls	r2, r2, #0x10
13aa11e6: 1853         	adds	r3, r2, r1
13aa11e8: 021b         	lsls	r3, r3, #0x8
13aa11ea: 1852         	adds	r2, r2, r1
13aa11ec: 0e12         	lsrs	r2, r2, #0x18
13aa11ee: 0c1b         	lsrs	r3, r3, #0x10
13aa11f0: 4313         	orrs	r3, r2
13aa11f2: 8023         	strh	r3, [r4]
13aa11f4: 43db         	mvns	r3, r3
13aa11f6: 8063         	strh	r3, [r4, #0x2]
13aa11f8: 4b0d         	ldr	r3, [pc, #0x34]         @ 0x13aa1230 <.text+0x1230>
13aa11fa: 2203         	movs	r2, #0x3
13aa11fc: 6819         	ldr	r1, [r3]
13aa11fe: 6830         	ldr	r0, [r6]
13aa1200: 9200         	str	r2, [sp]
13aa1202: 8aeb         	ldrh	r3, [r5, #0x16]
13aa1204: 1c22         	adds	r2, r4, #0x0
13aa1206: f000 fcb9    	bl	0x13aa1b7c <fn_13aa1b7c> @ imm = #0x972
13aa120a: 2800         	cmp	r0, #0x0
13aa120c: db06         	blt	0x13aa121c <.text+0x121c> @ imm = #0xc
13aa120e: 1c28         	adds	r0, r5, #0x0
13aa1210: 2104         	movs	r1, #0x4
13aa1212: f001 fc2d    	bl	0x13aa2a70 <sc_3c> @ imm = #0x185a
13aa1216: 2800         	cmp	r0, #0x0
13aa1218: d004         	beq	0x13aa1224 <.text+0x1224> @ imm = #0x8
13aa121a: 2000         	movs	r0, #0x0
13aa121c: b001         	add	sp, #0x4
13aa121e: bc70         	pop	{r4, r5, r6}
13aa1220: bc02         	pop	{r1}
13aa1222: 4708         	bx	r1
13aa1224: 2016         	movs	r0, #0x16
13aa1226: 4240         	rsbs	r0, r0, #0
13aa1228: e7f8         	b	0x13aa121c <.text+0x121c> @ imm = #-0x10
13aa122a: 0000         	movs	r0, r0
13aa122c: fffc 0000    	<unknown>
13aa1230: 13ab         	asrs	r3, r5, #0xe
13aa1232: 0188         	lsls	r0, r1, #0x6
13aa1234: b5f0         	push	{r4, r5, r6, r7, lr}
13aa1236: 4657         	mov	r7, r10
13aa1238: 4646         	mov	r6, r8
13aa123a: b4c0         	push	{r6, r7}
13aa123c: 4b38         	ldr	r3, [pc, #0xe0]         @ 0x13aa1320 <.text+0x1320>
13aa123e: 6b47         	ldr	r7, [r0, #0x34]
13aa1240: 681d         	ldr	r5, [r3]
13aa1242: 6b83         	ldr	r3, [r0, #0x38]
13aa1244: b081         	sub	sp, #0x4
13aa1246: 1c04         	adds	r4, r0, #0x0
13aa1248: 468a         	mov	r10, r1
13aa124a: 4690         	mov	r8, r2
13aa124c: 2b00         	cmp	r3, #0x0
13aa124e: db05         	blt	0x13aa125c <.text+0x125c> @ imm = #0xa
13aa1250: 6b83         	ldr	r3, [r0, #0x38]
13aa1252: 2b00         	cmp	r3, #0x0
13aa1254: dd26         	ble	0x13aa12a4 <.text+0x12a4> @ imm = #0x4c
13aa1256: 6bc3         	ldr	r3, [r0, #0x3c]
13aa1258: 42ab         	cmp	r3, r5
13aa125a: d323         	blo	0x13aa12a4 <.text+0x12a4> @ imm = #0x46
13aa125c: 2300         	movs	r3, #0x0
13aa125e: 63a3         	str	r3, [r4, #0x38]
13aa1260: 6ba6         	ldr	r6, [r4, #0x38]
13aa1262: 2e00         	cmp	r6, #0x0
13aa1264: d025         	beq	0x13aa12b2 <.text+0x12b2> @ imm = #0x4a
13aa1266: 6be0         	ldr	r0, [r4, #0x3c]
13aa1268: 19c0         	adds	r0, r0, r7
13aa126a: 8802         	ldrh	r2, [r0]
13aa126c: 23ff         	movs	r3, #0xff
13aa126e: 1c11         	adds	r1, r2, #0x0
13aa1270: 4019         	ands	r1, r3
13aa1272: 0a12         	lsrs	r2, r2, #0x8
13aa1274: 0209         	lsls	r1, r1, #0x8
13aa1276: 4311         	orrs	r1, r2
13aa1278: 8842         	ldrh	r2, [r0, #0x2]
13aa127a: 4013         	ands	r3, r2
13aa127c: 021b         	lsls	r3, r3, #0x8
13aa127e: 0a12         	lsrs	r2, r2, #0x8
13aa1280: 4313         	orrs	r3, r2
13aa1282: 43db         	mvns	r3, r3
13aa1284: 041b         	lsls	r3, r3, #0x10
13aa1286: 0c1b         	lsrs	r3, r3, #0x10
13aa1288: 428b         	cmp	r3, r1
13aa128a: d026         	beq	0x13aa12da <.text+0x12da> @ imm = #0x4c
13aa128c: 2300         	movs	r3, #0x0
13aa128e: 63e3         	str	r3, [r4, #0x3c]
13aa1290: 63a3         	str	r3, [r4, #0x38]
13aa1292: 2014         	movs	r0, #0x14
13aa1294: 4240         	rsbs	r0, r0, #0
13aa1296: b001         	add	sp, #0x4
13aa1298: bc18         	pop	{r3, r4}
13aa129a: 4698         	mov	r8, r3
13aa129c: 46a2         	mov	r10, r4
13aa129e: bcf0         	pop	{r4, r5, r6, r7}
13aa12a0: bc02         	pop	{r1}
13aa12a2: 4708         	bx	r1
13aa12a4: 2f00         	cmp	r7, #0x0
13aa12a6: d0d9         	beq	0x13aa125c <.text+0x125c> @ imm = #-0x4e
13aa12a8: 2d00         	cmp	r5, #0x0
13aa12aa: d0d7         	beq	0x13aa125c <.text+0x125c> @ imm = #-0x52
13aa12ac: 6ba6         	ldr	r6, [r4, #0x38]
13aa12ae: 2e00         	cmp	r6, #0x0
13aa12b0: d1d9         	bne	0x13aa1266 <.text+0x1266> @ imm = #-0x4e
13aa12b2: 4b1c         	ldr	r3, [pc, #0x70]         @ 0x13aa1324 <.text+0x1324>
13aa12b4: 6819         	ldr	r1, [r3]
13aa12b6: 2382         	movs	r3, #0x82
13aa12b8: 9300         	str	r3, [sp]
13aa12ba: 6820         	ldr	r0, [r4]
13aa12bc: 1c3a         	adds	r2, r7, #0x0
13aa12be: 1c2b         	adds	r3, r5, #0x0
13aa12c0: f000 fc5c    	bl	0x13aa1b7c <fn_13aa1b7c> @ imm = #0x8b8
13aa12c4: 63a0         	str	r0, [r4, #0x38]
13aa12c6: 2803         	cmp	r0, #0x3
13aa12c8: dc21         	bgt	0x13aa130e <.text+0x130e> @ imm = #0x42
13aa12ca: 2800         	cmp	r0, #0x0
13aa12cc: d026         	beq	0x13aa131c <.text+0x131c> @ imm = #0x4c
13aa12ce: 2800         	cmp	r0, #0x0
13aa12d0: db01         	blt	0x13aa12d6 <.text+0x12d6> @ imm = #0x2
13aa12d2: 2017         	movs	r0, #0x17
13aa12d4: 4240         	rsbs	r0, r0, #0
13aa12d6: 63a6         	str	r6, [r4, #0x38]
13aa12d8: e7dd         	b	0x13aa1296 <.text+0x1296> @ imm = #-0x46
13aa12da: 6be3         	ldr	r3, [r4, #0x3c]
13aa12dc: 4642         	mov	r2, r8
13aa12de: 19db         	adds	r3, r3, r7
13aa12e0: 8011         	strh	r1, [r2]
13aa12e2: 3304         	adds	r3, #0x4
13aa12e4: 4652         	mov	r2, r10
13aa12e6: 6013         	str	r3, [r2]
13aa12e8: 1d0b         	adds	r3, r1, #0x4
13aa12ea: 041b         	lsls	r3, r3, #0x10
13aa12ec: 0c19         	lsrs	r1, r3, #0x10
13aa12ee: 07cb         	lsls	r3, r1, #0x1f
13aa12f0: d502         	bpl	0x13aa12f8 <.text+0x12f8> @ imm = #0x4
13aa12f2: 1c4b         	adds	r3, r1, #0x1
13aa12f4: 041b         	lsls	r3, r3, #0x10
13aa12f6: 0c19         	lsrs	r1, r3, #0x10
13aa12f8: 6ba3         	ldr	r3, [r4, #0x38]
13aa12fa: 4299         	cmp	r1, r3
13aa12fc: dc09         	bgt	0x13aa1312 <.text+0x1312> @ imm = #0x12
13aa12fe: 6ba3         	ldr	r3, [r4, #0x38]
13aa1300: 1a5b         	subs	r3, r3, r1
13aa1302: 63a3         	str	r3, [r4, #0x38]
13aa1304: 6be3         	ldr	r3, [r4, #0x3c]
13aa1306: 2000         	movs	r0, #0x0
13aa1308: 185b         	adds	r3, r3, r1
13aa130a: 63e3         	str	r3, [r4, #0x3c]
13aa130c: e7c3         	b	0x13aa1296 <.text+0x1296> @ imm = #-0x7a
13aa130e: 63e6         	str	r6, [r4, #0x3c]
13aa1310: e7a9         	b	0x13aa1266 <.text+0x1266> @ imm = #-0xae
13aa1312: 2300         	movs	r3, #0x0
13aa1314: 200f         	movs	r0, #0xf
13aa1316: 63a3         	str	r3, [r4, #0x38]
13aa1318: 63e3         	str	r3, [r4, #0x3c]
13aa131a: e7bb         	b	0x13aa1294 <.text+0x1294> @ imm = #-0x8a
13aa131c: 63a0         	str	r0, [r4, #0x38]
13aa131e: e7ba         	b	0x13aa1296 <.text+0x1296> @ imm = #-0x8c
13aa1320: 13ab         	asrs	r3, r5, #0xe
13aa1322: 0140         	lsls	r0, r0, #0x5
13aa1324: 13ab         	asrs	r3, r5, #0xe
13aa1326: 0188         	lsls	r0, r1, #0x6
13aa1328: 2300         	movs	r3, #0x0
13aa132a: 6383         	str	r3, [r0, #0x38]
13aa132c: 63c3         	str	r3, [r0, #0x3c]
13aa132e: 2000         	movs	r0, #0x0
13aa1330: 4770         	bx	lr
13aa1332: 0000         	movs	r0, r0
13aa1334: b5f0         	push	{r4, r5, r6, r7, lr}
13aa1336: 0409         	lsls	r1, r1, #0x10
13aa1338: 0c0f         	lsrs	r7, r1, #0x10
13aa133a: b085         	sub	sp, #0x14
13aa133c: 2140         	movs	r1, #0x40
13aa133e: 1c05         	adds	r5, r0, #0x0
13aa1340: f7ff fdec    	bl	0x13aa0f1c <fn_13aa0f1c> @ imm = #-0x428
13aa1344: 1e04         	subs	r4, r0, #0x0
13aa1346: db53         	blt	0x13aa13f0 <.text+0x13f0> @ imm = #0xa6
13aa1348: 482f         	ldr	r0, [pc, #0xbc]         @ 0x13aa1408 <.text+0x1408>
13aa134a: f001 f853    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x10a6
13aa134e: 1c28         	adds	r0, r5, #0x0
13aa1350: 2100         	movs	r1, #0x0
13aa1352: f7ff fde3    	bl	0x13aa0f1c <fn_13aa0f1c> @ imm = #-0x43a
13aa1356: 1e04         	subs	r4, r0, #0x0
13aa1358: db4a         	blt	0x13aa13f0 <.text+0x13f0> @ imm = #0x94
13aa135a: 482c         	ldr	r0, [pc, #0xb0]         @ 0x13aa140c <.text+0x140c>
13aa135c: f001 f84a    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x1094
13aa1360: 1c28         	adds	r0, r5, #0x0
13aa1362: 2128         	movs	r1, #0x28
13aa1364: f7ff fdda    	bl	0x13aa0f1c <fn_13aa0f1c> @ imm = #-0x44c
13aa1368: 1e04         	subs	r4, r0, #0x0
13aa136a: db41         	blt	0x13aa13f0 <.text+0x13f0> @ imm = #0x82
13aa136c: 1c28         	adds	r0, r5, #0x0
13aa136e: 2108         	movs	r1, #0x8
13aa1370: f7ff fdd4    	bl	0x13aa0f1c <fn_13aa0f1c> @ imm = #-0x458
13aa1374: 1e04         	subs	r4, r0, #0x0
13aa1376: db3b         	blt	0x13aa13f0 <.text+0x13f0> @ imm = #0x76
13aa1378: 1c28         	adds	r0, r5, #0x0
13aa137a: 2128         	movs	r1, #0x28
13aa137c: f7ff fdce    	bl	0x13aa0f1c <fn_13aa0f1c> @ imm = #-0x464
13aa1380: 1e04         	subs	r4, r0, #0x0
13aa1382: db35         	blt	0x13aa13f0 <.text+0x13f0> @ imm = #0x6a
13aa1384: 2100         	movs	r1, #0x0
13aa1386: 1c28         	adds	r0, r5, #0x0
13aa1388: f7ff fd88    	bl	0x13aa0e9c <fn_13aa0e9c> @ imm = #-0x4f0
13aa138c: 4b20         	ldr	r3, [pc, #0x80]         @ 0x13aa1410 <.text+0x1410>
13aa138e: 6819         	ldr	r1, [r3]
13aa1390: 2300         	movs	r3, #0x0
13aa1392: 9300         	str	r3, [sp]
13aa1394: 9301         	str	r3, [sp, #0x4]
13aa1396: 9302         	str	r3, [sp, #0x8]
13aa1398: 9303         	str	r3, [sp, #0xc]
13aa139a: 1c28         	adds	r0, r5, #0x0
13aa139c: 2240         	movs	r2, #0x40
13aa139e: 2306         	movs	r3, #0x6
13aa13a0: f000 fb8e    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x71c
13aa13a4: 2800         	cmp	r0, #0x0
13aa13a6: db10         	blt	0x13aa13ca <.text+0x13ca> @ imm = #0x20
13aa13a8: 466e         	mov	r6, sp
13aa13aa: 2400         	movs	r4, #0x0
13aa13ac: 3611         	adds	r6, #0x11
13aa13ae: e006         	b	0x13aa13be <.text+0x13be> @ imm = #0xc
13aa13b0: 7833         	ldrb	r3, [r6]
13aa13b2: 2201         	movs	r2, #0x1
13aa13b4: 4213         	tst	r3, r2
13aa13b6: d120         	bne	0x13aa13fa <.text+0x13fa> @ imm = #0x40
13aa13b8: 3401         	adds	r4, #0x1
13aa13ba: 2c63         	cmp	r4, #0x63
13aa13bc: dc1d         	bgt	0x13aa13fa <.text+0x13fa> @ imm = #0x3a
13aa13be: 1c28         	adds	r0, r5, #0x0
13aa13c0: 1c31         	adds	r1, r6, #0x0
13aa13c2: f7ff fcef    	bl	0x13aa0da4 <fn_13aa0da4> @ imm = #-0x622
13aa13c6: 2800         	cmp	r0, #0x0
13aa13c8: daf2         	bge	0x13aa13b0 <.text+0x13b0> @ imm = #-0x1c
13aa13ca: 1e04         	subs	r4, r0, #0x0
13aa13cc: db11         	blt	0x13aa13f2 <.text+0x13f2> @ imm = #0x22
13aa13ce: 466e         	mov	r6, sp
13aa13d0: 3612         	adds	r6, #0x12
13aa13d2: 2300         	movs	r3, #0x0
13aa13d4: 8033         	strh	r3, [r6]
13aa13d6: e002         	b	0x13aa13de <.text+0x13de> @ imm = #0x4
13aa13d8: 2001         	movs	r0, #0x1
13aa13da: f001 f80b    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0x1016
13aa13de: 1c33         	adds	r3, r6, #0x0
13aa13e0: 1c28         	adds	r0, r5, #0x0
13aa13e2: 1c39         	adds	r1, r7, #0x0
13aa13e4: 2202         	movs	r2, #0x2
13aa13e6: f7ff fcf7    	bl	0x13aa0dd8 <fn_13aa0dd8> @ imm = #-0x612
13aa13ea: 8833         	ldrh	r3, [r6]
13aa13ec: 2b3b         	cmp	r3, #0x3b
13aa13ee: d1f3         	bne	0x13aa13d8 <.text+0x13d8> @ imm = #-0x1a
13aa13f0: 1c20         	adds	r0, r4, #0x0
13aa13f2: b005         	add	sp, #0x14
13aa13f4: bcf0         	pop	{r4, r5, r6, r7}
13aa13f6: bc02         	pop	{r1}
13aa13f8: 4708         	bx	r1
13aa13fa: 439a         	bics	r2, r3
13aa13fc: d101         	bne	0x13aa1402 <.text+0x1402> @ imm = #0x2
13aa13fe: 2400         	movs	r4, #0x0
13aa1400: e7e5         	b	0x13aa13ce <.text+0x13ce> @ imm = #-0x36
13aa1402: 2015         	movs	r0, #0x15
13aa1404: 4240         	rsbs	r0, r0, #0
13aa1406: e7f4         	b	0x13aa13f2 <.text+0x13f2> @ imm = #-0x18
13aa1408: 0000         	movs	r0, r0
13aa140a: 4e20         	ldr	r6, [pc, #0x80]         @ 0x13aa148c <.text+0x148c>
13aa140c: 0001         	movs	r1, r0
13aa140e: d4c0         	bmi	0x13aa1392 <.text+0x1392> @ imm = #-0x80
13aa1410: 13ab         	asrs	r3, r5, #0xe
13aa1412: 0188         	lsls	r0, r1, #0x6
13aa1414: b5f0         	push	{r4, r5, r6, r7, lr}
13aa1416: b081         	sub	sp, #0x4
13aa1418: 0409         	lsls	r1, r1, #0x10
13aa141a: 466c         	mov	r4, sp
13aa141c: 25c4         	movs	r5, #0xc4
13aa141e: 3402         	adds	r4, #0x2
13aa1420: 2300         	movs	r3, #0x0
13aa1422: 1c07         	adds	r7, r0, #0x0
13aa1424: 0c0e         	lsrs	r6, r1, #0x10
13aa1426: 01ad         	lsls	r5, r5, #0x6
13aa1428: 8023         	strh	r3, [r4]
13aa142a: e002         	b	0x13aa1432 <.text+0x1432> @ imm = #0x4
13aa142c: 2003         	movs	r0, #0x3
13aa142e: f000 ffe1    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0xfc2
13aa1432: 1c23         	adds	r3, r4, #0x0
13aa1434: 1c38         	adds	r0, r7, #0x0
13aa1436: 1c31         	adds	r1, r6, #0x0
13aa1438: 2200         	movs	r2, #0x0
13aa143a: f7ff fccd    	bl	0x13aa0dd8 <fn_13aa0dd8> @ imm = #-0x666
13aa143e: 8823         	ldrh	r3, [r4]
13aa1440: 42ab         	cmp	r3, r5
13aa1442: d1f3         	bne	0x13aa142c <.text+0x142c> @ imm = #-0x1a
13aa1444: 4b0b         	ldr	r3, [pc, #0x2c]         @ 0x13aa1474 <.text+0x1474>
13aa1446: 1c38         	adds	r0, r7, #0x0
13aa1448: 8023         	strh	r3, [r4]
13aa144a: 1c31         	adds	r1, r6, #0x0
13aa144c: 2204         	movs	r2, #0x4
13aa144e: 1c23         	adds	r3, r4, #0x0
13aa1450: f7ff fce4    	bl	0x13aa0e1c <fn_13aa0e1c> @ imm = #-0x638
13aa1454: 2800         	cmp	r0, #0x0
13aa1456: db08         	blt	0x13aa146a <.text+0x146a> @ imm = #0x10
13aa1458: 23cc         	movs	r3, #0xcc
13aa145a: 019b         	lsls	r3, r3, #0x6
13aa145c: 8023         	strh	r3, [r4]
13aa145e: 1c38         	adds	r0, r7, #0x0
13aa1460: 1c31         	adds	r1, r6, #0x0
13aa1462: 2200         	movs	r2, #0x0
13aa1464: 1c23         	adds	r3, r4, #0x0
13aa1466: f7ff fcd9    	bl	0x13aa0e1c <fn_13aa0e1c> @ imm = #-0x64e
13aa146a: b001         	add	sp, #0x4
13aa146c: bcf0         	pop	{r4, r5, r6, r7}
13aa146e: bc02         	pop	{r1}
13aa1470: 4708         	bx	r1
13aa1472: 0000         	movs	r0, r0
13aa1474: 0000         	movs	r0, r0
13aa1476: 05e1         	lsls	r1, r4, #0x17
13aa1478: b5f0         	push	{r4, r5, r6, r7, lr}
13aa147a: 4647         	mov	r7, r8
13aa147c: b480         	push	{r7}
13aa147e: b085         	sub	sp, #0x14
13aa1480: 4f16         	ldr	r7, [pc, #0x58]         @ 0x13aa14dc <.text+0x14dc>
13aa1482: 2213         	movs	r2, #0x13
13aa1484: 4c16         	ldr	r4, [pc, #0x58]         @ 0x13aa14e0 <.text+0x14e0>
13aa1486: 446a         	add	r2, sp, r2
13aa1488: 2301         	movs	r3, #0x1
13aa148a: 6839         	ldr	r1, [r7]
13aa148c: 2500         	movs	r5, #0x0
13aa148e: 9302         	str	r3, [sp, #0x8]
13aa1490: 4690         	mov	r8, r2
13aa1492: 231c         	movs	r3, #0x1c
13aa1494: 22c0         	movs	r2, #0xc0
13aa1496: 9403         	str	r4, [sp, #0xc]
13aa1498: 1c06         	adds	r6, r0, #0x0
13aa149a: 9500         	str	r5, [sp]
13aa149c: 9501         	str	r5, [sp, #0x4]
13aa149e: f000 fb0f    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x61e
13aa14a2: 7824         	ldrb	r4, [r4]
13aa14a4: 2800         	cmp	r0, #0x0
13aa14a6: db15         	blt	0x13aa14d4 <.text+0x14d4> @ imm = #0x2a
13aa14a8: 2302         	movs	r3, #0x2
13aa14aa: 4323         	orrs	r3, r4
13aa14ac: 4642         	mov	r2, r8
13aa14ae: 7013         	strb	r3, [r2]
13aa14b0: 061b         	lsls	r3, r3, #0x18
13aa14b2: 0e1b         	lsrs	r3, r3, #0x18
13aa14b4: 6839         	ldr	r1, [r7]
13aa14b6: 1c30         	adds	r0, r6, #0x0
13aa14b8: 9300         	str	r3, [sp]
13aa14ba: 2240         	movs	r2, #0x40
13aa14bc: 231d         	movs	r3, #0x1d
13aa14be: 9501         	str	r5, [sp, #0x4]
13aa14c0: 9502         	str	r5, [sp, #0x8]
13aa14c2: 9503         	str	r5, [sp, #0xc]
13aa14c4: f000 fafc    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x5f8
13aa14c8: b005         	add	sp, #0x14
13aa14ca: bc08         	pop	{r3}
13aa14cc: 4698         	mov	r8, r3
13aa14ce: bcf0         	pop	{r4, r5, r6, r7}
13aa14d0: bc02         	pop	{r1}
13aa14d2: 4708         	bx	r1
13aa14d4: 4643         	mov	r3, r8
13aa14d6: 701c         	strb	r4, [r3]
13aa14d8: e7f6         	b	0x13aa14c8 <.text+0x14c8> @ imm = #-0x14
13aa14da: 0000         	movs	r0, r0
13aa14dc: 13ab         	asrs	r3, r5, #0xe
13aa14de: 0188         	lsls	r0, r1, #0x6
13aa14e0: 13aa         	asrs	r2, r5, #0xe
13aa14e2: 8120         	strh	r0, [r4, #0x8]
13aa14e4: 4b02         	ldr	r3, [pc, #0x8]          @ 0x13aa14f0 <.text+0x14f0>
13aa14e6: 6018         	str	r0, [r3]
13aa14e8: 4b02         	ldr	r3, [pc, #0x8]          @ 0x13aa14f4 <.text+0x14f4>
13aa14ea: 6019         	str	r1, [r3]
13aa14ec: 4770         	bx	lr
13aa14ee: 0000         	movs	r0, r0
13aa14f0: 13ab         	asrs	r3, r5, #0xe
13aa14f2: 0184         	lsls	r4, r0, #0x6
13aa14f4: 13ab         	asrs	r3, r5, #0xe
13aa14f6: 0188         	lsls	r0, r1, #0x6
13aa14f8: b5f0         	push	{r4, r5, r6, r7, lr}
13aa14fa: 465f         	mov	r7, r11
13aa14fc: 4656         	mov	r6, r10
13aa14fe: 464d         	mov	r5, r9
13aa1500: 4644         	mov	r4, r8
13aa1502: b4f0         	push	{r4, r5, r6, r7}
13aa1504: 1c04         	adds	r4, r0, #0x0
13aa1506: 4abc         	ldr	r2, [pc, #0x2f0]        @ 0x13aa17f8 <.text+0x17f8>
13aa1508: 23ff         	movs	r3, #0xff
13aa150a: 26ff         	movs	r6, #0xff
13aa150c: cc80         	ldm	r4!, {r7}
13aa150e: b087         	sub	sp, #0x1c
13aa1510: 4681         	mov	r9, r0
13aa1512: 468b         	mov	r11, r1
13aa1514: 2500         	movs	r5, #0x0
13aa1516: 4692         	mov	r10, r2
13aa1518: 4698         	mov	r8, r3
13aa151a: 0236         	lsls	r6, r6, #0x8
13aa151c: e012         	b	0x13aa1544 <.text+0x1544> @ imm = #0x24
13aa151e: 4652         	mov	r2, r10
13aa1520: 8813         	ldrh	r3, [r2]
13aa1522: 4642         	mov	r2, r8
13aa1524: 401a         	ands	r2, r3
13aa1526: 4033         	ands	r3, r6
13aa1528: 121b         	asrs	r3, r3, #0x8
13aa152a: 0212         	lsls	r2, r2, #0x8
13aa152c: 431a         	orrs	r2, r3
13aa152e: 4643         	mov	r3, r8
13aa1530: 4013         	ands	r3, r2
13aa1532: 4032         	ands	r2, r6
13aa1534: 021b         	lsls	r3, r3, #0x8
13aa1536: 1212         	asrs	r2, r2, #0x8
13aa1538: 4313         	orrs	r3, r2
13aa153a: 3501         	adds	r5, #0x1
13aa153c: 8023         	strh	r3, [r4]
13aa153e: 3402         	adds	r4, #0x2
13aa1540: 2d15         	cmp	r5, #0x15
13aa1542: d81a         	bhi	0x13aa157a <.text+0x157a> @ imm = #0x34
13aa1544: 4aad         	ldr	r2, [pc, #0x2b4]        @ 0x13aa17fc <.text+0x17fc>
13aa1546: 042b         	lsls	r3, r5, #0x10
13aa1548: 0c1b         	lsrs	r3, r3, #0x10
13aa154a: 6811         	ldr	r1, [r2]
13aa154c: 9300         	str	r3, [sp]
13aa154e: 2300         	movs	r3, #0x0
13aa1550: 4652         	mov	r2, r10
13aa1552: 9301         	str	r3, [sp, #0x4]
13aa1554: 2302         	movs	r3, #0x2
13aa1556: 9302         	str	r3, [sp, #0x8]
13aa1558: 9203         	str	r2, [sp, #0xc]
13aa155a: 1c38         	adds	r0, r7, #0x0
13aa155c: 22c0         	movs	r2, #0xc0
13aa155e: 230b         	movs	r3, #0xb
13aa1560: f000 faae    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x55c
13aa1564: 2800         	cmp	r0, #0x0
13aa1566: dada         	bge	0x13aa151e <.text+0x151e> @ imm = #-0x4c
13aa1568: b007         	add	sp, #0x1c
13aa156a: bc78         	pop	{r3, r4, r5, r6}
13aa156c: 4698         	mov	r8, r3
13aa156e: 46a1         	mov	r9, r4
13aa1570: 46aa         	mov	r10, r5
13aa1572: 46b3         	mov	r11, r6
13aa1574: bcf0         	pop	{r4, r5, r6, r7}
13aa1576: bc02         	pop	{r1}
13aa1578: 4708         	bx	r1
13aa157a: 464b         	mov	r3, r9
13aa157c: 4e9f         	ldr	r6, [pc, #0x27c]        @ 0x13aa17fc <.text+0x17fc>
13aa157e: 6818         	ldr	r0, [r3]
13aa1580: 4c9d         	ldr	r4, [pc, #0x274]        @ 0x13aa17f8 <.text+0x17f8>
13aa1582: 2302         	movs	r3, #0x2
13aa1584: 6831         	ldr	r1, [r6]
13aa1586: 2500         	movs	r5, #0x0
13aa1588: 9302         	str	r3, [sp, #0x8]
13aa158a: 22c0         	movs	r2, #0xc0
13aa158c: 2319         	movs	r3, #0x19
13aa158e: 9500         	str	r5, [sp]
13aa1590: 9501         	str	r5, [sp, #0x4]
13aa1592: 9403         	str	r4, [sp, #0xc]
13aa1594: f000 fa94    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x528
13aa1598: 8822         	ldrh	r2, [r4]
13aa159a: 4b99         	ldr	r3, [pc, #0x264]        @ 0x13aa1800 <.text+0x1800>
13aa159c: 466f         	mov	r7, sp
13aa159e: 371a         	adds	r7, #0x1a
13aa15a0: 4013         	ands	r3, r2
13aa15a2: 803b         	strh	r3, [r7]
13aa15a4: 2800         	cmp	r0, #0x0
13aa15a6: dbdf         	blt	0x13aa1568 <.text+0x1568> @ imm = #-0x42
13aa15a8: 464a         	mov	r2, r9
13aa15aa: 6810         	ldr	r0, [r2]
13aa15ac: 6831         	ldr	r1, [r6]
13aa15ae: 2401         	movs	r4, #0x1
13aa15b0: 2240         	movs	r2, #0x40
13aa15b2: 2322         	movs	r3, #0x22
13aa15b4: 9400         	str	r4, [sp]
13aa15b6: 9501         	str	r5, [sp, #0x4]
13aa15b8: 9502         	str	r5, [sp, #0x8]
13aa15ba: 9503         	str	r5, [sp, #0xc]
13aa15bc: f000 fa80    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x500
13aa15c0: 2800         	cmp	r0, #0x0
13aa15c2: dbd1         	blt	0x13aa1568 <.text+0x1568> @ imm = #-0x5e
13aa15c4: 464b         	mov	r3, r9
13aa15c6: 6818         	ldr	r0, [r3]
13aa15c8: 8839         	ldrh	r1, [r7]
13aa15ca: f7ff feb3    	bl	0x13aa1334 <fn_13aa1334> @ imm = #-0x29a
13aa15ce: 2800         	cmp	r0, #0x0
13aa15d0: dbca         	blt	0x13aa1568 <.text+0x1568> @ imm = #-0x6c
13aa15d2: 464a         	mov	r2, r9
13aa15d4: 6810         	ldr	r0, [r2]
13aa15d6: 8839         	ldrh	r1, [r7]
13aa15d8: f7ff ff1c    	bl	0x13aa1414 <fn_13aa1414> @ imm = #-0x1c8
13aa15dc: 2800         	cmp	r0, #0x0
13aa15de: dbc3         	blt	0x13aa1568 <.text+0x1568> @ imm = #-0x7a
13aa15e0: 464b         	mov	r3, r9
13aa15e2: 6818         	ldr	r0, [r3]
13aa15e4: f7ff ff48    	bl	0x13aa1478 <fn_13aa1478> @ imm = #-0x170
13aa15e8: 464a         	mov	r2, r9
13aa15ea: 6810         	ldr	r0, [r2]
13aa15ec: 4985         	ldr	r1, [pc, #0x214]        @ 0x13aa1804 <.text+0x1804>
13aa15ee: f7ff fc7f    	bl	0x13aa0ef0 <fn_13aa0ef0> @ imm = #-0x702
13aa15f2: 2800         	cmp	r0, #0x0
13aa15f4: dbb8         	blt	0x13aa1568 <.text+0x1568> @ imm = #-0x90
13aa15f6: 464b         	mov	r3, r9
13aa15f8: 6818         	ldr	r0, [r3]
13aa15fa: 4b83         	ldr	r3, [pc, #0x20c]        @ 0x13aa1808 <.text+0x1808>
13aa15fc: 6831         	ldr	r1, [r6]
13aa15fe: 9300         	str	r3, [sp]
13aa1600: 230e         	movs	r3, #0xe
13aa1602: 9301         	str	r3, [sp, #0x4]
13aa1604: 2240         	movs	r2, #0x40
13aa1606: 2312         	movs	r3, #0x12
13aa1608: 9502         	str	r5, [sp, #0x8]
13aa160a: 9503         	str	r5, [sp, #0xc]
13aa160c: f000 fa58    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x4b0
13aa1610: 4649         	mov	r1, r9
13aa1612: 4648         	mov	r0, r9
13aa1614: 310c         	adds	r1, #0xc
13aa1616: f7ff fd09    	bl	0x13aa102c <fn_13aa102c> @ imm = #-0x5ee
13aa161a: 2800         	cmp	r0, #0x0
13aa161c: dba4         	blt	0x13aa1568 <.text+0x1568> @ imm = #-0xb8
13aa161e: 464a         	mov	r2, r9
13aa1620: 6815         	ldr	r5, [r2]
13aa1622: 883e         	ldrh	r6, [r7]
13aa1624: ab06         	add	r3, sp, #0x18
13aa1626: 2200         	movs	r2, #0x0
13aa1628: 1c28         	adds	r0, r5, #0x0
13aa162a: 1c31         	adds	r1, r6, #0x0
13aa162c: 4698         	mov	r8, r3
13aa162e: f7ff fbd3    	bl	0x13aa0dd8 <fn_13aa0dd8> @ imm = #-0x85a
13aa1632: 1e02         	subs	r2, r0, #0x0
13aa1634: da00         	bge	0x13aa1638 <.text+0x1638> @ imm = #0x0
13aa1636: e0c4         	b	0x13aa17c2 <.text+0x17c2> @ imm = #0x188
13aa1638: 4642         	mov	r2, r8
13aa163a: 8813         	ldrh	r3, [r2]
13aa163c: 0b5b         	lsrs	r3, r3, #0xd
13aa163e: 4223         	tst	r3, r4
13aa1640: d000         	beq	0x13aa1644 <.text+0x1644> @ imm = #0x0
13aa1642: e0a2         	b	0x13aa178a <.text+0x178a> @ imm = #0x144
13aa1644: 230a         	movs	r3, #0xa
13aa1646: 465a         	mov	r2, r11
13aa1648: 8113         	strh	r3, [r2, #0x8]
13aa164a: 4642         	mov	r2, r8
13aa164c: 8813         	ldrh	r3, [r2]
13aa164e: 2201         	movs	r2, #0x1
13aa1650: 0b1b         	lsrs	r3, r3, #0xc
13aa1652: 4013         	ands	r3, r2
13aa1654: d100         	bne	0x13aa1658 <.text+0x1658> @ imm = #0x0
13aa1656: e0a2         	b	0x13aa179e <.text+0x179e> @ imm = #0x144
13aa1658: 465b         	mov	r3, r11
13aa165a: 72da         	strb	r2, [r3, #0xb]
13aa165c: 4642         	mov	r2, r8
13aa165e: 8813         	ldrh	r3, [r2]
13aa1660: 2201         	movs	r2, #0x1
13aa1662: 0a1b         	lsrs	r3, r3, #0x8
13aa1664: 4013         	ands	r3, r2
13aa1666: d100         	bne	0x13aa166a <.text+0x166a> @ imm = #0x0
13aa1668: e0a2         	b	0x13aa17b0 <.text+0x17b0> @ imm = #0x144
13aa166a: 465b         	mov	r3, r11
13aa166c: 729a         	strb	r2, [r3, #0xa]
13aa166e: 466c         	mov	r4, sp
13aa1670: 3416         	adds	r4, #0x16
13aa1672: 2201         	movs	r2, #0x1
13aa1674: 1c28         	adds	r0, r5, #0x0
13aa1676: 1c31         	adds	r1, r6, #0x0
13aa1678: 1c23         	adds	r3, r4, #0x0
13aa167a: f7ff fbad    	bl	0x13aa0dd8 <fn_13aa0dd8> @ imm = #-0x8a6
13aa167e: 1e02         	subs	r2, r0, #0x0
13aa1680: da00         	bge	0x13aa1684 <.text+0x1684> @ imm = #0x0
13aa1682: e09e         	b	0x13aa17c2 <.text+0x17c2> @ imm = #0x13c
13aa1684: 8823         	ldrh	r3, [r4]
13aa1686: 041a         	lsls	r2, r3, #0x10
13aa1688: 2000         	movs	r0, #0x0
13aa168a: 2100         	movs	r1, #0x0
13aa168c: 2401         	movs	r4, #0x1
13aa168e: 0313         	lsls	r3, r2, #0xc
13aa1690: d501         	bpl	0x13aa1696 <.text+0x1696> @ imm = #0x2
13aa1692: 2040         	movs	r0, #0x40
13aa1694: 2140         	movs	r1, #0x40
13aa1696: 0f93         	lsrs	r3, r2, #0x1e
13aa1698: 4223         	tst	r3, r4
13aa169a: d002         	beq	0x13aa16a2 <.text+0x16a2> @ imm = #0x4
13aa169c: 2108         	movs	r1, #0x8
13aa169e: 4301         	orrs	r1, r0
13aa16a0: 1c08         	adds	r0, r1, #0x0
13aa16a2: 0f53         	lsrs	r3, r2, #0x1d
13aa16a4: 4223         	tst	r3, r4
13aa16a6: d002         	beq	0x13aa16ae <.text+0x16ae> @ imm = #0x4
13aa16a8: 2104         	movs	r1, #0x4
13aa16aa: 4301         	orrs	r1, r0
13aa16ac: 1c08         	adds	r0, r1, #0x0
13aa16ae: 0f13         	lsrs	r3, r2, #0x1c
13aa16b0: 4223         	tst	r3, r4
13aa16b2: d002         	beq	0x13aa16ba <.text+0x16ba> @ imm = #0x4
13aa16b4: 2102         	movs	r1, #0x2
13aa16b6: 4301         	orrs	r1, r0
13aa16b8: 1c08         	adds	r0, r1, #0x0
13aa16ba: 0ed3         	lsrs	r3, r2, #0x1b
13aa16bc: 4223         	tst	r3, r4
13aa16be: d07a         	beq	0x13aa17b6 <.text+0x17b6> @ imm = #0xf4
13aa16c0: 4320         	orrs	r0, r4
13aa16c2: 465a         	mov	r2, r11
13aa16c4: 6010         	str	r0, [r2]
13aa16c6: af05         	add	r7, sp, #0x14
13aa16c8: 2204         	movs	r2, #0x4
13aa16ca: 1c28         	adds	r0, r5, #0x0
13aa16cc: 1c31         	adds	r1, r6, #0x0
13aa16ce: 1c3b         	adds	r3, r7, #0x0
13aa16d0: f7ff fb82    	bl	0x13aa0dd8 <fn_13aa0dd8> @ imm = #-0x8fc
13aa16d4: 1e02         	subs	r2, r0, #0x0
13aa16d6: db74         	blt	0x13aa17c2 <.text+0x17c2> @ imm = #0xe8
13aa16d8: 4642         	mov	r2, r8
13aa16da: 8813         	ldrh	r3, [r2]
13aa16dc: 0b1b         	lsrs	r3, r3, #0xc
13aa16de: 2000         	movs	r0, #0x0
13aa16e0: 2100         	movs	r1, #0x0
13aa16e2: 4223         	tst	r3, r4
13aa16e4: d001         	beq	0x13aa16ea <.text+0x16ea> @ imm = #0x2
13aa16e6: 2040         	movs	r0, #0x40
13aa16e8: 2140         	movs	r1, #0x40
13aa16ea: 883b         	ldrh	r3, [r7]
13aa16ec: 041a         	lsls	r2, r3, #0x10
13aa16ee: 0e13         	lsrs	r3, r2, #0x18
13aa16f0: 4223         	tst	r3, r4
13aa16f2: d002         	beq	0x13aa16fa <.text+0x16fa> @ imm = #0x4
13aa16f4: 2108         	movs	r1, #0x8
13aa16f6: 4301         	orrs	r1, r0
13aa16f8: 1c08         	adds	r0, r1, #0x0
13aa16fa: 0dd3         	lsrs	r3, r2, #0x17
13aa16fc: 4223         	tst	r3, r4
13aa16fe: d002         	beq	0x13aa1706 <.text+0x1706> @ imm = #0x4
13aa1700: 2104         	movs	r1, #0x4
13aa1702: 4301         	orrs	r1, r0
13aa1704: 1c08         	adds	r0, r1, #0x0
13aa1706: 0d93         	lsrs	r3, r2, #0x16
13aa1708: 4223         	tst	r3, r4
13aa170a: d002         	beq	0x13aa1712 <.text+0x1712> @ imm = #0x4
13aa170c: 2102         	movs	r1, #0x2
13aa170e: 4301         	orrs	r1, r0
13aa1710: 1c08         	adds	r0, r1, #0x0
13aa1712: 0d53         	lsrs	r3, r2, #0x15
13aa1714: 4223         	tst	r3, r4
13aa1716: d051         	beq	0x13aa17bc <.text+0x17bc> @ imm = #0xa2
13aa1718: 4320         	orrs	r0, r4
13aa171a: 465b         	mov	r3, r11
13aa171c: 6058         	str	r0, [r3, #0x4]
13aa171e: 2200         	movs	r2, #0x0
13aa1720: 464b         	mov	r3, r9
13aa1722: 681e         	ldr	r6, [r3]
13aa1724: 4b35         	ldr	r3, [pc, #0xd4]         @ 0x13aa17fc <.text+0x17fc>
13aa1726: 1c30         	adds	r0, r6, #0x0
13aa1728: 6819         	ldr	r1, [r3]
13aa172a: 9200         	str	r2, [sp]
13aa172c: 9201         	str	r2, [sp, #0x4]
13aa172e: 9202         	str	r2, [sp, #0x8]
13aa1730: 9203         	str	r2, [sp, #0xc]
13aa1732: 230a         	movs	r3, #0xa
13aa1734: 2240         	movs	r2, #0x40
13aa1736: f000 f9c3    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x386
13aa173a: 2800         	cmp	r0, #0x0
13aa173c: db0f         	blt	0x13aa175e <.text+0x175e> @ imm = #0x1e
13aa173e: 466d         	mov	r5, sp
13aa1740: 2400         	movs	r4, #0x0
13aa1742: 3513         	adds	r5, #0x13
13aa1744: e005         	b	0x13aa1752 <.text+0x1752> @ imm = #0xa
13aa1746: 782b         	ldrb	r3, [r5]
13aa1748: 07da         	lsls	r2, r3, #0x1f
13aa174a: d508         	bpl	0x13aa175e <.text+0x175e> @ imm = #0x10
13aa174c: 3401         	adds	r4, #0x1
13aa174e: 2c63         	cmp	r4, #0x63
13aa1750: dc05         	bgt	0x13aa175e <.text+0x175e> @ imm = #0xa
13aa1752: 1c30         	adds	r0, r6, #0x0
13aa1754: 1c29         	adds	r1, r5, #0x0
13aa1756: f7ff fb25    	bl	0x13aa0da4 <fn_13aa0da4> @ imm = #-0x9b6
13aa175a: 2800         	cmp	r0, #0x0
13aa175c: daf3         	bge	0x13aa1746 <.text+0x1746> @ imm = #-0x1a
13aa175e: 4b2b         	ldr	r3, [pc, #0xac]         @ 0x13aa180c <.text+0x180c>
13aa1760: 2080         	movs	r0, #0x80
13aa1762: 681a         	ldr	r2, [r3]
13aa1764: 01c0         	lsls	r0, r0, #0x7
13aa1766: 2118         	movs	r1, #0x18
13aa1768: 4282         	cmp	r2, r0
13aa176a: d901         	bls	0x13aa1770 <.text+0x1770> @ imm = #0x2
13aa176c: 6018         	str	r0, [r3]
13aa176e: 1c02         	adds	r2, r0, #0x0
13aa1770: 2380         	movs	r3, #0x80
13aa1772: 015b         	lsls	r3, r3, #0x5
13aa1774: 429a         	cmp	r2, r3
13aa1776: d038         	beq	0x13aa17ea <.text+0x17ea> @ imm = #0x70
13aa1778: 429a         	cmp	r2, r3
13aa177a: d825         	bhi	0x13aa17c8 <.text+0x17c8> @ imm = #0x4a
13aa177c: 2380         	movs	r3, #0x80
13aa177e: 011b         	lsls	r3, r3, #0x4
13aa1780: 429a         	cmp	r2, r3
13aa1782: d029         	beq	0x13aa17d8 <.text+0x17d8> @ imm = #0x52
13aa1784: 200f         	movs	r0, #0xf
13aa1786: 4240         	rsbs	r0, r0, #0
13aa1788: e6ee         	b	0x13aa1568 <.text+0x1568> @ imm = #-0x224
13aa178a: 2364         	movs	r3, #0x64
13aa178c: 465a         	mov	r2, r11
13aa178e: 8113         	strh	r3, [r2, #0x8]
13aa1790: 4642         	mov	r2, r8
13aa1792: 8813         	ldrh	r3, [r2]
13aa1794: 2201         	movs	r2, #0x1
13aa1796: 0b1b         	lsrs	r3, r3, #0xc
13aa1798: 4013         	ands	r3, r2
13aa179a: d000         	beq	0x13aa179e <.text+0x179e> @ imm = #0x0
13aa179c: e75c         	b	0x13aa1658 <.text+0x1658> @ imm = #-0x148
13aa179e: 465a         	mov	r2, r11
13aa17a0: 72d3         	strb	r3, [r2, #0xb]
13aa17a2: 4642         	mov	r2, r8
13aa17a4: 8813         	ldrh	r3, [r2]
13aa17a6: 2201         	movs	r2, #0x1
13aa17a8: 0a1b         	lsrs	r3, r3, #0x8
13aa17aa: 4013         	ands	r3, r2
13aa17ac: d000         	beq	0x13aa17b0 <.text+0x17b0> @ imm = #0x0
13aa17ae: e75c         	b	0x13aa166a <.text+0x166a> @ imm = #-0x148
13aa17b0: 465a         	mov	r2, r11
13aa17b2: 7293         	strb	r3, [r2, #0xa]
13aa17b4: e75b         	b	0x13aa166e <.text+0x166e> @ imm = #-0x14a
13aa17b6: 465b         	mov	r3, r11
13aa17b8: 6019         	str	r1, [r3]
13aa17ba: e784         	b	0x13aa16c6 <.text+0x16c6> @ imm = #-0xf8
13aa17bc: 465a         	mov	r2, r11
13aa17be: 6051         	str	r1, [r2, #0x4]
13aa17c0: e7ad         	b	0x13aa171e <.text+0x171e> @ imm = #-0xa6
13aa17c2: 1e10         	subs	r0, r2, #0x0
13aa17c4: d0ac         	beq	0x13aa1720 <.text+0x1720> @ imm = #-0xa8
13aa17c6: e6cf         	b	0x13aa1568 <.text+0x1568> @ imm = #-0x262
13aa17c8: 2380         	movs	r3, #0x80
13aa17ca: 019b         	lsls	r3, r3, #0x6
13aa17cc: 429a         	cmp	r2, r3
13aa17ce: d00f         	beq	0x13aa17f0 <.text+0x17f0> @ imm = #0x1e
13aa17d0: 4282         	cmp	r2, r0
13aa17d2: d1d7         	bne	0x13aa1784 <.text+0x1784> @ imm = #-0x52
13aa17d4: 21c6         	movs	r1, #0xc6
13aa17d6: 0089         	lsls	r1, r1, #0x2
13aa17d8: 464b         	mov	r3, r9
13aa17da: 6818         	ldr	r0, [r3]
13aa17dc: 2380         	movs	r3, #0x80
13aa17de: 4319         	orrs	r1, r3
13aa17e0: 0409         	lsls	r1, r1, #0x10
13aa17e2: 0c09         	lsrs	r1, r1, #0x10
13aa17e4: f7ff fb5a    	bl	0x13aa0e9c <fn_13aa0e9c> @ imm = #-0x94c
13aa17e8: e6be         	b	0x13aa1568 <.text+0x1568> @ imm = #-0x284
13aa17ea: 218c         	movs	r1, #0x8c
13aa17ec: 0049         	lsls	r1, r1, #0x1
13aa17ee: e7f3         	b	0x13aa17d8 <.text+0x17d8> @ imm = #-0x1a
13aa17f0: 2186         	movs	r1, #0x86
13aa17f2: 0089         	lsls	r1, r1, #0x2
13aa17f4: e7f0         	b	0x13aa17d8 <.text+0x17d8> @ imm = #-0x20
13aa17f6: 0000         	movs	r0, r0
13aa17f8: 13aa         	asrs	r2, r5, #0xe
13aa17fa: 8120         	strh	r0, [r4, #0x8]
13aa17fc: 13ab         	asrs	r3, r5, #0xe
13aa17fe: 0188         	lsls	r0, r1, #0x6
13aa1800: 0000         	movs	r0, r0
13aa1802: 1f1f         	subs	r7, r3, #0x4
13aa1804: 0000         	movs	r0, r0
13aa1806: 0336         	lsls	r6, r6, #0xc
13aa1808: 0000         	movs	r0, r0
13aa180a: 0c15         	lsrs	r5, r2, #0x10
13aa180c: 13ab         	asrs	r3, r5, #0xe
13aa180e: 0140         	lsls	r0, r0, #0x5
13aa1810: b530         	push	{r4, r5, lr}
13aa1812: 2301         	movs	r3, #0x1
13aa1814: 425b         	rsbs	r3, r3, #0
13aa1816: 1c04         	adds	r4, r0, #0x0
13aa1818: 222c         	movs	r2, #0x2c
13aa181a: c008         	stm	r0!, {r3}
13aa181c: 2100         	movs	r1, #0x0
13aa181e: f000 fd4f    	bl	0x13aa22c0 <fn_13aa22c0> @ imm = #0xa9e
13aa1822: 2300         	movs	r3, #0x0
13aa1824: 6323         	str	r3, [r4, #0x30]
13aa1826: 6363         	str	r3, [r4, #0x34]
13aa1828: 63a3         	str	r3, [r4, #0x38]
13aa182a: 63e3         	str	r3, [r4, #0x3c]
13aa182c: 4b0f         	ldr	r3, [pc, #0x3c]         @ 0x13aa186c <.text+0x186c>
13aa182e: 681b         	ldr	r3, [r3]
13aa1830: 4a0f         	ldr	r2, [pc, #0x3c]         @ 0x13aa1870 <.text+0x1870>
13aa1832: 6023         	str	r3, [r4]
13aa1834: 6813         	ldr	r3, [r2]
13aa1836: 2b00         	cmp	r3, #0x0
13aa1838: d108         	bne	0x13aa184c <.text+0x184c> @ imm = #0x10
13aa183a: 4b0e         	ldr	r3, [pc, #0x38]         @ 0x13aa1874 <.text+0x1874>
13aa183c: 6363         	str	r3, [r4, #0x34]
13aa183e: 2301         	movs	r3, #0x1
13aa1840: 6013         	str	r3, [r2]
13aa1842: 2500         	movs	r5, #0x0
13aa1844: 1c28         	adds	r0, r5, #0x0
13aa1846: bc30         	pop	{r4, r5}
13aa1848: bc02         	pop	{r1}
13aa184a: 4708         	bx	r1
13aa184c: 6b23         	ldr	r3, [r4, #0x30]
13aa184e: 2516         	movs	r5, #0x16
13aa1850: 426d         	rsbs	r5, r5, #0
13aa1852: 2b00         	cmp	r3, #0x0
13aa1854: d106         	bne	0x13aa1864 <.text+0x1864> @ imm = #0xc
13aa1856: 6823         	ldr	r3, [r4]
13aa1858: 2b00         	cmp	r3, #0x0
13aa185a: dbf3         	blt	0x13aa1844 <.text+0x1844> @ imm = #-0x1a
13aa185c: 6820         	ldr	r0, [r4]
13aa185e: f001 f8ff    	bl	0x13aa2a60 <ios_close> @ imm = #0x11fe
13aa1862: e7ef         	b	0x13aa1844 <.text+0x1844> @ imm = #-0x22
13aa1864: 6b20         	ldr	r0, [r4, #0x30]
13aa1866: f001 f8c7    	bl	0x13aa29f8 <sc_37> @ imm = #0x118e
13aa186a: e7f4         	b	0x13aa1856 <.text+0x1856> @ imm = #-0x18
13aa186c: 13ab         	asrs	r3, r5, #0xe
13aa186e: 0184         	lsls	r4, r0, #0x6
13aa1870: 13aa         	asrs	r2, r5, #0xe
13aa1872: 4100         	asrs	r0, r0
13aa1874: 13aa         	asrs	r2, r5, #0xe
13aa1876: 4120         	asrs	r0, r4
13aa1878: b510         	push	{r4, lr}
13aa187a: 213c         	movs	r1, #0x3c
13aa187c: 6800         	ldr	r0, [r0]
13aa187e: f7ff fb4d    	bl	0x13aa0f1c <fn_13aa0f1c> @ imm = #-0x966
13aa1882: 1c04         	adds	r4, r0, #0x0
13aa1884: 4803         	ldr	r0, [pc, #0xc]          @ 0x13aa1894 <.text+0x1894>
13aa1886: f000 fdb5    	bl	0x13aa23f4 <fn_13aa23f4> @ imm = #0xb6a
13aa188a: 1c20         	adds	r0, r4, #0x0
13aa188c: bc10         	pop	{r4}
13aa188e: bc02         	pop	{r1}
13aa1890: 4708         	bx	r1
13aa1892: 0000         	movs	r0, r0
13aa1894: 0001         	movs	r1, r0
13aa1896: d4c0         	bmi	0x13aa181a <.text+0x181a> @ imm = #-0x80
13aa1898: b530         	push	{r4, r5, lr}
13aa189a: 4d0a         	ldr	r5, [pc, #0x28]         @ 0x13aa18c4 <.text+0x18c4>
13aa189c: 4c0a         	ldr	r4, [pc, #0x28]         @ 0x13aa18c8 <.text+0x18c8>
13aa189e: 6829         	ldr	r1, [r5]
13aa18a0: 6820         	ldr	r0, [r4]
13aa18a2: 2282         	movs	r2, #0x82
13aa18a4: f000 f9a8    	bl	0x13aa1bf8 <fn_13aa1bf8> @ imm = #0x350
13aa18a8: 6829         	ldr	r1, [r5]
13aa18aa: 6820         	ldr	r0, [r4]
13aa18ac: 2203         	movs	r2, #0x3
13aa18ae: f000 f9a3    	bl	0x13aa1bf8 <fn_13aa1bf8> @ imm = #0x346
13aa18b2: 6829         	ldr	r1, [r5]
13aa18b4: 6820         	ldr	r0, [r4]
13aa18b6: 2281         	movs	r2, #0x81
13aa18b8: f000 f99e    	bl	0x13aa1bf8 <fn_13aa1bf8> @ imm = #0x33c
13aa18bc: bc30         	pop	{r4, r5}
13aa18be: bc01         	pop	{r0}
13aa18c0: 4700         	bx	r0
13aa18c2: 0000         	movs	r0, r0
13aa18c4: 13ab         	asrs	r3, r5, #0xe
13aa18c6: 0188         	lsls	r0, r1, #0x6
13aa18c8: 13ab         	asrs	r3, r5, #0xe
13aa18ca: 0184         	lsls	r4, r0, #0x6
13aa18cc: b570         	push	{r4, r5, r6, lr}
13aa18ce: 4b21         	ldr	r3, [pc, #0x84]         @ 0x13aa1954 <.text+0x1954>
13aa18d0: b085         	sub	sp, #0x14
13aa18d2: 6819         	ldr	r1, [r3]
13aa18d4: 4c20         	ldr	r4, [pc, #0x80]         @ 0x13aa1958 <.text+0x1958>
13aa18d6: 2200         	movs	r2, #0x0
13aa18d8: 2302         	movs	r3, #0x2
13aa18da: 1c05         	adds	r5, r0, #0x0
13aa18dc: 6800         	ldr	r0, [r0]
13aa18de: 9200         	str	r2, [sp]
13aa18e0: 9201         	str	r2, [sp, #0x4]
13aa18e2: 9302         	str	r3, [sp, #0x8]
13aa18e4: 22c0         	movs	r2, #0xc0
13aa18e6: 231a         	movs	r3, #0x1a
13aa18e8: 9403         	str	r4, [sp, #0xc]
13aa18ea: f000 f8e9    	bl	0x13aa1ac0 <fn_13aa1ac0> @ imm = #0x1d2
13aa18ee: 8823         	ldrh	r3, [r4]
13aa18f0: 7862         	ldrb	r2, [r4, #0x1]
13aa18f2: 466e         	mov	r6, sp
13aa18f4: 0212         	lsls	r2, r2, #0x8
13aa18f6: 0a1b         	lsrs	r3, r3, #0x8
13aa18f8: 3612         	adds	r6, #0x12
13aa18fa: 431a         	orrs	r2, r3
13aa18fc: 2800         	cmp	r0, #0x0
13aa18fe: db25         	blt	0x13aa194c <.text+0x194c> @ imm = #0x4a
13aa1900: 4916         	ldr	r1, [pc, #0x58]         @ 0x13aa195c <.text+0x195c>
13aa1902: 6828         	ldr	r0, [r5]
13aa1904: 4011         	ands	r1, r2
13aa1906: 8031         	strh	r1, [r6]
13aa1908: f7ff faf2    	bl	0x13aa0ef0 <fn_13aa0ef0> @ imm = #-0xa1c
13aa190c: 2800         	cmp	r0, #0x0
13aa190e: db1e         	blt	0x13aa194e <.text+0x194e> @ imm = #0x3c
13aa1910: ac04         	add	r4, sp, #0x10
13aa1912: 6828         	ldr	r0, [r5]
13aa1914: 1c21         	adds	r1, r4, #0x0
13aa1916: f7ff faa3    	bl	0x13aa0e60 <fn_13aa0e60> @ imm = #-0xaba
13aa191a: 2800         	cmp	r0, #0x0
13aa191c: db17         	blt	0x13aa194e <.text+0x194e> @ imm = #0x2e
13aa191e: 8821         	ldrh	r1, [r4]
13aa1920: 2380         	movs	r3, #0x80
13aa1922: 4399         	bics	r1, r3
13aa1924: 8021         	strh	r1, [r4]
13aa1926: 0409         	lsls	r1, r1, #0x10
13aa1928: 6828         	ldr	r0, [r5]
13aa192a: 0c09         	lsrs	r1, r1, #0x10
13aa192c: f7ff fab6    	bl	0x13aa0e9c <fn_13aa0e9c> @ imm = #-0xa94
13aa1930: 2800         	cmp	r0, #0x0
13aa1932: db0c         	blt	0x13aa194e <.text+0x194e> @ imm = #0x18
13aa1934: 6828         	ldr	r0, [r5]
13aa1936: 214c         	movs	r1, #0x4c
13aa1938: f7ff faf0    	bl	0x13aa0f1c <fn_13aa0f1c> @ imm = #-0xa20
13aa193c: 2800         	cmp	r0, #0x0
13aa193e: db06         	blt	0x13aa194e <.text+0x194e> @ imm = #0xc
13aa1940: 2200         	movs	r2, #0x0
13aa1942: 1c10         	adds	r0, r2, #0x0
13aa1944: b005         	add	sp, #0x14
13aa1946: bc70         	pop	{r4, r5, r6}
13aa1948: bc02         	pop	{r1}
13aa194a: 4708         	bx	r1
13aa194c: 8032         	strh	r2, [r6]
13aa194e: 2215         	movs	r2, #0x15
13aa1950: 4252         	rsbs	r2, r2, #0
13aa1952: e7f6         	b	0x13aa1942 <.text+0x1942> @ imm = #-0x14
13aa1954: 13ab         	asrs	r3, r5, #0xe
13aa1956: 0188         	lsls	r0, r1, #0x6
13aa1958: 13aa         	asrs	r2, r5, #0xe
13aa195a: 8120         	strh	r0, [r4, #0x8]
13aa195c: ffff feff    	<unknown>
13aa1960: b530         	push	{r4, r5, lr}
13aa1962: 6803         	ldr	r3, [r0]
13aa1964: 1c04         	adds	r4, r0, #0x0
13aa1966: 2500         	movs	r5, #0x0
13aa1968: 2b00         	cmp	r3, #0x0
13aa196a: db01         	blt	0x13aa1970 <.text+0x1970> @ imm = #0x2
13aa196c: f7ff ff94    	bl	0x13aa1898 <fn_13aa1898> @ imm = #-0xd8
13aa1970: 4b03         	ldr	r3, [pc, #0xc]          @ 0x13aa1980 <.text+0x1980>
13aa1972: 2000         	movs	r0, #0x0
13aa1974: 6365         	str	r5, [r4, #0x34]
13aa1976: 601d         	str	r5, [r3]
13aa1978: 6325         	str	r5, [r4, #0x30]
13aa197a: bc30         	pop	{r4, r5}
13aa197c: bc02         	pop	{r1}
13aa197e: 4708         	bx	r1
13aa1980: 13aa         	asrs	r2, r5, #0xe
13aa1982: 4100         	asrs	r0, r0
13aa1984: b500         	push	{lr}
13aa1986: 4b08         	ldr	r3, [pc, #0x20]         @ 0x13aa19a8 <.text+0x19a8>
13aa1988: b084         	sub	sp, #0x10
13aa198a: 9300         	str	r3, [sp]
13aa198c: 23c0         	movs	r3, #0xc0
13aa198e: 005b         	lsls	r3, r3, #0x1
13aa1990: 9301         	str	r3, [sp, #0x4]
13aa1992: 4b06         	ldr	r3, [pc, #0x18]         @ 0x13aa19ac <.text+0x19ac>
13aa1994: 9102         	str	r1, [sp, #0x8]
13aa1996: 9303         	str	r3, [sp, #0xc]
13aa1998: 2101         	movs	r1, #0x1
13aa199a: 2200         	movs	r2, #0x0
13aa199c: 2300         	movs	r3, #0x0
13aa199e: f001 f86b    	bl	0x13aa2a78 <ios_ioctl_async> @ imm = #0x10d6
13aa19a2: b004         	add	sp, #0x10
13aa19a4: bc02         	pop	{r1}
13aa19a6: 4708         	bx	r1
13aa19a8: 13ab         	asrs	r3, r5, #0xe
13aa19aa: 0440         	lsls	r0, r0, #0x11
13aa19ac: 13ab         	asrs	r3, r5, #0xe
13aa19ae: 03a0         	lsls	r0, r4, #0xe
13aa19b0: b5f0         	push	{r4, r5, r6, r7, lr}
13aa19b2: 4657         	mov	r7, r10
13aa19b4: 4646         	mov	r6, r8
13aa19b6: b4c0         	push	{r6, r7}
13aa19b8: 1c06         	adds	r6, r0, #0x0
13aa19ba: 483b         	ldr	r0, [pc, #0xec]         @ 0x13aa1aa8 <.text+0x1aa8>
13aa19bc: b082         	sub	sp, #0x8
13aa19be: 1c14         	adds	r4, r2, #0x0
13aa19c0: 2700         	movs	r7, #0x0
13aa19c2: 4281         	cmp	r1, r0
13aa19c4: d010         	beq	0x13aa19e8 <.text+0x19e8> @ imm = #0x20
13aa19c6: 2704         	movs	r7, #0x4
13aa19c8: 2300         	movs	r3, #0x0
13aa19ca: 1c30         	adds	r0, r6, #0x0
13aa19cc: 2106         	movs	r1, #0x6
13aa19ce: 2200         	movs	r2, #0x0
13aa19d0: 9300         	str	r3, [sp]
13aa19d2: 9301         	str	r3, [sp, #0x4]
13aa19d4: f001 f854    	bl	0x13aa2a80 <ios_ioctl> @ imm = #0x10a8
13aa19d8: 1c38         	adds	r0, r7, #0x0
13aa19da: b002         	add	sp, #0x8
13aa19dc: bc18         	pop	{r3, r4}
13aa19de: 4698         	mov	r8, r3
13aa19e0: 46a2         	mov	r10, r4
13aa19e2: bcf0         	pop	{r4, r5, r6, r7}
13aa19e4: bc02         	pop	{r1}
13aa19e6: 4708         	bx	r1
13aa19e8: 7853         	ldrb	r3, [r2, #0x1]
13aa19ea: 061b         	lsls	r3, r3, #0x18
13aa19ec: 2b00         	cmp	r3, #0x0
13aa19ee: d145         	bne	0x13aa1a7c <.text+0x1a7c> @ imm = #0x8a
13aa19f0: 6843         	ldr	r3, [r0, #0x4]
13aa19f2: 3b01         	subs	r3, #0x1
13aa19f4: 492d         	ldr	r1, [pc, #0xb4]         @ 0x13aa1aac <.text+0x1aac>
13aa19f6: 6043         	str	r3, [r0, #0x4]
13aa19f8: 3301         	adds	r3, #0x1
13aa19fa: d0e5         	beq	0x13aa19c8 <.text+0x19c8> @ imm = #-0x36
13aa19fc: 4a2c         	ldr	r2, [pc, #0xb0]         @ 0x13aa1ab0 <.text+0x1ab0>
13aa19fe: 4b2d         	ldr	r3, [pc, #0xb4]         @ 0x13aa1ab4 <.text+0x1ab4>
13aa1a00: 2500         	movs	r5, #0x0
13aa1a02: 4690         	mov	r8, r2
13aa1a04: 469a         	mov	r10, r3
13aa1a06: e005         	b	0x13aa1a14 <.text+0x1a14> @ imm = #0xa
13aa1a08: 6843         	ldr	r3, [r0, #0x4]
13aa1a0a: 3b01         	subs	r3, #0x1
13aa1a0c: 310c         	adds	r1, #0xc
13aa1a0e: 6043         	str	r3, [r0, #0x4]
13aa1a10: 3301         	adds	r3, #0x1
13aa1a12: d0d9         	beq	0x13aa19c8 <.text+0x19c8> @ imm = #-0x4e
13aa1a14: 684a         	ldr	r2, [r1, #0x4]
13aa1a16: 4b28         	ldr	r3, [pc, #0xa0]         @ 0x13aa1ab8 <.text+0x1ab8>
13aa1a18: 429a         	cmp	r2, r3
13aa1a1a: d1f5         	bne	0x13aa1a08 <.text+0x1a08> @ imm = #-0x16
13aa1a1c: 60a6         	str	r6, [r4, #0x8]
13aa1a1e: 4a27         	ldr	r2, [pc, #0x9c]         @ 0x13aa1abc <.text+0x1abc>
13aa1a20: 680b         	ldr	r3, [r1]
13aa1a22: 4013         	ands	r3, r2
13aa1a24: 60e3         	str	r3, [r4, #0xc]
13aa1a26: 68e3         	ldr	r3, [r4, #0xc]
13aa1a28: 4642         	mov	r2, r8
13aa1a2a: 6013         	str	r3, [r2]
13aa1a2c: 1c30         	adds	r0, r6, #0x0
13aa1a2e: 2104         	movs	r1, #0x4
13aa1a30: 2320         	movs	r3, #0x20
13aa1a32: 9500         	str	r5, [sp]
13aa1a34: 9501         	str	r5, [sp, #0x4]
13aa1a36: f001 f823    	bl	0x13aa2a80 <ios_ioctl> @ imm = #0x1046
13aa1a3a: 1e05         	subs	r5, r0, #0x0
13aa1a3c: d1c4         	bne	0x13aa19c8 <.text+0x19c8> @ imm = #-0x78
13aa1a3e: 68e3         	ldr	r3, [r4, #0xc]
13aa1a40: 4642         	mov	r2, r8
13aa1a42: 6013         	str	r3, [r2]
13aa1a44: 2301         	movs	r3, #0x1
13aa1a46: 6093         	str	r3, [r2, #0x8]
13aa1a48: 2110         	movs	r1, #0x10
13aa1a4a: 2320         	movs	r3, #0x20
13aa1a4c: 1c30         	adds	r0, r6, #0x0
13aa1a4e: 9500         	str	r5, [sp]
13aa1a50: 9501         	str	r5, [sp, #0x4]
13aa1a52: f001 f815    	bl	0x13aa2a80 <ios_ioctl> @ imm = #0x102a
13aa1a56: 68e3         	ldr	r3, [r4, #0xc]
13aa1a58: 4642         	mov	r2, r8
13aa1a5a: 6013         	str	r3, [r2]
13aa1a5c: 4653         	mov	r3, r10
13aa1a5e: 7215         	strb	r5, [r2, #0x8]
13aa1a60: 9300         	str	r3, [sp]
13aa1a62: 23c0         	movs	r3, #0xc0
13aa1a64: 9301         	str	r3, [sp, #0x4]
13aa1a66: 1c30         	adds	r0, r6, #0x0
13aa1a68: 2320         	movs	r3, #0x20
13aa1a6a: 2103         	movs	r1, #0x3
13aa1a6c: f001 f808    	bl	0x13aa2a80 <ios_ioctl> @ imm = #0x1010
13aa1a70: 4652         	mov	r2, r10
13aa1a72: 6853         	ldr	r3, [r2, #0x4]
13aa1a74: 2b00         	cmp	r3, #0x0
13aa1a76: d115         	bne	0x13aa1aa4 <.text+0x1aa4> @ imm = #0x2a
13aa1a78: 2701         	movs	r7, #0x1
13aa1a7a: e7a5         	b	0x13aa19c8 <.text+0x19c8> @ imm = #-0xb6
13aa1a7c: 6843         	ldr	r3, [r0, #0x4]
13aa1a7e: 3b01         	subs	r3, #0x1
13aa1a80: 490a         	ldr	r1, [pc, #0x28]         @ 0x13aa1aac <.text+0x1aac>
13aa1a82: 6043         	str	r3, [r0, #0x4]
13aa1a84: 3301         	adds	r3, #0x1
13aa1a86: d00b         	beq	0x13aa1aa0 <.text+0x1aa0> @ imm = #0x16
13aa1a88: 4d0c         	ldr	r5, [pc, #0x30]         @ 0x13aa1abc <.text+0x1abc>
13aa1a8a: 680b         	ldr	r3, [r1]
13aa1a8c: 68e2         	ldr	r2, [r4, #0xc]
13aa1a8e: 402b         	ands	r3, r5
13aa1a90: 4293         	cmp	r3, r2
13aa1a92: d099         	beq	0x13aa19c8 <.text+0x19c8> @ imm = #-0xce
13aa1a94: 6843         	ldr	r3, [r0, #0x4]
13aa1a96: 3b01         	subs	r3, #0x1
13aa1a98: 310c         	adds	r1, #0xc
13aa1a9a: 6043         	str	r3, [r0, #0x4]
13aa1a9c: 3301         	adds	r3, #0x1
13aa1a9e: d1f4         	bne	0x13aa1a8a <.text+0x1a8a> @ imm = #-0x18
13aa1aa0: 2703         	movs	r7, #0x3
13aa1aa2: e791         	b	0x13aa19c8 <.text+0x19c8> @ imm = #-0xde
13aa1aa4: 2702         	movs	r7, #0x2
13aa1aa6: e78f         	b	0x13aa19c8 <.text+0x19c8> @ imm = #-0xe2
13aa1aa8: 13ab         	asrs	r3, r5, #0xe
13aa1aaa: 03a0         	lsls	r0, r4, #0xe
13aa1aac: 13ab         	asrs	r3, r5, #0xe
13aa1aae: 0440         	lsls	r0, r0, #0x11
13aa1ab0: 13ab         	asrs	r3, r5, #0xe
13aa1ab2: 0220         	lsls	r0, r4, #0x8
13aa1ab4: 13ab         	asrs	r3, r5, #0xe
13aa1ab6: 0240         	lsls	r0, r0, #0x9
13aa1ab8: 0b95         	lsrs	r5, r2, #0xe
13aa1aba: 7720         	strb	r0, [r4, #0x1c]
13aa1abc: 00ff         	lsls	r7, r7, #0x3
13aa1abe: ffff b570    	<unknown>
13aa1ac2: 4d17         	ldr	r5, [pc, #0x5c]         @ 0x13aa1b20 <.text+0x1b20>
13aa1ac4: 0612         	lsls	r2, r2, #0x18
13aa1ac6: b081         	sub	sp, #0x4
13aa1ac8: 0e12         	lsrs	r2, r2, #0x18
13aa1aca: 9c08         	ldr	r4, [sp, #0x20]
13aa1acc: 1c06         	adds	r6, r0, #0x0
13aa1ace: 9807         	ldr	r0, [sp, #0x1c]
13aa1ad0: 722a         	strb	r2, [r5, #0x8]
13aa1ad2: 726b         	strb	r3, [r5, #0x9]
13aa1ad4: 9b05         	ldr	r3, [sp, #0x14]
13aa1ad6: 816b         	strh	r3, [r5, #0xa]
13aa1ad8: 9b06         	ldr	r3, [sp, #0x18]
13aa1ada: 0400         	lsls	r0, r0, #0x10
13aa1adc: 0c00         	lsrs	r0, r0, #0x10
13aa1ade: 81ab         	strh	r3, [r5, #0xc]
13aa1ae0: 0612         	lsls	r2, r2, #0x18
13aa1ae2: 2340         	movs	r3, #0x40
13aa1ae4: 6029         	str	r1, [r5]
13aa1ae6: 81e8         	strh	r0, [r5, #0xe]
13aa1ae8: 612c         	str	r4, [r5, #0x10]
13aa1aea: 622d         	str	r5, [r5, #0x20]
13aa1aec: 626b         	str	r3, [r5, #0x24]
13aa1aee: 62ac         	str	r4, [r5, #0x28]
13aa1af0: 62e8         	str	r0, [r5, #0x2c]
13aa1af2: 2a00         	cmp	r2, #0x0
13aa1af4: db0c         	blt	0x13aa1b10 <.text+0x1b10> @ imm = #0x18
13aa1af6: 1c2b         	adds	r3, r5, #0x0
13aa1af8: 3320         	adds	r3, #0x20
13aa1afa: 9300         	str	r3, [sp]
13aa1afc: 1c30         	adds	r0, r6, #0x0
13aa1afe: 2112         	movs	r1, #0x12
13aa1b00: 2202         	movs	r2, #0x2
13aa1b02: 2300         	movs	r3, #0x0
13aa1b04: f000 ff74    	bl	0x13aa29f0 <ios_ioctlv> @ imm = #0xee8
13aa1b08: b001         	add	sp, #0x4
13aa1b0a: bc70         	pop	{r4, r5, r6}
13aa1b0c: bc02         	pop	{r1}
13aa1b0e: 4708         	bx	r1
13aa1b10: 1c2b         	adds	r3, r5, #0x0
13aa1b12: 3320         	adds	r3, #0x20
13aa1b14: 9300         	str	r3, [sp]
13aa1b16: 1c30         	adds	r0, r6, #0x0
13aa1b18: 2112         	movs	r1, #0x12
13aa1b1a: 2201         	movs	r2, #0x1
13aa1b1c: 2301         	movs	r3, #0x1
13aa1b1e: e7f1         	b	0x13aa1b04 <.text+0x1b04> @ imm = #-0x1e
13aa1b20: 13ab         	asrs	r3, r5, #0xe
13aa1b22: 01e0         	lsls	r0, r4, #0x7
13aa1b24: b530         	push	{r4, r5, lr}
13aa1b26: b081         	sub	sp, #0x4
13aa1b28: 1c05         	adds	r5, r0, #0x0
13aa1b2a: 9804         	ldr	r0, [sp, #0x10]
13aa1b2c: 4c12         	ldr	r4, [pc, #0x48]         @ 0x13aa1b78 <.text+0x1b78>
13aa1b2e: 0600         	lsls	r0, r0, #0x18
13aa1b30: 0e00         	lsrs	r0, r0, #0x18
13aa1b32: 041b         	lsls	r3, r3, #0x10
13aa1b34: 0c1b         	lsrs	r3, r3, #0x10
13aa1b36: 6021         	str	r1, [r4]
13aa1b38: 73a0         	strb	r0, [r4, #0xe]
13aa1b3a: 2140         	movs	r1, #0x40
13aa1b3c: 0600         	lsls	r0, r0, #0x18
13aa1b3e: 60a2         	str	r2, [r4, #0x8]
13aa1b40: 81a3         	strh	r3, [r4, #0xc]
13aa1b42: 6224         	str	r4, [r4, #0x20]
13aa1b44: 6261         	str	r1, [r4, #0x24]
13aa1b46: 62a2         	str	r2, [r4, #0x28]
13aa1b48: 62e3         	str	r3, [r4, #0x2c]
13aa1b4a: 2800         	cmp	r0, #0x0
13aa1b4c: db0c         	blt	0x13aa1b68 <.text+0x1b68> @ imm = #0x18
13aa1b4e: 1c23         	adds	r3, r4, #0x0
13aa1b50: 3320         	adds	r3, #0x20
13aa1b52: 9300         	str	r3, [sp]
13aa1b54: 1c28         	adds	r0, r5, #0x0
13aa1b56: 2113         	movs	r1, #0x13
13aa1b58: 2202         	movs	r2, #0x2
13aa1b5a: 2300         	movs	r3, #0x0
13aa1b5c: f000 ff48    	bl	0x13aa29f0 <ios_ioctlv> @ imm = #0xe90
13aa1b60: b001         	add	sp, #0x4
13aa1b62: bc30         	pop	{r4, r5}
13aa1b64: bc02         	pop	{r1}
13aa1b66: 4708         	bx	r1
13aa1b68: 1c23         	adds	r3, r4, #0x0
13aa1b6a: 3320         	adds	r3, #0x20
13aa1b6c: 9300         	str	r3, [sp]
13aa1b6e: 1c28         	adds	r0, r5, #0x0
13aa1b70: 2113         	movs	r1, #0x13
13aa1b72: 2201         	movs	r2, #0x1
13aa1b74: 2301         	movs	r3, #0x1
13aa1b76: e7f1         	b	0x13aa1b5c <.text+0x1b5c> @ imm = #-0x1e
13aa1b78: 13ab         	asrs	r3, r5, #0xe
13aa1b7a: 0400         	lsls	r0, r0, #0x10
13aa1b7c: b570         	push	{r4, r5, r6, lr}
13aa1b7e: b081         	sub	sp, #0x4
13aa1b80: 1c1d         	adds	r5, r3, #0x0
13aa1b82: 9b05         	ldr	r3, [sp, #0x14]
13aa1b84: 061b         	lsls	r3, r3, #0x18
13aa1b86: 0e1b         	lsrs	r3, r3, #0x18
13aa1b88: 1c06         	adds	r6, r0, #0x0
13aa1b8a: 1c08         	adds	r0, r1, #0x0
13aa1b8c: 0619         	lsls	r1, r3, #0x18
13aa1b8e: 1c14         	adds	r4, r2, #0x0
13aa1b90: 2900         	cmp	r1, #0x0
13aa1b92: db18         	blt	0x13aa1bc6 <.text+0x1bc6> @ imm = #0x30
13aa1b94: 4a16         	ldr	r2, [pc, #0x58]         @ 0x13aa1bf0 <.text+0x1bf0>
13aa1b96: 7493         	strb	r3, [r2, #0x12]
13aa1b98: 2340         	movs	r3, #0x40
13aa1b9a: 6010         	str	r0, [r2]
13aa1b9c: 6094         	str	r4, [r2, #0x8]
13aa1b9e: 60d5         	str	r5, [r2, #0xc]
13aa1ba0: 6212         	str	r2, [r2, #0x20]
13aa1ba2: 6253         	str	r3, [r2, #0x24]
13aa1ba4: 6294         	str	r4, [r2, #0x28]
13aa1ba6: 62d5         	str	r5, [r2, #0x2c]
13aa1ba8: 2900         	cmp	r1, #0x0
13aa1baa: db18         	blt	0x13aa1bde <.text+0x1bde> @ imm = #0x30
13aa1bac: 1c13         	adds	r3, r2, #0x0
13aa1bae: 3320         	adds	r3, #0x20
13aa1bb0: 9300         	str	r3, [sp]
13aa1bb2: 1c30         	adds	r0, r6, #0x0
13aa1bb4: 2115         	movs	r1, #0x15
13aa1bb6: 2202         	movs	r2, #0x2
13aa1bb8: 2300         	movs	r3, #0x0
13aa1bba: f000 ff19    	bl	0x13aa29f0 <ios_ioctlv> @ imm = #0xe32
13aa1bbe: b001         	add	sp, #0x4
13aa1bc0: bc70         	pop	{r4, r5, r6}
13aa1bc2: bc02         	pop	{r1}
13aa1bc4: 4708         	bx	r1
13aa1bc6: 4a0b         	ldr	r2, [pc, #0x2c]         @ 0x13aa1bf4 <.text+0x1bf4>
13aa1bc8: 7493         	strb	r3, [r2, #0x12]
13aa1bca: 2340         	movs	r3, #0x40
13aa1bcc: 6010         	str	r0, [r2]
13aa1bce: 6094         	str	r4, [r2, #0x8]
13aa1bd0: 60d5         	str	r5, [r2, #0xc]
13aa1bd2: 6212         	str	r2, [r2, #0x20]
13aa1bd4: 6253         	str	r3, [r2, #0x24]
13aa1bd6: 6294         	str	r4, [r2, #0x28]
13aa1bd8: 62d5         	str	r5, [r2, #0x2c]
13aa1bda: 2900         	cmp	r1, #0x0
13aa1bdc: dae6         	bge	0x13aa1bac <.text+0x1bac> @ imm = #-0x34
13aa1bde: 1c13         	adds	r3, r2, #0x0
13aa1be0: 3320         	adds	r3, #0x20
13aa1be2: 9300         	str	r3, [sp]
13aa1be4: 1c30         	adds	r0, r6, #0x0
13aa1be6: 2115         	movs	r1, #0x15
13aa1be8: 2201         	movs	r2, #0x1
13aa1bea: 2301         	movs	r3, #0x1
13aa1bec: e7e5         	b	0x13aa1bba <.text+0x1bba> @ imm = #-0x36
13aa1bee: 0000         	movs	r0, r0
13aa1bf0: 13ab         	asrs	r3, r5, #0xe
13aa1bf2: 0360         	lsls	r0, r4, #0xd
13aa1bf4: 13ab         	asrs	r3, r5, #0xe
13aa1bf6: 01a0         	lsls	r0, r4, #0x6
13aa1bf8: b510         	push	{r4, lr}
13aa1bfa: 4c08         	ldr	r4, [pc, #0x20]         @ 0x13aa1c1c <.text+0x1c1c>
13aa1bfc: b082         	sub	sp, #0x8
13aa1bfe: 2300         	movs	r3, #0x0
13aa1c00: 6021         	str	r1, [r4]
13aa1c02: 7222         	strb	r2, [r4, #0x8]
13aa1c04: 2111         	movs	r1, #0x11
13aa1c06: 9300         	str	r3, [sp]
13aa1c08: 9301         	str	r3, [sp, #0x4]
13aa1c0a: 1c22         	adds	r2, r4, #0x0
13aa1c0c: 2320         	movs	r3, #0x20
13aa1c0e: f000 ff37    	bl	0x13aa2a80 <ios_ioctl> @ imm = #0xe6e
13aa1c12: b002         	add	sp, #0x8
13aa1c14: bc10         	pop	{r4}
13aa1c16: bc02         	pop	{r1}
13aa1c18: 4708         	bx	r1
13aa1c1a: 0000         	movs	r0, r0
13aa1c1c: 13ab         	asrs	r3, r5, #0xe
13aa1c1e: 0300         	lsls	r0, r0, #0xc
13aa1c20: e352         	b	0x13aa22c8 <.text+0x22c8> @ imm = #0x6a4
13aa1c22: 0000         	movs	r0, r0
13aa1c24: 012f         	lsls	r7, r5, #0x4
13aa1c26: ff1e e92d    	<unknown>
13aa1c2a: 0070         	lsls	r0, r6, #0x1
13aa1c2c: e180         	b	0x13aa1f30 <.text+0x1f30> @ imm = #0x300
13aa1c2e: 3001         	adds	r0, #0x1
13aa1c30: e313         	b	0x13aa225a <.text+0x225a> @ imm = #0x626
13aa1c32: 0003         	movs	r3, r0
13aa1c34: 1a00         	subs	r0, r0, r0
13aa1c36: 0017         	movs	r7, r2
13aa1c38: e352         	b	0x13aa22e0 <.text+0x22e0> @ imm = #0x6a4
13aa1c3a: 000f         	movs	r7, r1
13aa1c3c: 9a00         	ldr	r2, [sp]
13aa1c3e: 000f         	movs	r7, r1
13aa1c40: e352         	b	0x13aa22e8 <.text+0x22e8> @ imm = #0x6a4
13aa1c42: 001f         	movs	r7, r3
13aa1c44: 9a00         	ldr	r2, [sp]
13aa1c46: 0007         	movs	r7, r0
13aa1c48: e92d 0380    	<unknown>
13aa1c4c: e8b1 13f8    	<unknown>
13aa1c50: e8a0 13f8    	<unknown>
13aa1c54: e242         	b	0x13aa20dc <.text+0x20dc> @ imm = #0x484
13aa1c56: 2020         	movs	r0, #0x20
13aa1c58: e352         	b	0x13aa2300 <.text+0x2300> @ imm = #0x6a4
13aa1c5a: 001f         	movs	r7, r3
13aa1c5c: 9a00         	ldr	r2, [sp]
13aa1c5e: 0000         	movs	r0, r0
13aa1c60: eaff fff9    	<unknown>
13aa1c64: e8bd 0380    	<unknown>
13aa1c68: e352         	b	0x13aa2310 <.text+0x2310> @ imm = #0x6a4
13aa1c6a: 000f         	movs	r7, r1
13aa1c6c: 9a00         	ldr	r2, [sp]
13aa1c6e: 0003         	movs	r3, r0
13aa1c70: e8b1 0078    	<unknown>
13aa1c74: e8a0 0078    	<unknown>
13aa1c78: e242         	b	0x13aa2100 <.text+0x2100> @ imm = #0x484
13aa1c7a: 2010         	movs	r0, #0x10
13aa1c7c: eaff fff9    	<unknown>
13aa1c80: e352         	b	0x13aa2328 <.text+0x2328> @ imm = #0x6a4
13aa1c82: 0003         	movs	r3, r0
13aa1c84: 9a00         	ldr	r2, [sp]
13aa1c86: 0003         	movs	r3, r0
13aa1c88: e491         	b	0x13aa15ae <.text+0x15ae> @ imm = #-0x6de
13aa1c8a: 3004         	adds	r0, #0x4
13aa1c8c: e480         	b	0x13aa1590 <.text+0x1590> @ imm = #-0x700
13aa1c8e: 3004         	adds	r0, #0x4
13aa1c90: e242         	b	0x13aa2118 <.text+0x2118> @ imm = #0x484
13aa1c92: 2004         	movs	r0, #0x4
13aa1c94: eaff fff9    	<unknown>
13aa1c98: e350         	b	0x13aa233c <.text+0x233c> @ imm = #0x6a0
13aa1c9a: 0506         	lsls	r6, r0, #0x14
13aa1c9c: 2a00         	cmp	r2, #0x0
13aa1c9e: 000e         	movs	r6, r1
13aa1ca0: e3a0         	b	0x13aa23e4 <.text+0x23e4> @ imm = #0x740
13aa1ca2: c0ff         	stm	r0!, {r0, r1, r2, r3, r4, r5, r6, r7}
13aa1ca4: e352         	b	0x13aa234c <.text+0x234c> @ imm = #0x6a4
13aa1ca6: 0000         	movs	r0, r0
13aa1ca8: 0a00         	lsrs	r0, r0, #0x8
13aa1caa: 0011         	movs	r1, r2
13aa1cac: e1a0         	b	0x13aa1ff0 <.text+0x1ff0> @ imm = #0x340
13aa1cae: 6000         	str	r0, [r0]
13aa1cb0: e206         	b	0x13aa20c0 <.text+0x20c0> @ imm = #0x40c
13aa1cb2: 3003         	adds	r0, #0x3
13aa1cb4: e736         	b	0x13aa1b24 <.text+0x1b24> @ imm = #-0x194
13aa1cb6: 4003         	ands	r3, r0
13aa1cb8: e1a0         	b	0x13aa1ffc <.text+0x1ffc> @ imm = #0x340
13aa1cba: 3183         	adds	r1, #0x83
13aa1cbc: e263         	b	0x13aa2186 <.text+0x2186> @ imm = #0x4c6
13aa1cbe: 3018         	adds	r0, #0x18
13aa1cc0: e1c4         	b	0x13aa204c <.text+0x204c> @ imm = #0x388
13aa1cc2: 531c         	strh	r4, [r3, r4]
13aa1cc4: e4d1         	b	0x13aa166a <.text+0x166a> @ imm = #-0x65e
13aa1cc6: 4001         	ands	r1, r0
13aa1cc8: e185         	b	0x13aa1fd6 <.text+0x1fd6> @ imm = #0x30a
13aa1cca: 4314         	orrs	r4, r2
13aa1ccc: e586         	b	0x13aa17dc <.text+0x17dc> @ imm = #-0x4f4
13aa1cce: 4000         	ands	r0, r0
13aa1cd0: e280         	b	0x13aa21d4 <.text+0x21d4> @ imm = #0x500
13aa1cd2: 0001         	movs	r1, r0
13aa1cd4: e242         	b	0x13aa215c <.text+0x215c> @ imm = #0x484
13aa1cd6: 2001         	movs	r0, #0x1
13aa1cd8: eaff fff1    	<unknown>
13aa1cdc: e352         	b	0x13aa2384 <.text+0x2384> @ imm = #0x6a4
13aa1cde: 0000         	movs	r0, r0
13aa1ce0: 0a00         	lsrs	r0, r0, #0x8
13aa1ce2: 0003         	movs	r3, r0
13aa1ce4: e4d1         	b	0x13aa168a <.text+0x168a> @ imm = #-0x65e
13aa1ce6: 3001         	adds	r0, #0x1
13aa1ce8: e4c0         	b	0x13aa166c <.text+0x166c> @ imm = #-0x680
13aa1cea: 3001         	adds	r0, #0x1
13aa1cec: e242         	b	0x13aa2174 <.text+0x2174> @ imm = #0x484
13aa1cee: 2001         	movs	r0, #0x1
13aa1cf0: eaff fff9    	<unknown>
13aa1cf4: e8bd 0070    	<unknown>
13aa1cf8: e12f         	b	0x13aa1f5a <.text+0x1f5a> @ imm = #0x25e
13aa1cfa: ff1e b500    	<unknown>
13aa1cfe: 6983         	ldr	r3, [r0, #0x18]
13aa1d00: 2b00         	cmp	r3, #0x0
13aa1d02: d007         	beq	0x13aa1d14 <.text+0x1d14> @ imm = #0xe
13aa1d04: 181b         	adds	r3, r3, r0
13aa1d06: 2200         	movs	r2, #0x0
13aa1d08: 721a         	strb	r2, [r3, #0x8]
13aa1d0a: 2300         	movs	r3, #0x0
13aa1d0c: 6183         	str	r3, [r0, #0x18]
13aa1d0e: 3008         	adds	r0, #0x8
13aa1d10: f000 fba7    	bl	0x13aa2462 <fn_13aa2462> @ imm = #0x74e
13aa1d14: bc01         	pop	{r0}
13aa1d16: 4700         	bx	r0
13aa1d18: b500         	push	{lr}
13aa1d1a: 6982         	ldr	r2, [r0, #0x18]
13aa1d1c: 1813         	adds	r3, r2, r0
13aa1d1e: 7219         	strb	r1, [r3, #0x8]
13aa1d20: 3201         	adds	r2, #0x1
13aa1d22: 6182         	str	r2, [r0, #0x18]
13aa1d24: 69c3         	ldr	r3, [r0, #0x1c]
13aa1d26: 3301         	adds	r3, #0x1
13aa1d28: 61c3         	str	r3, [r0, #0x1c]
13aa1d2a: 2a0f         	cmp	r2, #0xf
13aa1d2c: d101         	bne	0x13aa1d32 <.text+0x1d32> @ imm = #0x2
13aa1d2e: 6843         	ldr	r3, [r0, #0x4]
13aa1d30: 4798         	blx	r3
13aa1d32: bc01         	pop	{r0}
13aa1d34: 4700         	bx	r0
13aa1d36: 0000         	movs	r0, r0
13aa1d38: b510         	push	{r4, lr}
13aa1d3a: b088         	sub	sp, #0x20
13aa1d3c: 1c04         	adds	r4, r0, #0x0
13aa1d3e: 1c0a         	adds	r2, r1, #0x0
13aa1d40: 2300         	movs	r3, #0x0
13aa1d42: 9307         	str	r3, [sp, #0x1c]
13aa1d44: 9306         	str	r3, [sp, #0x18]
13aa1d46: 4b06         	ldr	r3, [pc, #0x18]         @ 0x13aa1d60 <.text+0x1d60>
13aa1d48: 9300         	str	r3, [sp]
13aa1d4a: 4b06         	ldr	r3, [pc, #0x18]         @ 0x13aa1d64 <.text+0x1d64>
13aa1d4c: 9301         	str	r3, [sp, #0x4]
13aa1d4e: 4668         	mov	r0, sp
13aa1d50: 1c21         	adds	r1, r4, #0x0
13aa1d52: f000 f855    	bl	0x13aa1e00 <fn_13aa1e00> @ imm = #0xaa
13aa1d56: 9807         	ldr	r0, [sp, #0x1c]
13aa1d58: b008         	add	sp, #0x20
13aa1d5a: bc10         	pop	{r4}
13aa1d5c: bc02         	pop	{r1}
13aa1d5e: 4708         	bx	r1
13aa1d60: 13aa         	asrs	r2, r5, #0xe
13aa1d62: 1d19         	adds	r1, r3, #0x4
13aa1d64: 13aa         	asrs	r2, r5, #0xe
13aa1d66: 1cfd         	adds	r5, r7, #0x3
13aa1d68: b40f         	push	{r0, r1, r2, r3}
13aa1d6a: b500         	push	{lr}
13aa1d6c: a901         	add	r1, sp, #0x4
13aa1d6e: c901         	ldm	r1!, {r0}
13aa1d70: f7ff ffe2    	bl	0x13aa1d38 <fn_13aa1d38> @ imm = #-0x3c
13aa1d74: bc08         	pop	{r3}
13aa1d76: b004         	add	sp, #0x10
13aa1d78: 4718         	bx	r3
13aa1d7a: 46c0         	mov	r8, r8
13aa1d7c: b500         	push	{lr}
13aa1d7e: 68c1         	ldr	r1, [r0, #0xc]
13aa1d80: 6903         	ldr	r3, [r0, #0x10]
13aa1d82: 4299         	cmp	r1, r3
13aa1d84: d203         	bhs	0x13aa1d8e <.text+0x1d8e> @ imm = #0x6
13aa1d86: 6882         	ldr	r2, [r0, #0x8]
13aa1d88: 2300         	movs	r3, #0x0
13aa1d8a: 5453         	strb	r3, [r2, r1]
13aa1d8c: e005         	b	0x13aa1d9a <.text+0x1d9a> @ imm = #0xa
13aa1d8e: 6883         	ldr	r3, [r0, #0x8]
13aa1d90: 6902         	ldr	r2, [r0, #0x10]
13aa1d92: 189b         	adds	r3, r3, r2
13aa1d94: 3b01         	subs	r3, #0x1
13aa1d96: 2200         	movs	r2, #0x0
13aa1d98: 701a         	strb	r2, [r3]
13aa1d9a: bc01         	pop	{r0}
13aa1d9c: 4700         	bx	r0
13aa1d9e: 0000         	movs	r0, r0
13aa1da0: b500         	push	{lr}
13aa1da2: 0609         	lsls	r1, r1, #0x18
13aa1da4: 0e09         	lsrs	r1, r1, #0x18
13aa1da6: 68c2         	ldr	r2, [r0, #0xc]
13aa1da8: 6903         	ldr	r3, [r0, #0x10]
13aa1daa: 429a         	cmp	r2, r3
13aa1dac: d201         	bhs	0x13aa1db2 <.text+0x1db2> @ imm = #0x2
13aa1dae: 6883         	ldr	r3, [r0, #0x8]
13aa1db0: 5499         	strb	r1, [r3, r2]
13aa1db2: 68c3         	ldr	r3, [r0, #0xc]
13aa1db4: 3301         	adds	r3, #0x1
13aa1db6: 60c3         	str	r3, [r0, #0xc]
13aa1db8: bc01         	pop	{r0}
13aa1dba: 4700         	bx	r0
13aa1dbc: b530         	push	{r4, r5, lr}
13aa1dbe: 1c05         	adds	r5, r0, #0x0
13aa1dc0: 1c0c         	adds	r4, r1, #0x0
13aa1dc2: 780b         	ldrb	r3, [r1]
13aa1dc4: 2b00         	cmp	r3, #0x0
13aa1dc6: d007         	beq	0x13aa1dd8 <.text+0x1dd8> @ imm = #0xe
13aa1dc8: 682b         	ldr	r3, [r5]
13aa1dca: 1c28         	adds	r0, r5, #0x0
13aa1dcc: 7821         	ldrb	r1, [r4]
13aa1dce: 4798         	blx	r3
13aa1dd0: 3401         	adds	r4, #0x1
13aa1dd2: 7823         	ldrb	r3, [r4]
13aa1dd4: 2b00         	cmp	r3, #0x0
13aa1dd6: d1f7         	bne	0x13aa1dc8 <.text+0x1dc8> @ imm = #-0x12
13aa1dd8: bc30         	pop	{r4, r5}
13aa1dda: bc01         	pop	{r0}
13aa1ddc: 4700         	bx	r0
13aa1dde: 0000         	movs	r0, r0
13aa1de0: b570         	push	{r4, r5, r6, lr}
13aa1de2: 1c05         	adds	r5, r0, #0x0
13aa1de4: 0612         	lsls	r2, r2, #0x18
13aa1de6: 0e16         	lsrs	r6, r2, #0x18
13aa1de8: 1e4c         	subs	r4, r1, #0x1
13aa1dea: d305         	blo	0x13aa1df8 <.text+0x1df8> @ imm = #0xa
13aa1dec: 682b         	ldr	r3, [r5]
13aa1dee: 1c28         	adds	r0, r5, #0x0
13aa1df0: 1c31         	adds	r1, r6, #0x0
13aa1df2: 4798         	blx	r3
13aa1df4: 3c01         	subs	r4, #0x1
13aa1df6: d2f9         	bhs	0x13aa1dec <.text+0x1dec> @ imm = #-0xe
13aa1df8: bc70         	pop	{r4, r5, r6}
13aa1dfa: bc01         	pop	{r0}
13aa1dfc: 4700         	bx	r0
13aa1dfe: 0000         	movs	r0, r0
13aa1e00: b5f0         	push	{r4, r5, r6, r7, lr}
13aa1e02: 465f         	mov	r7, r11
13aa1e04: 4656         	mov	r6, r10
13aa1e06: 464d         	mov	r5, r9
13aa1e08: 4644         	mov	r4, r8
13aa1e0a: b4f0         	push	{r4, r5, r6, r7}
13aa1e0c: b08a         	sub	sp, #0x28
13aa1e0e: 4680         	mov	r8, r0
13aa1e10: 1c0e         	adds	r6, r1, #0x0
13aa1e12: 4693         	mov	r11, r2
13aa1e14: 2100         	movs	r1, #0x0
13aa1e16: 9103         	str	r1, [sp, #0xc]
13aa1e18: 7835         	ldrb	r5, [r6]
13aa1e1a: 3601         	adds	r6, #0x1
13aa1e1c: 2d00         	cmp	r5, #0x0
13aa1e1e: d100         	bne	0x13aa1e22 <.text+0x1e22> @ imm = #0x0
13aa1e20: e1d1         	b	0x13aa21c6 <.text+0x21c6> @ imm = #0x3a2
13aa1e22: 2d25         	cmp	r5, #0x25
13aa1e24: d000         	beq	0x13aa1e28 <.text+0x1e28> @ imm = #0x0
13aa1e26: e1c4         	b	0x13aa21b2 <.text+0x21b2> @ imm = #0x388
13aa1e28: 2200         	movs	r2, #0x0
13aa1e2a: 9202         	str	r2, [sp, #0x8]
13aa1e2c: 4692         	mov	r10, r2
13aa1e2e: 9201         	str	r2, [sp, #0x4]
13aa1e30: 9200         	str	r2, [sp]
13aa1e32: 2700         	movs	r7, #0x0
13aa1e34: 7835         	ldrb	r5, [r6]
13aa1e36: 3601         	adds	r6, #0x1
13aa1e38: 2d00         	cmp	r5, #0x0
13aa1e3a: d01b         	beq	0x13aa1e74 <.text+0x1e74> @ imm = #0x36
13aa1e3c: 1c2b         	adds	r3, r5, #0x0
13aa1e3e: 3b23         	subs	r3, #0x23
13aa1e40: 2b0d         	cmp	r3, #0xd
13aa1e42: d817         	bhi	0x13aa1e74 <.text+0x1e74> @ imm = #0x2e
13aa1e44: 009b         	lsls	r3, r3, #0x2
13aa1e46: 4ac1         	ldr	r2, [pc, #0x304]        @ 0x13aa214c <.text+0x214c>
13aa1e48: 589b         	ldr	r3, [r3, r2]
13aa1e4a: 469f         	mov	pc, r3
13aa1e4c: 2301         	movs	r3, #0x1
13aa1e4e: 9300         	str	r3, [sp]
13aa1e50: e00c         	b	0x13aa1e6c <.text+0x1e6c> @ imm = #0x18
13aa1e52: 2101         	movs	r1, #0x1
13aa1e54: 468a         	mov	r10, r1
13aa1e56: e009         	b	0x13aa1e6c <.text+0x1e6c> @ imm = #0x12
13aa1e58: 2201         	movs	r2, #0x1
13aa1e5a: 9201         	str	r2, [sp, #0x4]
13aa1e5c: e006         	b	0x13aa1e6c <.text+0x1e6c> @ imm = #0xc
13aa1e5e: 2301         	movs	r3, #0x1
13aa1e60: 9302         	str	r3, [sp, #0x8]
13aa1e62: e003         	b	0x13aa1e6c <.text+0x1e6c> @ imm = #0x6
13aa1e64: 465b         	mov	r3, r11
13aa1e66: 2104         	movs	r1, #0x4
13aa1e68: 448b         	add	r11, r1
13aa1e6a: 681f         	ldr	r7, [r3]
13aa1e6c: 7835         	ldrb	r5, [r6]
13aa1e6e: 3601         	adds	r6, #0x1
13aa1e70: 2d00         	cmp	r5, #0x0
13aa1e72: d1e3         	bne	0x13aa1e3c <.text+0x1e3c> @ imm = #-0x3a
13aa1e74: 1c2b         	adds	r3, r5, #0x0
13aa1e76: 3b30         	subs	r3, #0x30
13aa1e78: 061b         	lsls	r3, r3, #0x18
13aa1e7a: 0e1b         	lsrs	r3, r3, #0x18
13aa1e7c: 2b09         	cmp	r3, #0x9
13aa1e7e: d80d         	bhi	0x13aa1e9c <.text+0x1e9c> @ imm = #0x1a
13aa1e80: 220a         	movs	r2, #0xa
13aa1e82: 1c3b         	adds	r3, r7, #0x0
13aa1e84: 4353         	muls	r3, r2, r3
13aa1e86: 195b         	adds	r3, r3, r5
13aa1e88: 1c1f         	adds	r7, r3, #0x0
13aa1e8a: 3f30         	subs	r7, #0x30
13aa1e8c: 7835         	ldrb	r5, [r6]
13aa1e8e: 3601         	adds	r6, #0x1
13aa1e90: 1c2b         	adds	r3, r5, #0x0
13aa1e92: 3b30         	subs	r3, #0x30
13aa1e94: 061b         	lsls	r3, r3, #0x18
13aa1e96: 0e1b         	lsrs	r3, r3, #0x18
13aa1e98: 2b09         	cmp	r3, #0x9
13aa1e9a: d9f2         	bls	0x13aa1e82 <.text+0x1e82> @ imm = #-0x1c
13aa1e9c: 2100         	movs	r1, #0x0
13aa1e9e: 2d6c         	cmp	r5, #0x6c
13aa1ea0: d104         	bne	0x13aa1eac <.text+0x1eac> @ imm = #0x8
13aa1ea2: 3101         	adds	r1, #0x1
13aa1ea4: 7835         	ldrb	r5, [r6]
13aa1ea6: 3601         	adds	r6, #0x1
13aa1ea8: 2d6c         	cmp	r5, #0x6c
13aa1eaa: d0fa         	beq	0x13aa1ea2 <.text+0x1ea2> @ imm = #-0xc
13aa1eac: 1c2b         	adds	r3, r5, #0x0
13aa1eae: 3b58         	subs	r3, #0x58
13aa1eb0: 2b20         	cmp	r3, #0x20
13aa1eb2: d900         	bls	0x13aa1eb6 <.text+0x1eb6> @ imm = #0x0
13aa1eb4: e177         	b	0x13aa21a6 <.text+0x21a6> @ imm = #0x2ee
13aa1eb6: 009b         	lsls	r3, r3, #0x2
13aa1eb8: 4aa5         	ldr	r2, [pc, #0x294]        @ 0x13aa2150 <.text+0x2150>
13aa1eba: 589b         	ldr	r3, [r3, r2]
13aa1ebc: 469f         	mov	pc, r3
13aa1ebe: 465b         	mov	r3, r11
13aa1ec0: 2204         	movs	r2, #0x4
13aa1ec2: 4493         	add	r11, r2
13aa1ec4: 78dd         	ldrb	r5, [r3, #0x3]
13aa1ec6: 2f01         	cmp	r7, #0x1
13aa1ec8: dd07         	ble	0x13aa1eda <.text+0x1eda> @ imm = #0xe
13aa1eca: 9b01         	ldr	r3, [sp, #0x4]
13aa1ecc: 2b00         	cmp	r3, #0x0
13aa1ece: d104         	bne	0x13aa1eda <.text+0x1eda> @ imm = #0x8
13aa1ed0: 4640         	mov	r0, r8
13aa1ed2: 1e79         	subs	r1, r7, #0x1
13aa1ed4: 2220         	movs	r2, #0x20
13aa1ed6: f7ff ff83    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0xfa
13aa1eda: 4641         	mov	r1, r8
13aa1edc: 680b         	ldr	r3, [r1]
13aa1ede: 4640         	mov	r0, r8
13aa1ee0: 1c29         	adds	r1, r5, #0x0
13aa1ee2: 4798         	blx	r3
13aa1ee4: 2f01         	cmp	r7, #0x1
13aa1ee6: dc00         	bgt	0x13aa1eea <.text+0x1eea> @ imm = #0x0
13aa1ee8: e168         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x2d0
13aa1eea: 9a01         	ldr	r2, [sp, #0x4]
13aa1eec: 2a00         	cmp	r2, #0x0
13aa1eee: d100         	bne	0x13aa1ef2 <.text+0x1ef2> @ imm = #0x0
13aa1ef0: e164         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x2c8
13aa1ef2: 4640         	mov	r0, r8
13aa1ef4: 1e79         	subs	r1, r7, #0x1
13aa1ef6: 2220         	movs	r2, #0x20
13aa1ef8: f7ff ff72    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x11c
13aa1efc: e15e         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x2bc
13aa1efe: 465b         	mov	r3, r11
13aa1f00: 2104         	movs	r1, #0x4
13aa1f02: 448b         	add	r11, r1
13aa1f04: 681d         	ldr	r5, [r3]
13aa1f06: 2d00         	cmp	r5, #0x0
13aa1f08: d100         	bne	0x13aa1f0c <.text+0x1f0c> @ imm = #0x0
13aa1f0a: 4d92         	ldr	r5, [pc, #0x248]        @ 0x13aa2154 <.text+0x2154>
13aa1f0c: 1c28         	adds	r0, r5, #0x0
13aa1f0e: 2180         	movs	r1, #0x80
13aa1f10: 00c9         	lsls	r1, r1, #0x3
13aa1f12: f000 fa5f    	bl	0x13aa23d4 <fn_13aa23d4> @ imm = #0x4be
13aa1f16: 4682         	mov	r10, r0
13aa1f18: 4557         	cmp	r7, r10
13aa1f1a: dd08         	ble	0x13aa1f2e <.text+0x1f2e> @ imm = #0x10
13aa1f1c: 9a01         	ldr	r2, [sp, #0x4]
13aa1f1e: 2a00         	cmp	r2, #0x0
13aa1f20: d105         	bne	0x13aa1f2e <.text+0x1f2e> @ imm = #0xa
13aa1f22: 4640         	mov	r0, r8
13aa1f24: 4653         	mov	r3, r10
13aa1f26: 1af9         	subs	r1, r7, r3
13aa1f28: 2220         	movs	r2, #0x20
13aa1f2a: f7ff ff59    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x14e
13aa1f2e: 4640         	mov	r0, r8
13aa1f30: 1c29         	adds	r1, r5, #0x0
13aa1f32: f7ff ff43    	bl	0x13aa1dbc <fn_13aa1dbc> @ imm = #-0x17a
13aa1f36: 4557         	cmp	r7, r10
13aa1f38: dc00         	bgt	0x13aa1f3c <.text+0x1f3c> @ imm = #0x0
13aa1f3a: e13f         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x27e
13aa1f3c: 9901         	ldr	r1, [sp, #0x4]
13aa1f3e: 2900         	cmp	r1, #0x0
13aa1f40: d100         	bne	0x13aa1f44 <.text+0x1f44> @ imm = #0x0
13aa1f42: e13b         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x276
13aa1f44: 4640         	mov	r0, r8
13aa1f46: 4652         	mov	r2, r10
13aa1f48: 1ab9         	subs	r1, r7, r2
13aa1f4a: 2220         	movs	r2, #0x20
13aa1f4c: f7ff ff48    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x170
13aa1f50: e134         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x268
13aa1f52: 2902         	cmp	r1, #0x2
13aa1f54: d107         	bne	0x13aa1f66 <.text+0x1f66> @ imm = #0xe
13aa1f56: 465b         	mov	r3, r11
13aa1f58: 2208         	movs	r2, #0x8
13aa1f5a: 4493         	add	r11, r2
13aa1f5c: 685c         	ldr	r4, [r3, #0x4]
13aa1f5e: 681b         	ldr	r3, [r3]
13aa1f60: 46a1         	mov	r9, r4
13aa1f62: 9303         	str	r3, [sp, #0xc]
13aa1f64: e004         	b	0x13aa1f70 <.text+0x1f70> @ imm = #0x8
13aa1f66: 465b         	mov	r3, r11
13aa1f68: 2204         	movs	r2, #0x4
13aa1f6a: 4493         	add	r11, r2
13aa1f6c: 681b         	ldr	r3, [r3]
13aa1f6e: 4699         	mov	r9, r3
13aa1f70: 2d70         	cmp	r5, #0x70
13aa1f72: d108         	bne	0x13aa1f86 <.text+0x1f86> @ imm = #0x10
13aa1f74: 464b         	mov	r3, r9
13aa1f76: 2b00         	cmp	r3, #0x0
13aa1f78: d003         	beq	0x13aa1f82 <.text+0x1f82> @ imm = #0x6
13aa1f7a: 2578         	movs	r5, #0x78
13aa1f7c: 2201         	movs	r2, #0x1
13aa1f7e: 9200         	str	r2, [sp]
13aa1f80: e001         	b	0x13aa1f86 <.text+0x1f86> @ imm = #0x2
13aa1f82: 4d75         	ldr	r5, [pc, #0x1d4]        @ 0x13aa2158 <.text+0x2158>
13aa1f84: e7c2         	b	0x13aa1f0c <.text+0x1f0c> @ imm = #-0x7c
13aa1f86: 2d78         	cmp	r5, #0x78
13aa1f88: d102         	bne	0x13aa1f90 <.text+0x1f90> @ imm = #0x4
13aa1f8a: 2357         	movs	r3, #0x57
13aa1f8c: 469a         	mov	r10, r3
13aa1f8e: e001         	b	0x13aa1f94 <.text+0x1f94> @ imm = #0x2
13aa1f90: 2237         	movs	r2, #0x37
13aa1f92: 4692         	mov	r10, r2
13aa1f94: ac04         	add	r4, sp, #0x10
13aa1f96: 2001         	movs	r0, #0x1
13aa1f98: 2902         	cmp	r1, #0x2
13aa1f9a: d101         	bne	0x13aa1fa0 <.text+0x1fa0> @ imm = #0x2
13aa1f9c: 223c         	movs	r2, #0x3c
13aa1f9e: e000         	b	0x13aa1fa2 <.text+0x1fa2> @ imm = #0x0
13aa1fa0: 221c         	movs	r2, #0x1c
13aa1fa2: 2a00         	cmp	r2, #0x0
13aa1fa4: db1e         	blt	0x13aa1fe4 <.text+0x1fe4> @ imm = #0x3c
13aa1fa6: 230f         	movs	r3, #0xf
13aa1fa8: 469c         	mov	r12, r3
13aa1faa: 2a1c         	cmp	r2, #0x1c
13aa1fac: dd07         	ble	0x13aa1fbe <.text+0x1fbe> @ imm = #0xe
13aa1fae: 1c13         	adds	r3, r2, #0x0
13aa1fb0: 3b20         	subs	r3, #0x20
13aa1fb2: 9903         	ldr	r1, [sp, #0xc]
13aa1fb4: 40d9         	lsrs	r1, r3
13aa1fb6: 1c0b         	adds	r3, r1, #0x0
13aa1fb8: 4661         	mov	r1, r12
13aa1fba: 400b         	ands	r3, r1
13aa1fbc: e003         	b	0x13aa1fc6 <.text+0x1fc6> @ imm = #0x6
13aa1fbe: 464b         	mov	r3, r9
13aa1fc0: 40d3         	lsrs	r3, r2
13aa1fc2: 4661         	mov	r1, r12
13aa1fc4: 400b         	ands	r3, r1
13aa1fc6: 2b00         	cmp	r3, #0x0
13aa1fc8: d101         	bne	0x13aa1fce <.text+0x1fce> @ imm = #0x2
13aa1fca: 2800         	cmp	r0, #0x0
13aa1fcc: d108         	bne	0x13aa1fe0 <.text+0x1fe0> @ imm = #0x10
13aa1fce: 2000         	movs	r0, #0x0
13aa1fd0: 1c21         	adds	r1, r4, #0x0
13aa1fd2: 3401         	adds	r4, #0x1
13aa1fd4: 2b09         	cmp	r3, #0x9
13aa1fd6: d801         	bhi	0x13aa1fdc <.text+0x1fdc> @ imm = #0x2
13aa1fd8: 3330         	adds	r3, #0x30
13aa1fda: e000         	b	0x13aa1fde <.text+0x1fde> @ imm = #0x0
13aa1fdc: 4453         	add	r3, r10
13aa1fde: 700b         	strb	r3, [r1]
13aa1fe0: 3a04         	subs	r2, #0x4
13aa1fe2: d5e2         	bpl	0x13aa1faa <.text+0x1faa> @ imm = #-0x3c
13aa1fe4: 2800         	cmp	r0, #0x0
13aa1fe6: d002         	beq	0x13aa1fee <.text+0x1fee> @ imm = #0x4
13aa1fe8: 2330         	movs	r3, #0x30
13aa1fea: 7023         	strb	r3, [r4]
13aa1fec: 3401         	adds	r4, #0x1
13aa1fee: 2300         	movs	r3, #0x0
13aa1ff0: 7023         	strb	r3, [r4]
13aa1ff2: a804         	add	r0, sp, #0x10
13aa1ff4: 2118         	movs	r1, #0x18
13aa1ff6: f000 f9ed    	bl	0x13aa23d4 <fn_13aa23d4> @ imm = #0x3da
13aa1ffa: 4682         	mov	r10, r0
13aa1ffc: 464a         	mov	r2, r9
13aa1ffe: 2a00         	cmp	r2, #0x0
13aa2000: d004         	beq	0x13aa200c <.text+0x200c> @ imm = #0x8
13aa2002: 9b00         	ldr	r3, [sp]
13aa2004: 2b00         	cmp	r3, #0x0
13aa2006: d001         	beq	0x13aa200c <.text+0x200c> @ imm = #0x2
13aa2008: 2102         	movs	r1, #0x2
13aa200a: 448a         	add	r10, r1
13aa200c: 4557         	cmp	r7, r10
13aa200e: dd33         	ble	0x13aa2078 <.text+0x2078> @ imm = #0x66
13aa2010: 9a01         	ldr	r2, [sp, #0x4]
13aa2012: 2a00         	cmp	r2, #0x0
13aa2014: d130         	bne	0x13aa2078 <.text+0x2078> @ imm = #0x60
13aa2016: 9b02         	ldr	r3, [sp, #0x8]
13aa2018: 2b00         	cmp	r3, #0x0
13aa201a: d016         	beq	0x13aa204a <.text+0x204a> @ imm = #0x2c
13aa201c: 4649         	mov	r1, r9
13aa201e: 2900         	cmp	r1, #0x0
13aa2020: d00c         	beq	0x13aa203c <.text+0x203c> @ imm = #0x18
13aa2022: 9a00         	ldr	r2, [sp]
13aa2024: 2a00         	cmp	r2, #0x0
13aa2026: d009         	beq	0x13aa203c <.text+0x203c> @ imm = #0x12
13aa2028: 4640         	mov	r0, r8
13aa202a: 2101         	movs	r1, #0x1
13aa202c: 2230         	movs	r2, #0x30
13aa202e: f7ff fed7    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x252
13aa2032: 4640         	mov	r0, r8
13aa2034: 2101         	movs	r1, #0x1
13aa2036: 1c2a         	adds	r2, r5, #0x0
13aa2038: f7ff fed2    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x25c
13aa203c: 4640         	mov	r0, r8
13aa203e: 4653         	mov	r3, r10
13aa2040: 1af9         	subs	r1, r7, r3
13aa2042: 2230         	movs	r2, #0x30
13aa2044: f7ff fecc    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x268
13aa2048: e026         	b	0x13aa2098 <.text+0x2098> @ imm = #0x4c
13aa204a: 4640         	mov	r0, r8
13aa204c: 4652         	mov	r2, r10
13aa204e: 1ab9         	subs	r1, r7, r2
13aa2050: 2220         	movs	r2, #0x20
13aa2052: f7ff fec5    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x276
13aa2056: 464b         	mov	r3, r9
13aa2058: 2b00         	cmp	r3, #0x0
13aa205a: d01d         	beq	0x13aa2098 <.text+0x2098> @ imm = #0x3a
13aa205c: 9900         	ldr	r1, [sp]
13aa205e: 2900         	cmp	r1, #0x0
13aa2060: d01a         	beq	0x13aa2098 <.text+0x2098> @ imm = #0x34
13aa2062: 4640         	mov	r0, r8
13aa2064: 2101         	movs	r1, #0x1
13aa2066: 2230         	movs	r2, #0x30
13aa2068: f7ff feba    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x28c
13aa206c: 4640         	mov	r0, r8
13aa206e: 2101         	movs	r1, #0x1
13aa2070: 1c2a         	adds	r2, r5, #0x0
13aa2072: f7ff feb5    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x296
13aa2076: e00f         	b	0x13aa2098 <.text+0x2098> @ imm = #0x1e
13aa2078: 464a         	mov	r2, r9
13aa207a: 2a00         	cmp	r2, #0x0
13aa207c: d00c         	beq	0x13aa2098 <.text+0x2098> @ imm = #0x18
13aa207e: 9b00         	ldr	r3, [sp]
13aa2080: 2b00         	cmp	r3, #0x0
13aa2082: d009         	beq	0x13aa2098 <.text+0x2098> @ imm = #0x12
13aa2084: 4640         	mov	r0, r8
13aa2086: 2101         	movs	r1, #0x1
13aa2088: 2230         	movs	r2, #0x30
13aa208a: f7ff fea9    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x2ae
13aa208e: 4640         	mov	r0, r8
13aa2090: 2101         	movs	r1, #0x1
13aa2092: 1c2a         	adds	r2, r5, #0x0
13aa2094: f7ff fea4    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x2b8
13aa2098: 4640         	mov	r0, r8
13aa209a: a904         	add	r1, sp, #0x10
13aa209c: f7ff fe8e    	bl	0x13aa1dbc <fn_13aa1dbc> @ imm = #-0x2e4
13aa20a0: 4557         	cmp	r7, r10
13aa20a2: dc00         	bgt	0x13aa20a6 <.text+0x20a6> @ imm = #0x0
13aa20a4: e08a         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x114
13aa20a6: 9901         	ldr	r1, [sp, #0x4]
13aa20a8: 2900         	cmp	r1, #0x0
13aa20aa: d100         	bne	0x13aa20ae <.text+0x20ae> @ imm = #0x0
13aa20ac: e086         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x10c
13aa20ae: 4640         	mov	r0, r8
13aa20b0: 4652         	mov	r2, r10
13aa20b2: 1ab9         	subs	r1, r7, r2
13aa20b4: 2220         	movs	r2, #0x20
13aa20b6: f7ff fe93    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x2da
13aa20ba: e07f         	b	0x13aa21bc <.text+0x21bc> @ imm = #0xfe
13aa20bc: 465b         	mov	r3, r11
13aa20be: 2104         	movs	r1, #0x4
13aa20c0: 448b         	add	r11, r1
13aa20c2: 681d         	ldr	r5, [r3]
13aa20c4: ac0a         	add	r4, sp, #0x28
13aa20c6: 2200         	movs	r2, #0x0
13aa20c8: 4691         	mov	r9, r2
13aa20ca: 2d00         	cmp	r5, #0x0
13aa20cc: da02         	bge	0x13aa20d4 <.text+0x20d4> @ imm = #0x4
13aa20ce: 2301         	movs	r3, #0x1
13aa20d0: 4699         	mov	r9, r3
13aa20d2: 426d         	rsbs	r5, r5, #0
13aa20d4: 3c01         	subs	r4, #0x1
13aa20d6: 2300         	movs	r3, #0x0
13aa20d8: 7023         	strb	r3, [r4]
13aa20da: 3c01         	subs	r4, #0x1
13aa20dc: 1c28         	adds	r0, r5, #0x0
13aa20de: 210a         	movs	r1, #0xa
13aa20e0: f000 fbfc    	bl	0x13aa28dc <fn_13aa28dc> @ imm = #0x7f8
13aa20e4: 3030         	adds	r0, #0x30
13aa20e6: 7020         	strb	r0, [r4]
13aa20e8: 1c28         	adds	r0, r5, #0x0
13aa20ea: 210a         	movs	r1, #0xa
13aa20ec: f000 fbac    	bl	0x13aa2848 <fn_13aa2848> @ imm = #0x758
13aa20f0: 1c05         	adds	r5, r0, #0x0
13aa20f2: 2800         	cmp	r0, #0x0
13aa20f4: d1f1         	bne	0x13aa20da <.text+0x20da> @ imm = #-0x1e
13aa20f6: 4649         	mov	r1, r9
13aa20f8: 2900         	cmp	r1, #0x0
13aa20fa: d001         	beq	0x13aa2100 <.text+0x2100> @ imm = #0x2
13aa20fc: 252d         	movs	r5, #0x2d
13aa20fe: e005         	b	0x13aa210c <.text+0x210c> @ imm = #0xa
13aa2100: 4652         	mov	r2, r10
13aa2102: 2a00         	cmp	r2, #0x0
13aa2104: d001         	beq	0x13aa210a <.text+0x210a> @ imm = #0x2
13aa2106: 252b         	movs	r5, #0x2b
13aa2108: e000         	b	0x13aa210c <.text+0x210c> @ imm = #0x0
13aa210a: 2500         	movs	r5, #0x0
13aa210c: 1c20         	adds	r0, r4, #0x0
13aa210e: 2118         	movs	r1, #0x18
13aa2110: f000 f960    	bl	0x13aa23d4 <fn_13aa23d4> @ imm = #0x2c0
13aa2114: 4682         	mov	r10, r0
13aa2116: 2d00         	cmp	r5, #0x0
13aa2118: d001         	beq	0x13aa211e <.text+0x211e> @ imm = #0x2
13aa211a: 2301         	movs	r3, #0x1
13aa211c: 449a         	add	r10, r3
13aa211e: 4557         	cmp	r7, r10
13aa2120: dd2a         	ble	0x13aa2178 <.text+0x2178> @ imm = #0x54
13aa2122: 9901         	ldr	r1, [sp, #0x4]
13aa2124: 2900         	cmp	r1, #0x0
13aa2126: d127         	bne	0x13aa2178 <.text+0x2178> @ imm = #0x4e
13aa2128: 9a02         	ldr	r2, [sp, #0x8]
13aa212a: 2a00         	cmp	r2, #0x0
13aa212c: d016         	beq	0x13aa215c <.text+0x215c> @ imm = #0x2c
13aa212e: 2d00         	cmp	r5, #0x0
13aa2130: d004         	beq	0x13aa213c <.text+0x213c> @ imm = #0x8
13aa2132: 4640         	mov	r0, r8
13aa2134: 2101         	movs	r1, #0x1
13aa2136: 1c2a         	adds	r2, r5, #0x0
13aa2138: f7ff fe52    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x35c
13aa213c: 4640         	mov	r0, r8
13aa213e: 4653         	mov	r3, r10
13aa2140: 1af9         	subs	r1, r7, r3
13aa2142: 2230         	movs	r2, #0x30
13aa2144: f7ff fe4c    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x368
13aa2148: e01d         	b	0x13aa2186 <.text+0x2186> @ imm = #0x3a
13aa214a: 0000         	movs	r0, r0
13aa214c: 13aa         	asrs	r2, r5, #0xe
13aa214e: 2b38         	cmp	r3, #0x38
13aa2150: 13aa         	asrs	r2, r5, #0xe
13aa2152: 2b70         	cmp	r3, #0x70
13aa2154: 13aa         	asrs	r2, r5, #0xe
13aa2156: 2b28         	cmp	r3, #0x28
13aa2158: 13aa         	asrs	r2, r5, #0xe
13aa215a: 2b30         	cmp	r3, #0x30
13aa215c: 4640         	mov	r0, r8
13aa215e: 4652         	mov	r2, r10
13aa2160: 1ab9         	subs	r1, r7, r2
13aa2162: 2220         	movs	r2, #0x20
13aa2164: f7ff fe3c    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x388
13aa2168: 2d00         	cmp	r5, #0x0
13aa216a: d00c         	beq	0x13aa2186 <.text+0x2186> @ imm = #0x18
13aa216c: 4640         	mov	r0, r8
13aa216e: 2101         	movs	r1, #0x1
13aa2170: 1c2a         	adds	r2, r5, #0x0
13aa2172: f7ff fe35    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x396
13aa2176: e006         	b	0x13aa2186 <.text+0x2186> @ imm = #0xc
13aa2178: 2d00         	cmp	r5, #0x0
13aa217a: d004         	beq	0x13aa2186 <.text+0x2186> @ imm = #0x8
13aa217c: 4640         	mov	r0, r8
13aa217e: 2101         	movs	r1, #0x1
13aa2180: 1c2a         	adds	r2, r5, #0x0
13aa2182: f7ff fe2d    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x3a6
13aa2186: 4640         	mov	r0, r8
13aa2188: 1c21         	adds	r1, r4, #0x0
13aa218a: f7ff fe17    	bl	0x13aa1dbc <fn_13aa1dbc> @ imm = #-0x3d2
13aa218e: 4557         	cmp	r7, r10
13aa2190: dd14         	ble	0x13aa21bc <.text+0x21bc> @ imm = #0x28
13aa2192: 9b01         	ldr	r3, [sp, #0x4]
13aa2194: 2b00         	cmp	r3, #0x0
13aa2196: d011         	beq	0x13aa21bc <.text+0x21bc> @ imm = #0x22
13aa2198: 4640         	mov	r0, r8
13aa219a: 4652         	mov	r2, r10
13aa219c: 1ab9         	subs	r1, r7, r2
13aa219e: 2220         	movs	r2, #0x20
13aa21a0: f7ff fe1e    	bl	0x13aa1de0 <fn_13aa1de0> @ imm = #-0x3c4
13aa21a4: e00a         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x14
13aa21a6: 4641         	mov	r1, r8
13aa21a8: 680b         	ldr	r3, [r1]
13aa21aa: 4640         	mov	r0, r8
13aa21ac: 1c29         	adds	r1, r5, #0x0
13aa21ae: 4798         	blx	r3
13aa21b0: e004         	b	0x13aa21bc <.text+0x21bc> @ imm = #0x8
13aa21b2: 4642         	mov	r2, r8
13aa21b4: 6813         	ldr	r3, [r2]
13aa21b6: 4640         	mov	r0, r8
13aa21b8: 1c29         	adds	r1, r5, #0x0
13aa21ba: 4798         	blx	r3
13aa21bc: 7835         	ldrb	r5, [r6]
13aa21be: 3601         	adds	r6, #0x1
13aa21c0: 2d00         	cmp	r5, #0x0
13aa21c2: d000         	beq	0x13aa21c6 <.text+0x21c6> @ imm = #0x0
13aa21c4: e62d         	b	0x13aa1e22 <.text+0x1e22> @ imm = #-0x3a6
13aa21c6: 4641         	mov	r1, r8
13aa21c8: 684b         	ldr	r3, [r1, #0x4]
13aa21ca: 4640         	mov	r0, r8
13aa21cc: 4798         	blx	r3
13aa21ce: b00a         	add	sp, #0x28
13aa21d0: bc78         	pop	{r3, r4, r5, r6}
13aa21d2: 4698         	mov	r8, r3
13aa21d4: 46a1         	mov	r9, r4
13aa21d6: 46aa         	mov	r10, r5
13aa21d8: 46b3         	mov	r11, r6
13aa21da: bcf0         	pop	{r4, r5, r6, r7}
13aa21dc: bc01         	pop	{r0}
13aa21de: 4700         	bx	r0
13aa21e0: b510         	push	{r4, lr}
13aa21e2: b085         	sub	sp, #0x14
13aa21e4: 2400         	movs	r4, #0x0
13aa21e6: 9403         	str	r4, [sp, #0xc]
13aa21e8: 9002         	str	r0, [sp, #0x8]
13aa21ea: 9104         	str	r1, [sp, #0x10]
13aa21ec: 4906         	ldr	r1, [pc, #0x18]         @ 0x13aa2208 <.text+0x2208>
13aa21ee: 9100         	str	r1, [sp]
13aa21f0: 4906         	ldr	r1, [pc, #0x18]         @ 0x13aa220c <.text+0x220c>
13aa21f2: 9101         	str	r1, [sp, #0x4]
13aa21f4: 4668         	mov	r0, sp
13aa21f6: 1c11         	adds	r1, r2, #0x0
13aa21f8: 1c1a         	adds	r2, r3, #0x0
13aa21fa: f7ff fe01    	bl	0x13aa1e00 <fn_13aa1e00> @ imm = #-0x3fe
13aa21fe: 9803         	ldr	r0, [sp, #0xc]
13aa2200: b005         	add	sp, #0x14
13aa2202: bc10         	pop	{r4}
13aa2204: bc02         	pop	{r1}
13aa2206: 4708         	bx	r1
13aa2208: 13aa         	asrs	r2, r5, #0xe
13aa220a: 1da1         	adds	r1, r4, #0x6
13aa220c: 13aa         	asrs	r2, r5, #0xe
13aa220e: 1d7d         	adds	r5, r7, #0x5
13aa2210: b40c         	push	{r2, r3}
13aa2212: b500         	push	{lr}
13aa2214: ab01         	add	r3, sp, #0x4
13aa2216: cb04         	ldm	r3!, {r2}
13aa2218: f7ff ffe2    	bl	0x13aa21e0 <fn_13aa21e0> @ imm = #-0x3c
13aa221c: bc08         	pop	{r3}
13aa221e: b002         	add	sp, #0x8
13aa2220: 4718         	bx	r3
13aa2222: 46c0         	mov	r8, r8
13aa2224: b510         	push	{r4, lr}
13aa2226: 1c0c         	adds	r4, r1, #0x0
13aa2228: 1e11         	subs	r1, r2, #0x0
13aa222a: d101         	bne	0x13aa2230 <.text+0x2230> @ imm = #0x2
13aa222c: 2000         	movs	r0, #0x0
13aa222e: e012         	b	0x13aa2256 <.text+0x2256> @ imm = #0x24
13aa2230: 3901         	subs	r1, #0x1
13aa2232: 2900         	cmp	r1, #0x0
13aa2234: d00c         	beq	0x13aa2250 <.text+0x2250> @ imm = #0x18
13aa2236: 7802         	ldrb	r2, [r0]
13aa2238: 7823         	ldrb	r3, [r4]
13aa223a: 429a         	cmp	r2, r3
13aa223c: d108         	bne	0x13aa2250 <.text+0x2250> @ imm = #0x10
13aa223e: 3001         	adds	r0, #0x1
13aa2240: 3401         	adds	r4, #0x1
13aa2242: 3901         	subs	r1, #0x1
13aa2244: 2900         	cmp	r1, #0x0
13aa2246: d003         	beq	0x13aa2250 <.text+0x2250> @ imm = #0x6
13aa2248: 7802         	ldrb	r2, [r0]
13aa224a: 7823         	ldrb	r3, [r4]
13aa224c: 429a         	cmp	r2, r3
13aa224e: d0f6         	beq	0x13aa223e <.text+0x223e> @ imm = #-0x14
13aa2250: 7802         	ldrb	r2, [r0]
13aa2252: 7823         	ldrb	r3, [r4]
13aa2254: 1ad0         	subs	r0, r2, r3
13aa2256: bc10         	pop	{r4}
13aa2258: bc02         	pop	{r1}
13aa225a: 4708         	bx	r1
13aa225c: b5f0         	push	{r4, r5, r6, r7, lr}
13aa225e: 4647         	mov	r7, r8
13aa2260: b480         	push	{r7}
13aa2262: 0609         	lsls	r1, r1, #0x18
13aa2264: 0e0e         	lsrs	r6, r1, #0x18
13aa2266: 1c04         	adds	r4, r0, #0x0
13aa2268: 4b14         	ldr	r3, [pc, #0x50]         @ 0x13aa22bc <.text+0x22bc>
13aa226a: 4298         	cmp	r0, r3
13aa226c: d81b         	bhi	0x13aa22a6 <.text+0x22a6> @ imm = #0x36
13aa226e: 1e55         	subs	r5, r2, #0x1
13aa2270: d31f         	blo	0x13aa22b2 <.text+0x22b2> @ imm = #0x3e
13aa2272: 2003         	movs	r0, #0x3
13aa2274: 4680         	mov	r8, r0
13aa2276: 2218         	movs	r2, #0x18
13aa2278: 4694         	mov	r12, r2
13aa227a: 27ff         	movs	r7, #0xff
13aa227c: 4643         	mov	r3, r8
13aa227e: 4023         	ands	r3, r4
13aa2280: 1ae1         	subs	r1, r4, r3
13aa2282: 6808         	ldr	r0, [r1]
13aa2284: 00db         	lsls	r3, r3, #0x3
13aa2286: 4662         	mov	r2, r12
13aa2288: 1ad3         	subs	r3, r2, r3
13aa228a: 1c3a         	adds	r2, r7, #0x0
13aa228c: 409a         	lsls	r2, r3
13aa228e: 4390         	bics	r0, r2
13aa2290: 1c02         	adds	r2, r0, #0x0
13aa2292: 1c30         	adds	r0, r6, #0x0
13aa2294: 4098         	lsls	r0, r3
13aa2296: 1c03         	adds	r3, r0, #0x0
13aa2298: 1c10         	adds	r0, r2, #0x0
13aa229a: 4318         	orrs	r0, r3
13aa229c: 6008         	str	r0, [r1]
13aa229e: 3401         	adds	r4, #0x1
13aa22a0: 3d01         	subs	r5, #0x1
13aa22a2: d2eb         	bhs	0x13aa227c <.text+0x227c> @ imm = #-0x2a
13aa22a4: e005         	b	0x13aa22b2 <.text+0x22b2> @ imm = #0xa
13aa22a6: 1e55         	subs	r5, r2, #0x1
13aa22a8: d303         	blo	0x13aa22b2 <.text+0x22b2> @ imm = #0x6
13aa22aa: 7026         	strb	r6, [r4]
13aa22ac: 3401         	adds	r4, #0x1
13aa22ae: 3d01         	subs	r5, #0x1
13aa22b0: d2fb         	bhs	0x13aa22aa <.text+0x22aa> @ imm = #-0xa
13aa22b2: bc08         	pop	{r3}
13aa22b4: 4698         	mov	r8, r3
13aa22b6: bcf0         	pop	{r4, r5, r6, r7}
13aa22b8: bc01         	pop	{r0}
13aa22ba: 4700         	bx	r0
13aa22bc: 017f         	lsls	r7, r7, #0x5
13aa22be: ffff b5f0    	<unknown>
13aa22c2: 4647         	mov	r7, r8
13aa22c4: b480         	push	{r7}
13aa22c6: 1c07         	adds	r7, r0, #0x0
13aa22c8: 1e15         	subs	r5, r2, #0x0
13aa22ca: d05d         	beq	0x13aa2388 <.text+0x2388> @ imm = #0xba
13aa22cc: 1c06         	adds	r6, r0, #0x0
13aa22ce: 23ff         	movs	r3, #0xff
13aa22d0: 4019         	ands	r1, r3
13aa22d2: 4688         	mov	r8, r1
13aa22d4: 2303         	movs	r3, #0x3
13aa22d6: 1c02         	adds	r2, r0, #0x0
13aa22d8: 401a         	ands	r2, r3
13aa22da: d00e         	beq	0x13aa22fa <.text+0x22fa> @ imm = #0x1c
13aa22dc: 2304         	movs	r3, #0x4
13aa22de: 1a9c         	subs	r4, r3, r2
13aa22e0: 42ac         	cmp	r4, r5
13aa22e2: d303         	blo	0x13aa22ec <.text+0x22ec> @ imm = #0x6
13aa22e4: 1c2a         	adds	r2, r5, #0x0
13aa22e6: f7ff ffb9    	bl	0x13aa225c <fn_13aa225c> @ imm = #-0x8e
13aa22ea: e04d         	b	0x13aa2388 <.text+0x2388> @ imm = #0x9a
13aa22ec: 1c22         	adds	r2, r4, #0x0
13aa22ee: f7ff ffb5    	bl	0x13aa225c <fn_13aa225c> @ imm = #-0x96
13aa22f2: 1b2d         	subs	r5, r5, r4
13aa22f4: 2303         	movs	r3, #0x3
13aa22f6: 439e         	bics	r6, r3
13aa22f8: 3604         	adds	r6, #0x4
13aa22fa: 2380         	movs	r3, #0x80
13aa22fc: 005b         	lsls	r3, r3, #0x1
13aa22fe: 429d         	cmp	r5, r3
13aa2300: d92f         	bls	0x13aa2362 <.text+0x2362> @ imm = #0x5e
13aa2302: 230f         	movs	r3, #0xf
13aa2304: 1c32         	adds	r2, r6, #0x0
13aa2306: 401a         	ands	r2, r3
13aa2308: d02b         	beq	0x13aa2362 <.text+0x2362> @ imm = #0x56
13aa230a: 2310         	movs	r3, #0x10
13aa230c: 1a9c         	subs	r4, r3, r2
13aa230e: 42a5         	cmp	r5, r4
13aa2310: d201         	bhs	0x13aa2316 <.text+0x2316> @ imm = #0x2
13aa2312: 1c2c         	adds	r4, r5, #0x0
13aa2314: 2500         	movs	r5, #0x0
13aa2316: 230c         	movs	r3, #0xc
13aa2318: 4023         	ands	r3, r4
13aa231a: 469c         	mov	r12, r3
13aa231c: d00e         	beq	0x13aa233c <.text+0x233c> @ imm = #0x1c
13aa231e: 4662         	mov	r2, r12
13aa2320: 4641         	mov	r1, r8
13aa2322: 020b         	lsls	r3, r1, #0x8
13aa2324: 4319         	orrs	r1, r3
13aa2326: 040b         	lsls	r3, r1, #0x10
13aa2328: 4319         	orrs	r1, r3
13aa232a: 1c33         	adds	r3, r6, #0x0
13aa232c: 2a03         	cmp	r2, #0x3
13aa232e: d903         	bls	0x13aa2338 <.text+0x2338> @ imm = #0x6
13aa2330: c302         	stm	r3!, {r1}
13aa2332: 3a04         	subs	r2, #0x4
13aa2334: 2a03         	cmp	r2, #0x3
13aa2336: d8fb         	bhi	0x13aa2330 <.text+0x2330> @ imm = #-0xa
13aa2338: 2303         	movs	r3, #0x3
13aa233a: 401c         	ands	r4, r3
13aa233c: 2c00         	cmp	r4, #0x0
13aa233e: d004         	beq	0x13aa234a <.text+0x234a> @ imm = #0x8
13aa2340: 1c30         	adds	r0, r6, #0x0
13aa2342: 4641         	mov	r1, r8
13aa2344: 1c22         	adds	r2, r4, #0x0
13aa2346: f7ff ff89    	bl	0x13aa225c <fn_13aa225c> @ imm = #-0xee
13aa234a: 2d00         	cmp	r5, #0x0
13aa234c: d01c         	beq	0x13aa2388 <.text+0x2388> @ imm = #0x38
13aa234e: 220f         	movs	r2, #0xf
13aa2350: 1c33         	adds	r3, r6, #0x0
13aa2352: 4013         	ands	r3, r2
13aa2354: 18ed         	adds	r5, r5, r3
13aa2356: 3d10         	subs	r5, #0x10
13aa2358: 4396         	bics	r6, r2
13aa235a: 3610         	adds	r6, #0x10
13aa235c: 1c2c         	adds	r4, r5, #0x0
13aa235e: 4394         	bics	r4, r2
13aa2360: e002         	b	0x13aa2368 <.text+0x2368> @ imm = #0x4
13aa2362: 2303         	movs	r3, #0x3
13aa2364: 1c2c         	adds	r4, r5, #0x0
13aa2366: 439c         	bics	r4, r3
13aa2368: 2c00         	cmp	r4, #0x0
13aa236a: d006         	beq	0x13aa237a <.text+0x237a> @ imm = #0xc
13aa236c: 1c30         	adds	r0, r6, #0x0
13aa236e: 4641         	mov	r1, r8
13aa2370: 1c22         	adds	r2, r4, #0x0
13aa2372: f000 fb89    	bl	0x13aa2a88 <arm_13aa2520> @ imm = #0x712
13aa2376: 1936         	adds	r6, r6, r4
13aa2378: 1b2d         	subs	r5, r5, r4
13aa237a: 2d00         	cmp	r5, #0x0
13aa237c: d004         	beq	0x13aa2388 <.text+0x2388> @ imm = #0x8
13aa237e: 1c30         	adds	r0, r6, #0x0
13aa2380: 4641         	mov	r1, r8
13aa2382: 1c2a         	adds	r2, r5, #0x0
13aa2384: f7ff ff6a    	bl	0x13aa225c <fn_13aa225c> @ imm = #-0x12c
13aa2388: 1c38         	adds	r0, r7, #0x0
13aa238a: bc08         	pop	{r3}
13aa238c: 4698         	mov	r8, r3
13aa238e: bcf0         	pop	{r4, r5, r6, r7}
13aa2390: bc02         	pop	{r1}
13aa2392: 4708         	bx	r1
13aa2394: b530         	push	{r4, r5, lr}
13aa2396: 1c04         	adds	r4, r0, #0x0
13aa2398: 1c0d         	adds	r5, r1, #0x0
13aa239a: 1e11         	subs	r1, r2, #0x0
13aa239c: d101         	bne	0x13aa23a2 <.text+0x23a2> @ imm = #0x2
13aa239e: 2000         	movs	r0, #0x0
13aa23a0: e015         	b	0x13aa23ce <.text+0x23ce> @ imm = #0x2a
13aa23a2: 3901         	subs	r1, #0x1
13aa23a4: d310         	blo	0x13aa23c8 <.text+0x23c8> @ imm = #0x20
13aa23a6: 7802         	ldrb	r2, [r0]
13aa23a8: 1c10         	adds	r0, r2, #0x0
13aa23aa: 782b         	ldrb	r3, [r5]
13aa23ac: 429a         	cmp	r2, r3
13aa23ae: d10b         	bne	0x13aa23c8 <.text+0x23c8> @ imm = #0x16
13aa23b0: 2900         	cmp	r1, #0x0
13aa23b2: d009         	beq	0x13aa23c8 <.text+0x23c8> @ imm = #0x12
13aa23b4: 2800         	cmp	r0, #0x0
13aa23b6: d007         	beq	0x13aa23c8 <.text+0x23c8> @ imm = #0xe
13aa23b8: 3401         	adds	r4, #0x1
13aa23ba: 3501         	adds	r5, #0x1
13aa23bc: 3901         	subs	r1, #0x1
13aa23be: d303         	blo	0x13aa23c8 <.text+0x23c8> @ imm = #0x6
13aa23c0: 7820         	ldrb	r0, [r4]
13aa23c2: 782b         	ldrb	r3, [r5]
13aa23c4: 4298         	cmp	r0, r3
13aa23c6: d0f3         	beq	0x13aa23b0 <.text+0x23b0> @ imm = #-0x1a
13aa23c8: 7822         	ldrb	r2, [r4]
13aa23ca: 782b         	ldrb	r3, [r5]
13aa23cc: 1ad0         	subs	r0, r2, r3
13aa23ce: bc30         	pop	{r4, r5}
13aa23d0: bc02         	pop	{r1}
13aa23d2: 4708         	bx	r1
13aa23d4: b500         	push	{lr}
13aa23d6: 1c02         	adds	r2, r0, #0x0
13aa23d8: 7813         	ldrb	r3, [r2]
13aa23da: 2b00         	cmp	r3, #0x0
13aa23dc: d007         	beq	0x13aa23ee <.text+0x23ee> @ imm = #0xe
13aa23de: 3901         	subs	r1, #0x1
13aa23e0: d305         	blo	0x13aa23ee <.text+0x23ee> @ imm = #0xa
13aa23e2: 3001         	adds	r0, #0x1
13aa23e4: 7803         	ldrb	r3, [r0]
13aa23e6: 2b00         	cmp	r3, #0x0
13aa23e8: d001         	beq	0x13aa23ee <.text+0x23ee> @ imm = #0x2
13aa23ea: 3901         	subs	r1, #0x1
13aa23ec: d2f9         	bhs	0x13aa23e2 <.text+0x23e2> @ imm = #-0xe
13aa23ee: 1a80         	subs	r0, r0, r2
13aa23f0: bc02         	pop	{r1}
13aa23f2: 4708         	bx	r1
13aa23f4: b570         	push	{r4, r5, r6, lr}
13aa23f6: b082         	sub	sp, #0x8
13aa23f8: 1c05         	adds	r5, r0, #0x0
13aa23fa: 2600         	movs	r6, #0x0
13aa23fc: a801         	add	r0, sp, #0x4
13aa23fe: 2101         	movs	r1, #0x1
13aa2400: f000 fada    	bl	0x13aa29b8 <mq_create> @ imm = #0x5b4
13aa2404: 1e04         	subs	r4, r0, #0x0
13aa2406: da01         	bge	0x13aa240c <.text+0x240c> @ imm = #0x2
13aa2408: 1c26         	adds	r6, r4, #0x0
13aa240a: e014         	b	0x13aa2436 <.text+0x2436> @ imm = #0x28
13aa240c: 1c28         	adds	r0, r5, #0x0
13aa240e: 2100         	movs	r1, #0x0
13aa2410: 1c22         	adds	r2, r4, #0x0
13aa2412: 4b0b         	ldr	r3, [pc, #0x2c]         @ 0x13aa2440 <.text+0x2440>
13aa2414: f000 fb00    	bl	0x13aa2a18 <timer_create> @ imm = #0x600
13aa2418: 1e05         	subs	r5, r0, #0x0
13aa241a: da01         	bge	0x13aa2420 <.text+0x2420> @ imm = #0x2
13aa241c: 1c2e         	adds	r6, r5, #0x0
13aa241e: e00a         	b	0x13aa2436 <.text+0x2436> @ imm = #0x14
13aa2420: 1c20         	adds	r0, r4, #0x0
13aa2422: 4669         	mov	r1, sp
13aa2424: 2200         	movs	r2, #0x0
13aa2426: f000 fad3    	bl	0x13aa29d0 <mq_recv> @ imm = #0x5a6
13aa242a: 1c28         	adds	r0, r5, #0x0
13aa242c: f000 fafc    	bl	0x13aa2a28 <timer_destroy> @ imm = #0x5f8
13aa2430: 1c20         	adds	r0, r4, #0x0
13aa2432: f000 fac9    	bl	0x13aa29c8 <mq_destroy> @ imm = #0x592
13aa2436: 1c30         	adds	r0, r6, #0x0
13aa2438: b002         	add	sp, #0x8
13aa243a: bc70         	pop	{r4, r5, r6}
13aa243c: bc02         	pop	{r1}
13aa243e: 4708         	bx	r1
13aa2440: babe         	<unknown>
13aa2442: cafe         	ldm	r2, {r1, r2, r3, r4, r5, r6, r7}
13aa2444: 4672         	mov	r2, lr
13aa2446: 1c01         	adds	r1, r0, #0x0
13aa2448: 2001         	movs	r0, #0x1
13aa244a: dfab         	svc	#0xab
13aa244c: 4710         	bx	r2
13aa244e: 4672         	mov	r2, lr
13aa2450: 1c01         	adds	r1, r0, #0x0
13aa2452: 2002         	movs	r0, #0x2
13aa2454: dfab         	svc	#0xab
13aa2456: 4710         	bx	r2
13aa2458: 4672         	mov	r2, lr
13aa245a: 1c01         	adds	r1, r0, #0x0
13aa245c: 2003         	movs	r0, #0x3
13aa245e: dfab         	svc	#0xab
13aa2460: 4710         	bx	r2
13aa2462: 4672         	mov	r2, lr
13aa2464: 1c01         	adds	r1, r0, #0x0
13aa2466: 2004         	movs	r0, #0x4
13aa2468: dfab         	svc	#0xab
13aa246a: 4710         	bx	r2
13aa246c: 4672         	mov	r2, lr
13aa246e: 1c01         	adds	r1, r0, #0x0
13aa2470: 2005         	movs	r0, #0x5
13aa2472: dfab         	svc	#0xab
13aa2474: 4710         	bx	r2
13aa2476: 4672         	mov	r2, lr
13aa2478: 1c01         	adds	r1, r0, #0x0
13aa247a: 2006         	movs	r0, #0x6
13aa247c: dfab         	svc	#0xab
13aa247e: 4710         	bx	r2
13aa2480: 4672         	mov	r2, lr
13aa2482: 1c01         	adds	r1, r0, #0x0
13aa2484: 2007         	movs	r0, #0x7
13aa2486: dfab         	svc	#0xab
13aa2488: 4710         	bx	r2
13aa248a: 4672         	mov	r2, lr
13aa248c: 1c01         	adds	r1, r0, #0x0
13aa248e: 2008         	movs	r0, #0x8
13aa2490: dfab         	svc	#0xab
13aa2492: 4710         	bx	r2
13aa2494: 4672         	mov	r2, lr
13aa2496: 1c01         	adds	r1, r0, #0x0
13aa2498: 2009         	movs	r0, #0x9
13aa249a: dfab         	svc	#0xab
13aa249c: 4710         	bx	r2
13aa249e: 4672         	mov	r2, lr
13aa24a0: 1c01         	adds	r1, r0, #0x0
13aa24a2: 200a         	movs	r0, #0xa
13aa24a4: dfab         	svc	#0xab
13aa24a6: 4710         	bx	r2
13aa24a8: 4672         	mov	r2, lr
13aa24aa: 1c01         	adds	r1, r0, #0x0
13aa24ac: 200c         	movs	r0, #0xc
13aa24ae: dfab         	svc	#0xab
13aa24b0: 4710         	bx	r2
13aa24b2: 4672         	mov	r2, lr
13aa24b4: 1c01         	adds	r1, r0, #0x0
13aa24b6: 200d         	movs	r0, #0xd
13aa24b8: dfab         	svc	#0xab
13aa24ba: 4710         	bx	r2
13aa24bc: 4672         	mov	r2, lr
13aa24be: 1c01         	adds	r1, r0, #0x0
13aa24c0: 200e         	movs	r0, #0xe
13aa24c2: dfab         	svc	#0xab
13aa24c4: 4710         	bx	r2
13aa24c6: 4672         	mov	r2, lr
13aa24c8: 1c01         	adds	r1, r0, #0x0
13aa24ca: 200f         	movs	r0, #0xf
13aa24cc: dfab         	svc	#0xab
13aa24ce: 4710         	bx	r2
13aa24d0: 4672         	mov	r2, lr
13aa24d2: 1c01         	adds	r1, r0, #0x0
13aa24d4: 2010         	movs	r0, #0x10
13aa24d6: dfab         	svc	#0xab
13aa24d8: 4710         	bx	r2
13aa24da: 4672         	mov	r2, lr
13aa24dc: 1c01         	adds	r1, r0, #0x0
13aa24de: 2011         	movs	r0, #0x11
13aa24e0: dfab         	svc	#0xab
13aa24e2: 4710         	bx	r2
13aa24e4: 4672         	mov	r2, lr
13aa24e6: 1c01         	adds	r1, r0, #0x0
13aa24e8: 2012         	movs	r0, #0x12
13aa24ea: dfab         	svc	#0xab
13aa24ec: 4710         	bx	r2
13aa24ee: 4672         	mov	r2, lr
13aa24f0: 1c01         	adds	r1, r0, #0x0
13aa24f2: 2013         	movs	r0, #0x13
13aa24f4: dfab         	svc	#0xab
13aa24f6: 4710         	bx	r2
13aa24f8: 4672         	mov	r2, lr
13aa24fa: 1c01         	adds	r1, r0, #0x0
13aa24fc: 2015         	movs	r0, #0x15
13aa24fe: dfab         	svc	#0xab
13aa2500: 4710         	bx	r2
13aa2502: 4672         	mov	r2, lr
13aa2504: 1c01         	adds	r1, r0, #0x0
13aa2506: 2016         	movs	r0, #0x16
13aa2508: dfab         	svc	#0xab
13aa250a: 4710         	bx	r2
13aa250c: 4672         	mov	r2, lr
13aa250e: 1c01         	adds	r1, r0, #0x0
13aa2510: 2030         	movs	r0, #0x30
13aa2512: dfab         	svc	#0xab
13aa2514: 4710         	bx	r2
13aa2516: 4672         	mov	r2, lr
13aa2518: 1c01         	adds	r1, r0, #0x0
13aa251a: 2031         	movs	r0, #0x31
13aa251c: dfab         	svc	#0xab
13aa251e: 4710         	bx	r2
13aa2520: e181         	b	0x13aa2826 <.text+0x2826> @ imm = #0x302
13aa2522: 1401         	asrs	r1, r0, #0x10
13aa2524: e181         	b	0x13aa282a <.text+0x282a> @ imm = #0x302
13aa2526: 1801         	adds	r1, r0, r0
13aa2528: e3c2         	b	0x13aa2cb0 <.text+0x2cb0> @ imm = #0x784
13aa252a: 300f         	adds	r0, #0xf
13aa252c: e353         	b	0x13aa2bd6 <.text+0x2bd6> @ imm = #0x6a6
13aa252e: 0000         	movs	r0, r0
13aa2530: 0a00         	lsrs	r0, r0, #0x8
13aa2532: 0007         	movs	r7, r0
13aa2534: e92d 0030    	<unknown>
13aa2538: e1a0         	b	0x13aa287c <.text+0x287c> @ imm = #0x340
13aa253a: c001         	stm	r0!, {r0}
13aa253c: e1a0         	b	0x13aa2880 <.text+0x2880> @ imm = #0x340
13aa253e: 4001         	ands	r1, r0
13aa2540: e1a0         	b	0x13aa2884 <.text+0x2884> @ imm = #0x340
13aa2542: 5001         	str	r1, [r0, r0]
13aa2544: e8a0 1032    	<unknown>
13aa2548: e253         	b	0x13aa29f2 <.text+0x29f2> @ imm = #0x4a6
13aa254a: 3010         	adds	r0, #0x10
13aa254c: 1aff         	subs	r7, r7, r3
13aa254e: fffc e8bd    	<unknown>
13aa2552: 0030         	movs	r0, r6
13aa2554: e202         	b	0x13aa295c <.text+0x295c> @ imm = #0x404
13aa2556: 200f         	movs	r0, #0xf
13aa2558: e352         	b	0x13aa2c00 <.text+0x2c00> @ imm = #0x6a4
13aa255a: 0000         	movs	r0, r0
13aa255c: 0a00         	lsrs	r0, r0, #0x8
13aa255e: 0002         	movs	r2, r0
13aa2560: e480         	b	0x13aa1e64 <.text+0x1e64> @ imm = #-0x700
13aa2562: 1004         	asrs	r4, r0, #0x20
13aa2564: e252         	b	0x13aa2a0c <.text+0x2a0c> @ imm = #0x4a4
13aa2566: 2004         	movs	r0, #0x4
13aa2568: 1aff         	subs	r7, r7, r3
13aa256a: fffc e12f    	<unknown>
13aa256e: ff1e e600    	<unknown>
