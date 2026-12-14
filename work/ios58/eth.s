
eth.o:	file format elf32-bigarm

Disassembly of section .text:

13aa0000 <.text>:
13aa0000: e59f2030     	ldr	r2, [pc, #0x30]         @ 0x13aa0038 <.text+0x38>
13aa0004: e5922000     	ldr	r2, [r2]
13aa0008: e59fd02c     	ldr	sp, [pc, #0x2c]         @ 0x13aa003c <.text+0x3c>
13aa000c: e08dd002     	add	sp, sp, r2
13aa0010: e1a05000     	mov	r5, r0
13aa0014: e1a0600e     	mov	r6, lr
13aa0018: e59f2020     	ldr	r2, [pc, #0x20]         @ 0x13aa0040 <.text+0x40>
13aa001c: e5921000     	ldr	r1, [r2]
13aa0020: e3a00000     	mov	r0, #0
13aa0024: eb000963     	bl	0x13aa25b8 <.text+0x25b8> @ imm = #0x258c
13aa0028: e1a00005     	mov	r0, r5
13aa002c: e1a0e006     	mov	lr, r6
13aa0030: e59f200c     	ldr	r2, [pc, #0xc]          @ 0x13aa0044 <.text+0x44>
13aa0034: e12fff12     	bx	r2
13aa0038: 13aa2a94     	<unknown>
13aa003c: 13aa8140     	<unknown>
13aa0040: 13aa2a90     	<unknown>
13aa0044: 13aa079d     	<unknown>
13aa0048: b5302101     	ldrlt	r2, [r0, #-0x101]!
13aa004c: f002fcb4     	<unknown>
13aa0050: 1e05db06     	<unknown>
13aa0054: 1c282100     	stcne	p1, c2, [r8], #-0
13aa0058: 2201f002     	andhs	pc, r1, #2
13aa005c: fcb11e04     	ldc2	p14, c1, [r1], #16
13aa0060: d1001c2c     	<unknown>
13aa0064: 2c00db03     	<unknown>
13aa0068: 1c20bc30     	stcne	p12, c11, [r0], #-192
13aa006c: bc024708     	<unknown>
13aa0070: 2d00dbf9     	<unknown>
13aa0074: 1c28f002     	stcne	p0, c15, [r8], #-8
13aa0078: fca7e7f5     	stc2	p7, c14, [r7], #980
13aa007c: b500b081     	strlt	r11, [r0, #-0x81]
13aa0080: 46692200     	strbtmi	r2, [r9], -r0, lsl #4
13aa0084: f002fca4     	<unknown>
13aa0088: b001bc02     	andlt	r11, r1, r2, lsl #24
13aa008c: 47080000     	strmi	r0, [r8, -r0]
13aa0090: b5002100     	strlt	r2, [r0, #-0x100]
13aa0094: 2201f002     	andhs	pc, r1, #2
13aa0098: fc93bc02     	ldc2	p12, c11, [r3], {2}
13aa009c: 47080000     	strmi	r0, [r8, -r0]
13aa00a0: b5f04657     	ldrblt	r4, [r0, #0x657]!
13aa00a4: 464e4645     	strbmi	r4, [lr], -r5, asr #12
13aa00a8: b4e0b088     	strbtlt	r11, [r0], #136
13aa00ac: 211e2250     	tsths	lr, r0, asr r2
13aa00b0: 44691812     	strbtmi	r1, [r9], #-2066
13aa00b4: 23011c07     	<unknown>
13aa00b8: 46884692     	<unknown>
13aa00bc: 46994b59     	<unknown>
13aa00c0: 681b2b00     	ldmdavs	r11, {r8, r9, r11, sp}
13aa00c4: d0151c38     	andsle	r1, r5, r8, lsr r12
13aa00c8: 309ca902     	addslo	r10, r12, r2, lsl #18
13aa00cc: 4642f001     	strbmi	pc, [r2], -r1
13aa00d0: f8b12800     	rfeia	#0x1!
13aa00d4: da00e08b     	ble	0x13ad8308 <.text+0x38308> @ imm = #0x3822c
13aa00d8: 4641880b     	strbmi	r8, [r1], -r11, lsl #16
13aa00dc: 2b0dd810     	blhs	0x13e16124 <.text+0x376124> @ imm = #0x376040
13aa00e0: 2b00d0ec     	blhs	0x13ad4498 <.text+0x34498> @ imm = #0x343b0
13aa00e4: 69fb3301     	ldmibvs	r11!, {r0, r8, r9, r12, sp} ^
13aa00e8: 61fb4b4e     	mvnsvs	r4, lr, asr #22
13aa00ec: 681b2b00     	ldmdavs	r11, {r8, r9, r11, sp}
13aa00f0: d1e9b008     	mvnle	r11, r8
13aa00f4: bc384698     	ldclt	p6, c4, [r8], #-608
13aa00f8: 46a146aa     	strtmi	r4, [r1], r10, lsr #13
13aa00fc: bcf0bc01     	ldcllt	p12, c11, [r0], #4
13aa0100: 47009d02     	strmi	r9, [r0, -r2, lsl #26]
13aa0104: 782b4649     	stmdavc	r11!, {r0, r3, r6, r9, r10, lr}
13aa0108: 4399d12e     	orrsmi	sp, r9, #-2147483637
13aa010c: 2bffd01d     	blhs	0x13a94188              @ imm = #-0xbf8c
13aa0110: 4651680b     	ldrbmi	r6, [r1], -r11, lsl #16
13aa0114: 4649091b     	<unknown>
13aa0118: 420bd126     	andmi	sp, r11, #-2147483639
13aa011c: 46526853     	usaxmi	r6, r2, r3
13aa0120: 26002b00     	strhs	r2, [r0], -r0, lsl #22
13aa0124: d90e4654     	stmdble	lr, {r2, r4, r6, r9, r10, lr}
13aa0128: 34081c28     	strlo	r1, [r8], #-3112
13aa012c: 1c212206     	stcne	p2, c2, [r1], #-24
13aa0130: f002f878     	<unknown>
13aa0134: 2800d018     	stmdahs	r0, {r3, r4, r12, lr, pc}
13aa0138: 4651684b     	ldrbmi	r6, [r1], -r11, asr #16
13aa013c: 36013406     	strlo	r3, [r1], -r6, lsl #8
13aa0140: 429ed3f2     	addsmi	sp, lr, #-939524093
13aa0144: 69bb3301     	ldmibvs	r11!, {r0, r8, r9, r12, sp}
13aa0148: 61bbe7b8     	ldrhvs	lr, [r11, r8]!
13aa014c: 786b2bff     	stmdavc	r11!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r11, sp} ^
13aa0150: d1de78ab     	bicsle	r7, lr, r11, lsr #17
13aa0154: 2bffd1db     	blhs	0x13a948c8              @ imm = #-0xb894
13aa0158: 78eb2bff     	stmvc	r11!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r11, sp} ^
13aa015c: d1d8792b     	bicsle	r7, r8, r11, lsr #18
13aa0160: 2bffd1d5     	blhs	0x13a948bc              @ imm = #-0xb8ac
13aa0164: 796b2bff     	stmdbvc	r11!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r11, sp} ^
13aa0168: d1d24643     	bicsle	r4, r2, r3, asr #12
13aa016c: 88192000     	ldmdahi	r9, {sp}
13aa0170: 3102f002     	<unknown>
13aa0174: fc311e06     	ldc2	p14, c1, [r1], #-24
13aa0178: d0e44642     	rscle	r4, r4, r2, asr #12
13aa017c: 88113102     	ldmdahi	r1, {r1, r8, r12, sp}
13aa0180: 04091c30     	streq	r1, [r9], #-3120
13aa0184: 0c09f002     	<unknown>
13aa0188: fc2b1e05     	stc2	p14, c1, [r11], #-20
13aa018c: d03b9c02     	eorsle	r9, r11, r2, lsl #24
13aa0190: 220e1c21     	andhs	r1, lr, #8448
13aa0194: 1c28f002     	stcne	p0, c15, [r8], #-8
13aa0198: fc271c28     	stc2	p12, c1, [r7], #-160
13aa019c: 21002202     	<unknown>
13aa01a0: 300ef002     	andlo	pc, lr, r2
13aa01a4: f88d4643     	<unknown>
13aa01a8: 881a340e     	ldmdahi	r10, {r1, r2, r3, r10, r12, sp}
13aa01ac: 1c281c21     	stcne	p12, c1, [r8], #-132
13aa01b0: 3a0e3010     	blo	0x13e2c1f8 <.text+0x38c1f8> @ imm = #0x38c040
13aa01b4: f002fc18     	<unknown>
13aa01b8: 23029301     	<unknown>
13aa01bc: ab019303     	blge	0x13b04dd0 <.text+0x64dd0> @ imm = #0x64c0c
13aa01c0: 23049304     	<unknown>
13aa01c4: 23289306     	<unknown>
13aa01c8: ab036878     	blge	0x13b7a3b0 <.text+0xda3b0> @ imm = #0xda1e0
13aa01cc: 49169300     	ldmdbmi	r6, {r8, r9, r12, pc}
13aa01d0: 22022300     	andhs	r2, r2, #0, #6
13aa01d4: 9605f002     	strls	pc, [r5], -r2
13aa01d8: fc0b2800     	<unknown>
13aa01dc: db1a9b02     	blle	0x14146dec <.text+0x6a6dec> @ imm = #0x6a6c08
13aa01e0: 781b4649     	ldmdavc	r11, {r0, r3, r6, r9, r10, lr}
13aa01e4: 4399d00a     	orrsmi	sp, r9, #10
13aa01e8: 693b3301     	ldmdbvs	r11!, {r0, r8, r9, r12, sp}
13aa01ec: 613be766     	teqvs	r11, r6, ror #14
13aa01f0: 69fb3301     	ldmibvs	r11!, {r0, r8, r9, r12, sp} ^
13aa01f4: 61fb480d     	mvnsvs	r4, sp, lsl #16
13aa01f8: f002f8fc     	<unknown>
13aa01fc: e75f697b     	<unknown>
13aa0200: 3301617b     	<unknown>
13aa0204: e75b69bb     	<unknown>
13aa0208: 330161bb     	<unknown>
13aa020c: 1c30f002     	ldcne	p0, c15, [r0], #-8
13aa0210: fbf3e754     	blx	0x13799f6a              @ imm = #-0x3062ae
13aa0214: 69fb3301     	ldmibvs	r11!, {r0, r8, r9, r12, sp} ^
13aa0218: 61fb1c30     	mvnsvs	r1, r0, lsr r12
13aa021c: f002fbec     	<unknown>
13aa0220: e7dd0000     	ldrb	r0, [sp, r0]
13aa0224: 13aa30dc     	<unknown>
13aa0228: 00010001     	andeq	r0, r1, r1
13aa022c: 00002710     	andeq	r2, r0, r0, lsl r7
13aa0230: b5f01c07     	ldrblt	r1, [r0, #0xc07]!
13aa0234: 3780783b     	<unknown>
13aa0238: 061bb081     	ldreq	r11, [r11], -r1, lsl #1
13aa023c: 1c052600     	<unknown>
13aa0240: 2b00d11e     	blhs	0x13ad46c0 <.text+0x346c0> @ imm = #0x34478
13aa0244: 6fab2b00     	svcvs	#0xab2b00
13aa0248: db096fa8     	blle	0x13cfc0f0 <.text+0x25c0f0> @ imm = #0x25bea0
13aa024c: 4669f002     	strbtmi	pc, [r9], -r2
13aa0250: fbd72301     	blx	0x13068e5e              @ imm = #-0xa373fa
13aa0254: 425b67ab     	subsmi	r6, r11, #44826624
13aa0258: 2300703b     	<unknown>
13aa025c: 1c061c2c     	<unknown>
13aa0260: 34846823     	strlo	r6, [r4], #2083
13aa0264: 2b00db07     	blhs	0x13ad6e88 <.text+0x36e88> @ imm = #0x36c1c
13aa0268: 6820f002     	stmdavs	r0!, {r1, r12, sp, lr, pc}
13aa026c: fbad1e06     	blx	0x125e7a8e              @ imm = #-0x14b87e6
13aa0270: d1022301     	<unknown>
13aa0274: 425b6023     	subsmi	r6, r11, #35
13aa0278: 1c30b001     	ldcne	p0, c11, [r0], #-4
13aa027c: bcf0bc02     	ldcllt	p12, c11, [r0], #8
13aa0280: 47084b0d     	strmi	r4, [r8, -sp, lsl #22]
13aa0284: 4c0d601e     	<unknown>
13aa0288: 6820f7ff     	stmdavs	r0!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa028c: fef71c28     	cdp2	p12, #0xf, c1, c7, c8, #0x1
13aa0290: 309cf001     	addslo	pc, r12, r1
13aa0294: faf11c06     	blx	0x136e72b4              @ imm = #-0x3b8fe8
13aa0298: 6820f7ff     	stmdavs	r0!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa029c: fef92e00     	cdp2	p14, #0xf, c2, c9, c0, #0x0
13aa02a0: dbd06fa8     	blle	0x12ebc148              @ imm = #-0xbe4160
13aa02a4: 2100f002     	<unknown>
13aa02a8: fbaf1e06     	blx	0x12667aca              @ imm = #-0x14387e6
13aa02ac: d1e42301     	mvnle	r2, r1, lsl #6
13aa02b0: 425b67ab     	subsmi	r6, r11, #44826624
13aa02b4: 703ee7c5     	eorsvc	lr, lr, r5, asr #15
13aa02b8: 13aa30dc     	<unknown>
13aa02bc: 13aa40e4     	<unknown>
13aa02c0: b500b087     	strlt	r11, [r0, #-0x87]
13aa02c4: 23029101     	<unknown>
13aa02c8: 93027883     	<unknown>
13aa02cc: 061b0e1b     	sadd16eq	r0, r11, r11
13aa02d0: 2b02d004     	blhs	0x13b542e8 <.text+0xb42e8> @ imm = #0xb4010
13aa02d4: 200a4240     	andhs	r4, r10, r0, asr #4
13aa02d8: b007bc02     	andlt	r11, r7, r2, lsl #24
13aa02dc: 4708ab02     	strmi	r10, [r8, -r2, lsl #22]
13aa02e0: 22049204     	andhs	r9, r4, #4, #4
13aa02e4: 92069303     	andls	r9, r6, #201326592
13aa02e8: ab019305     	blge	0x13b04f04 <.text+0x64f04> @ imm = #0x64c14
13aa02ec: ab036840     	blge	0x13b7a3f4 <.text+0xda3f4> @ imm = #0xda100
13aa02f0: 49039300     	stmdbmi	r3, {r8, r9, r12, pc}
13aa02f4: 22022300     	andhs	r2, r2, #0, #6
13aa02f8: f002fb7a     	<unknown>
13aa02fc: e7ec0000     	strb	r0, [r12, r0]!
13aa0300: 00010002     	andeq	r0, r1, r2
13aa0304: b5304b11     	ldrlt	r4, [r0, #-0xb11]!
13aa0308: 1c046818     	<unknown>
13aa030c: f7fffeb6     	<unknown>
13aa0310: 7863061b     	stmdavc	r3!, {r0, r1, r3, r4, r9, r10} ^
13aa0314: 2b00d108     	blhs	0x13ad473c <.text+0x3473c> @ imm = #0x34420
13aa0318: 25004b0c     	strhs	r4, [r0, #-0xb0c]
13aa031c: 6818f7ff     	ldmdavs	r8, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa0320: feb71c28     	cdp2	p12, #0xb, c1, c7, c8, #0x1
13aa0324: bc30bc02     	ldclt	p12, c11, [r0], #-8
13aa0328: 47082240     	strmi	r2, [r8, -r0, asr #4]
13aa032c: 48082100     	stmdami	r8, {r8, sp}
13aa0330: f001ffc6     	<unknown>
13aa0334: 4b072200     	blmi	0x13c68b3c <.text+0x1c8b3c> @ imm = #0x1c8800
13aa0338: 1c20601a     	stcne	p0, c6, [r0], #-104
13aa033c: 309cf001     	addslo	pc, r12, r1
13aa0340: fb0f1e05     	blx	0x13e67b5e <.text+0x3c7b5e> @ imm = #0x3c7816
13aa0344: d1e97065     	mvnle	r7, r5, rrx
13aa0348: e7e70000     	strb	r0, [r7, r0]!
13aa034c: 13aa40e4     	<unknown>
13aa0350: 13ab0144     	<unknown>
13aa0354: 13ab0140     	<unknown>
13aa0358: b5704b1a     	ldrblt	r4, [r0, #-0xb1a]!
13aa035c: 1c046818     	<unknown>
13aa0360: f7fffe8c     	<unknown>
13aa0364: 7863061b     	stmdavc	r3!, {r0, r1, r3, r4, r9, r10} ^
13aa0368: 2b00d027     	blhs	0x13ad440c <.text+0x3440c> @ imm = #0x3409c
13aa036c: 7863061b     	stmdavc	r3!, {r0, r1, r3, r4, r9, r10} ^
13aa0370: 0e1b2b02     	<unknown>
13aa0374: d0191c26     	andsle	r1, r9, r6, lsr #24
13aa0378: 369c1c21     	ldrlo	r1, [r12], r1, lsr #24
13aa037c: 1c303134     	ldcne	p1, c3, [r0], #-208
13aa0380: f001f8ba     	<unknown>
13aa0384: 1e05db11     	<unknown>
13aa0388: 1c211c30     	stcne	p12, c1, [r1], #-192
13aa038c: 3150f000     	cmplo	r0, r0
13aa0390: fe6b1e05     	cdp2	p14, #0x6, c1, c11, c5, #0x0
13aa0394: d10a1c21     	<unknown>
13aa0398: 1c303140     	ldcne	p1, c3, [r0], #-256
13aa039c: f000ffc4     	<unknown>
13aa03a0: 1e05d103     	cdpne	p1, #0x0, c13, c5, c3, #0x0
13aa03a4: 23027063     	<unknown>
13aa03a8: e0002500     	and	r2, r0, r0, lsl #10
13aa03ac: 4b056818     	blmi	0x13bfa414 <.text+0x15a414> @ imm = #0x15a060
13aa03b0: f7fffe6e     	<unknown>
13aa03b4: 1c28bc70     	stcne	p12, c11, [r8], #-448
13aa03b8: bc024708     	<unknown>
13aa03bc: 250a426d     	strhs	r4, [r10, #-0x26d]
13aa03c0: e7f40000     	ldrb	r0, [r4, r0]!
13aa03c4: 13aa40e4     	<unknown>
13aa03c8: b5304b12     	ldrlt	r4, [r0, #-0xb12]!
13aa03cc: 1c046818     	<unknown>
13aa03d0: f7fffe54     	<unknown>
13aa03d4: 7863061b     	stmdavc	r3!, {r0, r1, r3, r4, r9, r10} ^
13aa03d8: 25002b00     	strhs	r2, [r0, #-0xb00]
13aa03dc: d0147863     	andsle	r7, r4, r3, ror #16
13aa03e0: 061b0e1b     	sadd16eq	r0, r11, r11
13aa03e4: 2b01d007     	blhs	0x13b14408 <.text+0x74408> @ imm = #0x7401c
13aa03e8: 1c20309c     	stcne	p0, c3, [r0], #-624
13aa03ec: f001fa6e     	<unknown>
13aa03f0: 1e05db0c     	<unknown>
13aa03f4: 23017063     	<unknown>
13aa03f8: 4b066818     	blmi	0x13c3a460 <.text+0x19a460> @ imm = #0x19a060
13aa03fc: f7fffe48     	<unknown>
13aa0400: 1c28bc30     	stcne	p12, c11, [r8], #-192
13aa0404: bc024708     	<unknown>
13aa0408: 250a426d     	strhs	r4, [r10, #-0x26d]
13aa040c: e7f42515     	<unknown>
13aa0410: 426de7f1     	rsbmi	lr, sp, #63176704
13aa0414: 13aa40e4     	<unknown>
13aa0418: b5104b0d     	ldrlt	r4, [r0, #-0xb0d]
13aa041c: 1c046818     	<unknown>
13aa0420: f7fffe2c     	<unknown>
13aa0424: 7863061b     	stmdavc	r3!, {r0, r1, r3, r4, r9, r10} ^
13aa0428: 0e1b2b02     	<unknown>
13aa042c: d0092418     	andle	r2, r9, r8, lsl r4
13aa0430: 42644b07     	rsbmi	r4, r4, #7168
13aa0434: 6818f7ff     	ldmdavs	r8, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa0438: fe2b1c20     	cdp2	p12, #0x2, c1, c11, c0, #0x1
13aa043c: bc10bc02     	<unknown>
13aa0440: 47081c20     	strmi	r1, [r8, -r0, lsr #24]
13aa0444: 309cf000     	addslo	pc, r12, r0
13aa0448: fe9d1e04     	cdp2	p14, #0x9, c1, c13, c4, #0x0
13aa044c: d0f1e7ee     	rscsle	lr, r1, lr, ror #15
13aa0450: 13aa40e4     	<unknown>
13aa0454: b5f04647     	ldrblt	r4, [r0, #0x647]!
13aa0458: b4802300     	strlt	r2, [r0], #768
13aa045c: 46984b21     	ldrmi	r4, [r8], r1, lsr #22
13aa0460: 1c046818     	<unknown>
13aa0464: f7fffe0a     	<unknown>
13aa0468: 7863061b     	stmdavc	r3!, {r0, r1, r3, r4, r9, r10} ^
13aa046c: 2b00d11e     	blhs	0x13ad48ec <.text+0x348ec> @ imm = #0x34478
13aa0470: 1c2568a0     	stcne	p8, c6, [r5], #-640
13aa0474: 359c68e1     	ldrlo	r6, [r12, #0x8e1]
13aa0478: f001f834     	<unknown>
13aa047c: 1c28f001     	stcne	p0, c15, [r8], #-4
13aa0480: f9c71e06     	<unknown>
13aa0484: d1111c27     	tstle	r1, r7, lsr #24
13aa0488: 37342301     	ldrlo	r2, [r4, -r1, lsl #6]!
13aa048c: 1c281c39     	stcne	p12, c1, [r8], #-228
13aa0490: 4698f001     	ldrmi	pc, [r8], r1
13aa0494: f8311e06     	rfeda	#0x3!
13aa0498: db171c20     	blle	0x14067520 <.text+0x5c7520> @ imm = #0x5c7080
13aa049c: 30401c39     	sublo	r1, r0, r9, lsr r12
13aa04a0: 220cf002     	andhs	pc, r12, #2
13aa04a4: faa14643     	blx	0x122f1db8              @ imm = #-0x17ae6f4
13aa04a8: 70632e00     	rsbvc	r2, r3, r0, lsl #28
13aa04ac: db0d4b0d     	blle	0x13df30e8 <.text+0x3530e8> @ imm = #0x352c34
13aa04b0: 6818f7ff     	ldmdavs	r8, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa04b4: fded78a3     	stc2l	p8, c7, [sp, #652]!
13aa04b8: 061b0e1b     	sadd16eq	r0, r11, r11
13aa04bc: 2b02d00c     	blhs	0x13b544f4 <.text+0xb44f4> @ imm = #0xb4030
13aa04c0: bc084698     	<unknown>
13aa04c4: bcf0bc01     	ldcllt	p12, c11, [r0], #4
13aa04c8: 47004643     	strmi	r4, [r0, -r3, asr #12]
13aa04cc: 2b01d1ee     	blhs	0x13b14c8c <.text+0x74c8c> @ imm = #0x747b8
13aa04d0: 1c20309c     	stcne	p0, c3, [r0], #-624
13aa04d4: f001fa44     	<unknown>
13aa04d8: e7e91c20     	strb	r1, [r9, r0, lsr #24]!
13aa04dc: f7ffff3c     	<unknown>
13aa04e0: e7ee0000     	strb	r0, [lr, r0]!
13aa04e4: 13aa40e4     	<unknown>
13aa04e8: b5f0465f     	ldrblt	r4, [r0, #0x65f]!
13aa04ec: 4656464d     	ldrbmi	r4, [r6], -sp, asr #12
13aa04f0: 4644b4f0     	<unknown>
13aa04f4: 1c052201     	<unknown>
13aa04f8: b0c348a0     	sbclt	r4, r3, r0, lsr #17
13aa04fc: 21084690     	swphs	r4, r0, [r8]
13aa0500: f002fa86     	<unknown>
13aa0504: 28004682     	stmdahs	r0, {r1, r7, r9, r10, lr}
13aa0508: db62a803     	blle	0x1534a51c <.text+0x18aa51c> @ imm = #0x18aa00c
13aa050c: 2140f002     	mrshs	pc, spsr
13aa0510: fa536768     	blx	0x14f7a2b8 <.text+0x14da2b8> @ imm = #0x14d9da0
13aa0514: 2800db5b     	stmdahs	r0, {r0, r1, r3, r4, r6, r8, r9, r11, r12, lr, pc}
13aa0518: 6f6a2000     	svcvs	#0x6a2000
13aa051c: 21002303     	<unknown>
13aa0520: f002fa7a     	<unknown>
13aa0524: 1c2f3798     	stcne	p7, c3, [pc], #-608
13aa0528: 60382800     	eorsvs	r2, r8, r0, lsl #16
13aa052c: db52ab02     	blle	0x14f4b13c <.text+0x14ab13c> @ imm = #0x14aac08
13aa0530: 46994642     	ldrmi	r4, [r9], r2, asr #12
13aa0534: 2a00d11c     	bhs	0x13ad49ac <.text+0x349ac> @ imm = #0x34470
13aa0538: 6f684649     	svcvs	#0x684649
13aa053c: 2200f002     	andhs	pc, r0, #2
13aa0540: fa472800     	blx	0x14c6a548 <.text+0x11ca548> @ imm = #0x11ca000
13aa0544: d1469c02     	mrsle	r9, spsr
13aa0548: 2c03d066     	<unknown>
13aa054c: 2c03dd19     	<unknown>
13aa0550: 2c04d03f     	<unknown>
13aa0554: 46501c21     	ldrbmi	r1, [r0], -r1, lsr #24
13aa0558: 1c2af001     	stcne	p0, c15, [r10], #-4
13aa055c: fa292802     	blx	0x144ea56c <.text+0xa4a56c> @ imm = #0xa4a008
13aa0560: d100e0a4     	smlatble	r0, r4, r0, lr
13aa0564: 2802dc51     	stmdahs	r2, {r0, r4, r6, r10, r11, r12, lr, pc}
13aa0568: 2801d100     	stmdahs	r1, {r8, r12, lr, pc}
13aa056c: e0d02301     	sbcs	r2, r0, r1, lsl #6
13aa0570: 46986f69     	ldrmi	r6, [r8], r9, ror #30
13aa0574: 4650f001     	ldrbmi	pc, [r0], -r1
13aa0578: fa052800     	blx	0x13bea580 <.text+0x14a580> @ imm = #0x14a000
13aa057c: d16d2300     	<unknown>
13aa0580: 4698e7d9     	<unknown>
13aa0584: 2c01dbe5     	<unknown>
13aa0588: 4b7d6818     	blmi	0x159fa5f0 <.text+0x1f5a5f0> @ imm = #0x1f5a060
13aa058c: 2600f7ff     	<unknown>
13aa0590: fd752c01     	ldc2l	p12, c2, [r5, #-4]!
13aa0594: d06578ab     	rsble	r7, r5, r11, lsr #17
13aa0598: 061b0e1b     	sadd16eq	r0, r11, r11
13aa059c: 2b01d00b     	blhs	0x13b145d0 <.text+0x745d0> @ imm = #0x7402c
13aa05a0: 1c28f7ff     	stcne	p7, c15, [r8], #-1020
13aa05a4: ff112301     	<unknown>
13aa05a8: 70ab1c28     	adcvc	r1, r11, r8, lsr #24
13aa05ac: 2102f7ff     	<unknown>
13aa05b0: fe871e06     	cdp2	p14, #0x8, c1, c7, c6, #0x0
13aa05b4: da00e0ae     	ble	0x13ad8874 <.text+0x38874> @ imm = #0x382b8
13aa05b8: 4c721c31     	ldclmi	p12, c1, [r2], #-196
13aa05bc: 6820f002     	stmdavs	r0!, {r1, r12, sp, lr, pc}
13aa05c0: fa2f2300     	blx	0x146691c8 <.text+0xbc91c8> @ imm = #0xbc8c00
13aa05c4: 60234b6e     	eorvs	r4, r3, lr, ror #22
13aa05c8: 6818f7ff     	ldmdavs	r8, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa05cc: fd61e7b0     	stc2l	p7, c14, [r1, #-704]!
13aa05d0: 1c2f3798     	stcne	p7, c3, [pc], #-608
13aa05d4: 1c28f7ff     	stcne	p7, c15, [r8], #-1020
13aa05d8: fe2b1c28     	cdp2	p12, #0x2, c1, c11, c8, #0x1
13aa05dc: f7fffef4     	<unknown>
13aa05e0: 24011c28     	strhs	r1, [r1], #-3112
13aa05e4: f7fffe8e     	<unknown>
13aa05e8: 42646838     	rsbmi	r6, r4, #56, #16
13aa05ec: f002fa1c     	<unknown>
13aa05f0: 603c6f68     	eorsvs	r6, r12, r8, ror #30
13aa05f4: f002f9e8     	<unknown>
13aa05f8: b043676c     	sublt	r6, r3, r12, ror #14
13aa05fc: bc784698     	ldcllt	p6, c4, [r8], #-608
13aa0600: 46a146aa     	strtmi	r4, [r1], r10, lsr #13
13aa0604: 46b3bcf0     	<unknown>
13aa0608: bc014700     	<unknown>
13aa060c: 2803d079     	stmdahs	r3, {r0, r3, r4, r5, r6, r12, lr, pc}
13aa0610: 2804d0df     	stmdahs	r4, {r0, r1, r2, r3, r4, r6, r7, r12, lr, pc}
13aa0614: 23014698     	<unknown>
13aa0618: e7ab1c28     	str	r1, [r11, r8, lsr #24]!
13aa061c: f7fffefc     	<unknown>
13aa0620: 1e04d04e     	cdpne	p0, #0x0, c13, c4, c14, #0x2
13aa0624: 1c2e364c     	stcne	p6, c3, [lr], #-304
13aa0628: 7833061b     	ldmdavc	r3!, {r0, r1, r3, r4, r9, r10}
13aa062c: 0e1b2b01     	<unknown>
13aa0630: d07378ab     	rsbsle	r7, r3, r11, lsr #17
13aa0634: 061b0e1b     	sadd16eq	r0, r11, r11
13aa0638: 2b02d000     	blhs	0x13b54640 <.text+0xb4640> @ imm = #0xb4000
13aa063c: e7796838     	<unknown>
13aa0640: f002f9f6     	<unknown>
13aa0644: 2800d1c5     	stmdahs	r0, {r0, r2, r6, r7, r8, r12, lr, pc}
13aa0648: 6838494f     	ldmdavs	r8!, {r0, r1, r2, r3, r6, r8, r11, lr}
13aa064c: 2200f002     	andhs	pc, r0, #2
13aa0650: f9f32800     	<unknown>
13aa0654: d100e76c     	<unknown>
13aa0658: e7bc484b     	ldr	r4, [r12, r11, asr #16]!
13aa065c: f001feca     	<unknown>
13aa0660: e76778ab     	strb	r7, [r7, -r11, lsr #17]!
13aa0664: 061b0e1b     	sadd16eq	r0, r11, r11
13aa0668: 2b02d0a5     	blhs	0x13b54904 <.text+0xb4904> @ imm = #0xb4294
13aa066c: 1c28f7ff     	stcne	p7, c15, [r8], #-1020
13aa0670: fe731c28     	cdp2	p12, #0x7, c1, c3, c8, #0x1
13aa0674: f7fffed0     	<unknown>
13aa0678: 2400e005     	strhs	lr, [r0], #-5
13aa067c: 48423401     	stmdami	r2, {r0, r10, r12, sp} ^
13aa0680: f001feb8     	<unknown>
13aa0684: 2c13d897     	<unknown>
13aa0688: 1c28f7ff     	stcne	p7, c15, [r8], #-1020
13aa068c: fec51e06     	cdp2	p14, #0xc, c1, c5, c6, #0x0
13aa0690: d1f41c2b     	mvnsle	r1, r11, lsr #24
13aa0694: 334c701e     	<unknown>
13aa0698: 21036f68     	<unknown>
13aa069c: 2200f002     	andhs	pc, r0, #2
13aa06a0: f98f1e06     	<unknown>
13aa06a4: d000e787     	andle	lr, r0, r7, lsl #15
13aa06a8: 230270ab     	<unknown>
13aa06ac: e7842380     	str	r2, [r4, r0, lsl #7]
13aa06b0: 01db4a36     	bicseq	r4, r11, r6, lsr r10
13aa06b4: 1c286013     	stcne	p0, c6, [r8], #-76
13aa06b8: f7fffecc     	<unknown>
13aa06bc: 23014698     	<unknown>
13aa06c0: e757234c     	ldrb	r2, [r7, -r12, asr #6]
13aa06c4: 195b469b     	ldmdbne	r11, {r0, r1, r3, r4, r7, r9, r10, lr} ^
13aa06c8: 781b061b     	ldmdavc	r11, {r0, r1, r3, r4, r9, r10}
13aa06cc: 2b00d1b0     	blhs	0x13ad4d94 <.text+0x34d94> @ imm = #0x346c0
13aa06d0: 1c2e3684     	stcne	p6, c3, [lr], #-528
13aa06d4: 68332000     	ldmdavs	r3!, {sp}
13aa06d8: 2b00db33     	blhs	0x13ad73ac <.text+0x373ac> @ imm = #0x36ccc
13aa06dc: 6fab2b00     	svcvs	#0xab2b00
13aa06e0: db391c2c     	blle	0x148e7798 <.text+0xe47798> @ imm = #0xe470b0
13aa06e4: 34807823     	strlo	r7, [r0], #2083
13aa06e8: 061b2b00     	ldreq	r2, [r11], -r0, lsl #22
13aa06ec: d0222800     	eorle	r2, r2, r0, lsl #16
13aa06f0: d000e76f     	andle	lr, r0, pc, ror #14
13aa06f4: 1c282101     	stcne	p1, c2, [r8], #-4
13aa06f8: f7fffde2     	<unknown>
13aa06fc: 2301465a     	<unknown>
13aa0700: 7013e796     	<unknown>
13aa0704: 1c28f7ff     	stcne	p7, c15, [r8], #-1020
13aa0708: fdfd2301     	ldc2l	p3, c2, [sp, #4]!
13aa070c: 4698e730     	<unknown>
13aa0710: 2380015b     	orrhs	r0, r0, #-1073741802
13aa0714: e7cd2600     	strb	r2, [sp, r0, lsl #12]
13aa0718: e74e1c28     	strb	r1, [lr, -r8, lsr #24]
13aa071c: f7fffd88     	<unknown>
13aa0720: 1c042800     	<unknown>
13aa0724: d000e755     	andle	lr, r0, r5, asr r7
13aa0728: 1c282102     	stcne	p1, c2, [r8], #-8
13aa072c: f7fffdc8     	<unknown>
13aa0730: 7034e77e     	eorsvc	lr, r4, lr, ror r7
13aa0734: 6fa8f002     	svcvs	#0xa8f002
13aa0738: f9832800     	<unknown>
13aa073c: d1d72301     	bicsle	r2, r7, r1, lsl #6
13aa0740: 7023e7d7     	<unknown>
13aa0744: 1c283088     	stcne	p0, c3, [r8], #-544
13aa0748: 2101f002     	mrshs	pc, apsr
13aa074c: f9356030     	rfedb	#0x4!
13aa0750: 2800dac3     	stmdahs	r0, {r0, r1, r6, r7, r9, r11, r12, lr, pc}
13aa0754: e7cb4e0e     	strb	r4, [r11, lr, lsl #28]
13aa0758: 23016033     	<unknown>
13aa075c: 233d9300     	teqhs	sp, #0, #6
13aa0760: 2380480c     	orrhs	r4, r0, #12, #16
13aa0764: 1c294a0c     	<unknown>
13aa0768: 011b9401     	tsteq	r11, r1, lsl #8
13aa076c: f002f96c     	<unknown>
13aa0770: 67a82800     	strvs	r2, [r8, r0, lsl #16]!
13aa0774: dab56034     	ble	0x127f884c              @ imm = #-0x12a7f30
13aa0778: e7b90000     	ldr	r0, [r9, r0]!
13aa077c: 13aa2aec     	<unknown>
13aa0780: 13aa40ec     	<unknown>
13aa0784: 13aa40f0     	<unknown>
13aa0788: 000f4240     	andeq	r4, pc, r0, asr #4
13aa078c: 13ab0140     	<unknown>
13aa0790: 13aa30dc     	<unknown>
13aa0794: 13aa00a1     	<unknown>
13aa0798: 13aa38e0     	<unknown>
13aa079c: b5f0465f     	ldrblt	r4, [r0, #0x65f]!
13aa07a0: 4656464d     	ldrbmi	r4, [r6], -sp, asr #12
13aa07a4: 4644b4f0     	<unknown>
13aa07a8: b0c449bd     	strhlt	r4, [r4], #157
13aa07ac: 48bdf001     	popmi	{r0, r12, sp, lr, pc}
13aa07b0: fadb48bd     	blx	0x13172aac              @ imm = #-0x92dd0c
13aa07b4: f7fffc48     	<unknown>
13aa07b8: 4bbc6018     	blmi	0x129b8820              @ imm = #-0x10e7fa0
13aa07bc: 2800da00     	stmdahs	r0, {r9, r11, r12, lr, pc}
13aa07c0: e07348bb     	ldrht	r4, [r3], #-139
13aa07c4: f7fffc40     	<unknown>
13aa07c8: 4bba6018     	blmi	0x12938830              @ imm = #-0x1167fa0
13aa07cc: 2800db6c     	stmdahs	r0, {r2, r3, r5, r6, r8, r9, r11, r12, lr, pc}
13aa07d0: a8042140     	stmdage	r4, {r6, r8, sp}
13aa07d4: f002f8f0     	<unknown>
13aa07d8: 1c054683     	<unknown>
13aa07dc: 2800db28     	stmdahs	r0, {r3, r5, r8, r9, r11, r12, lr, pc}
13aa07e0: 1c2948b5     	stcne	p8, c4, [r9], #-724
13aa07e4: f002f934     	<unknown>
13aa07e8: 1e05d122     	cdpne	p1, #0x0, c13, c5, c2, #0x1
13aa07ec: 4658a903     	ldrbmi	r10, [r8], -r3, lsl #18
13aa07f0: 2200f002     	andhs	pc, r0, #2
13aa07f4: f8ed1e05     	<unknown>
13aa07f8: d11b4fb0     	ldrhle	r4, [r11, -r0]
13aa07fc: 1c3a3298     	ldcne	p2, c3, [r10], #-608
13aa0800: 68133301     	ldmdavs	r3, {r0, r8, r9, r12, sp}
13aa0804: d0279a03     	eorle	r9, r7, r3, lsl #20
13aa0808: 68134690     	ldmdavs	r3, {r4, r7, r9, r10, lr}
13aa080c: 2b02d02f     	blhs	0x13b548d0 <.text+0xb48d0> @ imm = #0xb40bc
13aa0810: 2b02d839     	blhs	0x13b568fc <.text+0xb68fc> @ imm = #0xb60e4
13aa0814: 2b01d06c     	blhs	0x13b149cc <.text+0x749cc> @ imm = #0x741b0
13aa0818: 2504426d     	strhs	r4, [r4, #-0x26d]
13aa081c: 46401c29     	strbmi	r1, [r0], -r9, lsr #24
13aa0820: f002f8fe     	<unknown>
13aa0824: 4658a903     	ldrbmi	r10, [r8], -r3, lsl #18
13aa0828: 2200f002     	andhs	pc, r0, #2
13aa082c: f8d11e05     	<unknown>
13aa0830: d0e34ca2     	rscle	r4, r3, r2, lsr #25
13aa0834: 21046f60     	<unknown>
13aa0838: 2200f002     	andhs	pc, r0, #2
13aa083c: f8c12800     	<unknown>
13aa0840: d03c1c28     	eorsle	r1, r12, r8, lsr #24
13aa0844: b044bc78     	sublt	r11, r4, r8, ror r12
13aa0848: 469846a1     	ldrmi	r4, [r8], r1, lsr #13
13aa084c: 46aa46b3     	<unknown>
13aa0850: bcf0bc02     	ldcllt	p12, c11, [r0], #8
13aa0854: 47081c14     	<unknown>
13aa0858: 20fa0080     	rscshs	r0, r10, r0, lsl #1
13aa085c: f001fdca     	<unknown>
13aa0860: 68233301     	stmdavs	r3!, {r0, r8, r9, r12, sp}
13aa0864: d0f89a03     	rscsle	r9, r8, r3, lsl #20
13aa0868: 68134690     	ldmdavs	r3, {r4, r7, r9, r10, lr}
13aa086c: 2b02d1cf     	blhs	0x13b54fb0 <.text+0xb4fb0> @ imm = #0xb473c
13aa0870: 68947823     	ldmvs	r4, {r0, r1, r5, r11, r12, sp, lr}
13aa0874: 061b2000     	ldreq	r2, [r11], -r0
13aa0878: 2b00d124     	blhs	0x13ad4d10 <.text+0x34d10> @ imm = #0x34490
13aa087c: 200a4240     	andhs	r4, r10, r0, asr #4
13aa0880: 1c054640     	<unknown>
13aa0884: 1c29e7cb     	stcne	p7, c14, [r9], #-812
13aa0888: 2b07d1c5     	blhs	0x13c94fa4 <.text+0x1f4fa4> @ imm = #0x1f4714
13aa088c: 1c1568d3     	<unknown>
13aa0890: 68964a8b     	ldmvs	r6, {r0, r1, r3, r7, r9, r11, lr}
13aa0894: 2404189b     	strhs	r1, [r4], #-2203
13aa0898: 4264350c     	rsbmi	r3, r4, #12, #10
13aa089c: 2b09d900     	blhs	0x13d16ca4 <.text+0x276ca4> @ imm = #0x276400
13aa08a0: e09f4a88     	adds	r4, pc, r8, lsl #21
13aa08a4: 009b589b     	<unknown>
13aa08a8: 469f4c84     	ldrmi	r4, [pc], r4, lsl #25
13aa08ac: 1c052104     	<unknown>
13aa08b0: 6f602200     	svcvs	#0x602200
13aa08b4: f002f884     	<unknown>
13aa08b8: 2800d1c2     	stmdahs	r0, {r1, r6, r7, r8, r12, lr, pc}
13aa08bc: 6f202100     	svcvs	#0x202100
13aa08c0: f002f8a2     	<unknown>
13aa08c4: e7bd7020     	ldr	r7, [sp, r0, lsr #32]!
13aa08c8: 21402000     	mrshs	r2, spsr
13aa08cc: f002f8c4     	<unknown>
13aa08d0: 2800d1d5     	stmdahs	r0, {r0, r2, r4, r6, r7, r8, r12, lr, pc}
13aa08d4: 68632b00     	stmdavs	r3!, {r8, r9, r11, sp} ^
13aa08d8: db046860     	blle	0x13bbaa60 <.text+0x11aa60> @ imm = #0x11a180
13aa08dc: f002f8c0     	<unknown>
13aa08e0: 2800d1cd     	stmdahs	r0, {r0, r2, r3, r6, r7, r8, r12, lr, pc}
13aa08e4: 2301425b     	<unknown>
13aa08e8: 60631c05     	rsbvs	r1, r3, r5, lsl #24
13aa08ec: 230070a3     	<unknown>
13aa08f0: e7c7320c     	strb	r3, [r7, r12, lsl #4]
13aa08f4: 24014264     	strhs	r4, [r1], #-612
13aa08f8: 92021c38     	andls	r1, r2, #56, #24
13aa08fc: 22004692     	andhs	r4, r0, #153092096
13aa0900: 707a2100     	rsbsvc	r2, r10, r0, lsl #2
13aa0904: 70bb2224     	adcsvc	r2, r11, r4, lsr #4
13aa0908: 607c3010     	rsbsvs	r3, r12, r0, lsl r0
13aa090c: f001fcd8     	<unknown>
13aa0910: 1c382100     	ldcne	p1, c2, [r8], #-0
13aa0914: 220c3034     	andhs	r3, r12, #52
13aa0918: f001fcd2     	<unknown>
13aa091c: 1c382100     	ldcne	p1, c2, [r8], #-0
13aa0920: 220c3040     	andhs	r3, r12, #64
13aa0924: f001fccc     	<unknown>
13aa0928: 1c3b334c     	ldcne	p3, c3, [r11], #-304
13aa092c: 46521c38     	uasxmi	r1, r2, r8
13aa0930: 701a2100     	andsvc	r2, r10, r0, lsl #2
13aa0934: 22203050     	eorhs	r3, r0, #80
13aa0938: f001fcc2     	<unknown>
13aa093c: 1c3b3380     	ldcne	p3, c3, [r11], #-512
13aa0940: 4652673c     	uasxmi	r6, r2, r12
13aa0944: 677c67bc     	<unknown>
13aa0948: 701a3304     	andsvc	r3, r10, r4, lsl #6
13aa094c: 601c2398     	<unknown>
13aa0950: 19db601c     	ldmibne	r11, {r2, r3, r4, sp, lr} ^
13aa0954: 4699233f     	<unknown>
13aa0958: 93004652     	<unknown>
13aa095c: 23809201     	orrhs	r9, r0, #268435456
13aa0960: 011b4859     	tsteq	r11, r9, asr r8
13aa0964: 1c394a59     	<unknown>
13aa0968: f002f86e     	<unknown>
13aa096c: 67386f3b     	<unknown>
13aa0970: 2b00da00     	blhs	0x13ad7178 <.text+0x37178> @ imm = #0x36800
13aa0974: e15e6f38     	cmp	lr, r8, lsr pc
13aa0978: f002f862     	<unknown>
13aa097c: 2800d000     	stmdahs	r0, {r12, lr, pc}
13aa0980: e74c464a     	strb	r4, [r12, -r10, asr #12]
13aa0984: 68133301     	ldmdavs	r3, {r0, r8, r9, r12, sp}
13aa0988: d100e157     	qaddle	lr, r7, r0
13aa098c: 9a026893     	bls	0x13b3abe0 <.text+0x9abe0> @ imm = #0x9a24c
13aa0990: 2b09d100     	blhs	0x13d14d98 <.text+0x274d98> @ imm = #0x274400
13aa0994: e15d2501     	cmp	sp, r1, lsl #10
13aa0998: 426de73f     	rsbmi	lr, sp, #16515072
13aa099c: 686b2b01     	stmdavs	r11!, {r0, r8, r9, r11, sp} ^
13aa09a0: d11f68ab     	tstle	pc, r11, lsr #17
13aa09a4: 2b00d11c     	blhs	0x13ad4e1c <.text+0x34e1c> @ imm = #0x34470
13aa09a8: 68ea6813     	stmvs	r10!, {r0, r1, r4, r11, sp, lr} ^
13aa09ac: 2b00d018     	blhs	0x13ad4a14 <.text+0x34a14> @ imm = #0x34060
13aa09b0: 68532b06     	ldmdavs	r3, {r1, r2, r8, r9, r11, sp} ^
13aa09b4: d1157873     	tstle	r5, r3, ror r8
13aa09b8: 061b2b00     	ldreq	r2, [r11], -r0, lsl #22
13aa09bc: d100e1a0     	smlatble	r0, r0, r1, lr
13aa09c0: 4c3a6820     	ldcmi	p8, c6, [r10], #-128
13aa09c4: f7fffb5a     	<unknown>
13aa09c8: 68eb1c30     	stmvs	r11!, {r4, r5, r10, r11, r12} ^
13aa09cc: 309c6819     	addslo	r6, r12, r9, lsl r8
13aa09d0: f000fb2c     	<unknown>
13aa09d4: 2800da21     	stmdahs	r0, {r0, r5, r9, r11, r12, lr, pc}
13aa09d8: 6820f7ff     	stmdavs	r0!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa09dc: fb592415     	blx	0x150e9a3a <.text+0x1649a3a> @ imm = #0x1649056
13aa09e0: 42644640     	rsbmi	r4, r4, #64, #12
13aa09e4: 1c21f002     	stcne	p0, c15, [r1], #-8
13aa09e8: f81be71b     	<unknown>
13aa09ec: 686b2b00     	stmdavs	r11!, {r8, r9, r11, sp} ^
13aa09f0: d1f768ab     	mvnsle	r6, r11, lsr #17
13aa09f4: 2b01d1f4     	blhs	0x13b151cc <.text+0x751cc> @ imm = #0x747d0
13aa09f8: 68ea6813     	stmvs	r10!, {r0, r1, r4, r11, sp, lr} ^
13aa09fc: 2b00d0f0     	blhs	0x13ad4dc4 <.text+0x34dc4> @ imm = #0x343c0
13aa0a00: 68532b0c     	ldmdavs	r3, {r2, r3, r8, r9, r11, sp} ^
13aa0a04: d1ed4c29     	mvnle	r4, r9, lsr #24
13aa0a08: 6820f7ff     	stmdavs	r0!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa0a0c: fb3768eb     	blx	0x1487adc2 <.text+0xddadc2> @ imm = #0xdda3ae
13aa0a10: 1c316818     	ldcne	p8, c6, [r1], #-96
13aa0a14: 3140220c     	<unknown>
13aa0a18: f001ffe6     	<unknown>
13aa0a1c: 6820f7ff     	stmdavs	r0!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa0a20: fb372400     	blx	0x14869a2a <.text+0xdc9a2a> @ imm = #0xdc9002
13aa0a24: 46401c21     	strbmi	r1, [r0], -r1, lsr #24
13aa0a28: e7dd686b     	ldrb	r6, [sp, r11, ror #16]
13aa0a2c: 2b01d1d8     	blhs	0x13b15194 <.text+0x75194> @ imm = #0x74760
13aa0a30: 68ab2b00     	stmvs	r11!, {r8, r9, r11, sp}
13aa0a34: d1d568eb     	bicsle	r6, r5, r11, ror #17
13aa0a38: 68192900     	ldmdavs	r9, {r8, r11, sp}
13aa0a3c: d0d1685b     	sbcsle	r6, r1, r11, asr r8
13aa0a40: 2b0cd1ce     	blhs	0x13dd5180 <.text+0x335180> @ imm = #0x334738
13aa0a44: 7873061b     	ldmdavc	r3!, {r0, r1, r3, r4, r9, r10} ^
13aa0a48: 0e1c2c01     	cdpeq	p12, #0x1, c2, c12, c1, #0x0
13aa0a4c: d000e158     	andle	lr, r0, r8, asr r1
13aa0a50: 68086b73     	stmdavs	r8, {r0, r1, r4, r5, r6, r8, r9, r11, sp, lr}
13aa0a54: 1c373734     	ldcne	p7, c3, [r7], #-208
13aa0a58: 4298d000     	addsmi	sp, r8, #0
13aa0a5c: e14c684a     	<unknown>
13aa0a60: 1c134383     	<unknown>
13aa0a64: d000e147     	andle	lr, r0, r7, asr #2
13aa0a68: 7acb2b00     	bvc	0x12d6b670              @ imm = #-0xd35400
13aa0a6c: d100e126     	<unknown>
13aa0a70: 09834223     	stmibeq	r3, {r0, r1, r5, r9, lr}
13aa0a74: d100e13f     	<unknown>
13aa0a78: 09934223     	ldmibeq	r3, {r0, r1, r5, r9, lr}
13aa0a7c: d100e13b     	<unknown>
13aa0a80: 4c0a6820     	<unknown>
13aa0a84: f7fffafa     	<unknown>
13aa0a88: 68eb1c30     	stmvs	r11!, {r4, r5, r10, r11, r12} ^
13aa0a8c: 68193040     	ldmdavs	r9, {r6, r12, sp}
13aa0a90: e7c17873     	<unknown>
13aa0a94: 061b682d     	ldreq	r6, [r11], -sp, lsr #16
13aa0a98: 2b00d123     	blhs	0x13ad4f2c <.text+0x34f2c> @ imm = #0x3448c
13aa0a9c: 2400e01a     	strhs	lr, [r0], #-26
13aa0aa0: 13aa2a98     	<unknown>
13aa0aa4: 13aa2afc     	<unknown>
13aa0aa8: 13aa40e0     	<unknown>
13aa0aac: 13aa40e4     	<unknown>
13aa0ab0: 13aa40e8     	<unknown>
13aa0ab4: 13aa40ec     	<unknown>
13aa0ab8: 13aa2b00     	<unknown>
13aa0abc: 13aa3000     	<unknown>
13aa0ac0: fffdffff     	<unknown>
13aa0ac4: 13aa2ac4     	<unknown>
13aa0ac8: 13aa04e9     	<unknown>
13aa0acc: 13aa40e0     	<unknown>
13aa0ad0: 34012c63     	strlo	r2, [r1], #-3171
13aa0ad4: d80648aa     	stmdale	r6, {r1, r3, r5, r7, r11, lr}
13aa0ad8: f001fc8c     	<unknown>
13aa0adc: 7873061b     	ldmdavc	r3!, {r0, r1, r3, r4, r9, r10} ^
13aa0ae0: 2b00d0f5     	blhs	0x13ad4ebc <.text+0x34ebc> @ imm = #0x343d4
13aa0ae4: 4ba76818     	blmi	0x1247ab4c              @ imm = #-0x1625fa0
13aa0ae8: f7fffac8     	<unknown>
13aa0aec: 4ba64642     	blmi	0x124323fc              @ imm = #-0x166e6f8
13aa0af0: 601a4ba6     	andsvs	r4, r10, r6, lsr #23
13aa0af4: 6f70429d     	svcvs	#0x70429d
13aa0af8: d100e0a8     	smlatble	r0, r8, r0, lr
13aa0afc: 21022200     	<unknown>
13aa0b00: f001ff5e     	<unknown>
13aa0b04: 4b9f1c04     	blmi	0x12267b1c              @ imm = #-0x1838ff0
13aa0b08: 6818f7ff     	ldmdavs	r8, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa0b0c: fac12c00     	blx	0x12aebb14              @ imm = #-0xfb5000
13aa0b10: db00e66b     	blle	0x13ada4c4 <.text+0x3a4c4> @ imm = #0x399ac
13aa0b14: 46401c21     	strbmi	r1, [r0], -r1, lsr #24
13aa0b18: e765686b     	strb	r6, [r5, -r11, ror #16]!
13aa0b1c: 2b01d000     	blhs	0x13b14b24 <.text+0x74b24> @ imm = #0x74000
13aa0b20: e75f68ab     	ldrb	r6, [pc, -r11, lsr #17]
13aa0b24: 2b00d000     	blhs	0x13ad4b2c <.text+0x34b2c> @ imm = #0x34000
13aa0b28: e75b68eb     	ldrb	r6, [r11, -r11, ror #17]
13aa0b2c: 681d2d00     	ldmdavs	sp, {r8, r10, r11, sp}
13aa0b30: d100e756     	qaddle	lr, r6, r0
13aa0b34: 685b2b28     	ldmdavs	r11, {r3, r5, r8, r9, r11, sp} ^
13aa0b38: d000e752     	andle	lr, r0, r2, asr r7
13aa0b3c: 1c33334c     	ldcne	p3, c3, [r3], #-304
13aa0b40: 781b061b     	ldmdavc	r11, {r0, r1, r3, r4, r9, r10}
13aa0b44: 0e1b2b01     	<unknown>
13aa0b48: d000e0d7     	ldrdle	lr, pc, [r0], -r7
13aa0b4c: 8aeb3b0e     	bhi	0x1356f78c              @ imm = #-0x5313c8
13aa0b50: 041b4a8f     	ldreq	r4, [r11], #-2703
13aa0b54: 0c1b4293     	<unknown>
13aa0b58: d800e0d4     	stmdale	r0, {r2, r4, r6, r7, sp, lr, pc}
13aa0b5c: 6af33301     	bvs	0x1376d768              @ imm = #-0x3333fc
13aa0b60: 62f32417     	rscsvs	r2, r3, #385875968
13aa0b64: e73c686b     	ldr	r6, [r12, -r11, ror #16]!
13aa0b68: 2b00d000     	blhs	0x13ad4b70 <.text+0x34b70> @ imm = #0x34000
13aa0b6c: e73968ab     	ldr	r6, [r9, -r11, lsr #17]!
13aa0b70: 2b01d000     	blhs	0x13b14b78 <.text+0x74b78> @ imm = #0x74000
13aa0b74: e73568eb     	ldr	r6, [r5, -r11, ror #17]!
13aa0b78: 68182800     	ldmdavs	r8, {r11, sp}
13aa0b7c: d100e730     	<unknown>
13aa0b80: 685b2b24     	ldmdavs	r11, {r2, r5, r8, r9, r11, sp} ^
13aa0b84: d000e72c     	andle	lr, r0, r12, lsr #14
13aa0b88: 1c313110     	ldcne	p1, c3, [r1], #-64
13aa0b8c: 2224f001     	eorhs	pc, r4, #1
13aa0b90: ff2be746     	<unknown>
13aa0b94: 686b2b00     	stmdavs	r11!, {r8, r9, r11, sp} ^
13aa0b98: d000e722     	andle	lr, r0, r2, lsr #14
13aa0b9c: 68ab2b01     	stmvs	r11!, {r0, r8, r9, r11, sp}
13aa0ba0: d000e71e     	andle	lr, r0, lr, lsl r7
13aa0ba4: 68ea6813     	stmvs	r10!, {r0, r1, r4, r11, sp, lr} ^
13aa0ba8: 2b00d100     	blhs	0x13ad4fb0 <.text+0x34fb0> @ imm = #0x34400
13aa0bac: e7196853     	<unknown>
13aa0bb0: 2b06d000     	blhs	0x13c54bb8 <.text+0x1b4bb8> @ imm = #0x1b4000
13aa0bb4: e7157873     	<unknown>
13aa0bb8: 061b2b00     	ldreq	r2, [r11], -r0, lsl #22
13aa0bbc: d100e0a0     	smlatble	r0, r0, r0, lr
13aa0bc0: 4c746820     	ldclmi	p8, c6, [r4], #-128
13aa0bc4: f7fffa5a     	<unknown>
13aa0bc8: 68eb1c30     	stmvs	r11!, {r4, r5, r10, r11, r12} ^
13aa0bcc: 6819309c     	ldmdavs	r9, {r2, r3, r4, r7, r12, sp}
13aa0bd0: f000fa0c     	<unknown>
13aa0bd4: e6fe686b     	ldrbt	r6, [lr], r11, ror #16
13aa0bd8: 2b01d000     	blhs	0x13b14be0 <.text+0x74be0> @ imm = #0x74000
13aa0bdc: e70168ab     	str	r6, [r1, -r11, lsr #17]
13aa0be0: 2b00d000     	blhs	0x13ad4be8 <.text+0x34be8> @ imm = #0x34000
13aa0be4: e6fd68eb     	ldrbt	r6, [sp], r11, ror #17
13aa0be8: 68192900     	ldmdavs	r9, {r8, r11, sp}
13aa0bec: d100e6f8     	strdle	lr, pc, [r0, -r8]
13aa0bf0: 685b2b20     	ldmdavs	r11, {r5, r8, r9, r11, sp} ^
13aa0bf4: d000e6f4     	strdle	lr, pc, [r0], -r4
13aa0bf8: 684b2b04     	stmdavs	r11, {r2, r8, r9, r11, sp} ^
13aa0bfc: d8b11c34     	ldmle	r1!, {r2, r4, r5, r10, r11, r12}
13aa0c00: 34501c20     	ldrblo	r1, [r0], #-3104
13aa0c04: 2220f001     	eorhs	pc, r0, #1
13aa0c08: feef7873     	mcr2	p8, #0x7, r7, c15, c3, #0x3
13aa0c0c: 061b2b00     	ldreq	r2, [r11], -r0, lsl #22
13aa0c10: d0774d60     	rsbsle	r4, r7, r0, ror #26
13aa0c14: 6828f7ff     	stmdavs	r8!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa0c18: fa311c30     	blx	0x146e7ce0 <.text+0xc47ce0> @ imm = #0xc470c0
13aa0c1c: 1c21309c     	stcne	p0, c3, [r1], #-624
13aa0c20: f000fa22     	<unknown>
13aa0c24: 1e04d1ff     	mcrne	p1, #0x0, sp, c4, c15, #0x7
13aa0c28: 6828f7ff     	stmdavs	r8!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa0c2c: fa314640     	blx	0x146f2534 <.text+0xc52534> @ imm = #0xc51900
13aa0c30: 1c21e6d8     	stcne	p6, c14, [r1], #-864
13aa0c34: 6f3e4640     	svcvs	#0x3e4640
13aa0c38: 1c29e5f1     	stcne	p5, c14, [r9], #-964
13aa0c3c: 464c20fa     	<unknown>
13aa0c40: 0080f001     	addeq	pc, r0, r1
13aa0c44: fbd76823     	blx	0x1307acda              @ imm = #-0xa25f72
13aa0c48: 3301d0f8     	<unknown>
13aa0c4c: e69e2101     	ldr	r2, [lr], r1, lsl #2
13aa0c50: e7554643     	ldrb	r4, [r5, -r3, asr #12]
13aa0c54: 68d84950     	ldmvs	r8, {r4, r6, r8, r11, lr} ^
13aa0c58: 2214f001     	andshs	pc, r4, #1
13aa0c5c: fb9b2800     	blx	0x1216ac66              @ imm = #-0x1935ffe
13aa0c60: d12a4a4e     	<unknown>
13aa0c64: 7813061b     	ldmdavc	r3, {r0, r1, r3, r4, r9, r10}
13aa0c68: 2b00d005     	blhs	0x13ad4c84 <.text+0x34c84> @ imm = #0x34014
13aa0c6c: 24054264     	strhs	r4, [r5], #-612
13aa0c70: 1c254640     	stcne	p6, c4, [r5], #-256
13aa0c74: 1c29e5d3     	stcne	p5, c14, [r9], #-844
13aa0c78: 23017013     	<unknown>
13aa0c7c: 2301425b     	<unknown>
13aa0c80: 60534847     	subsvs	r4, r3, r7, asr #16
13aa0c84: 21001c15     	<unknown>
13aa0c88: f001fec2     	<unknown>
13aa0c8c: 6068686b     	rsbvs	r6, r8, r11, ror #16
13aa0c90: 1c042b00     	<unknown>
13aa0c94: db062000     	blle	0x13c28c9c <.text+0x188c9c> @ imm = #0x188000
13aa0c98: 213ef001     	teqhs	lr, r1
13aa0c9c: fedd1e04     	cdp2	p14, #0xd, c1, c13, c4, #0x0
13aa0ca0: d1001c2c     	<unknown>
13aa0ca4: 2c00dae3     	<unknown>
13aa0ca8: 686b2b00     	stmdavs	r11!, {r8, r9, r11, sp} ^
13aa0cac: dbe06868     	blle	0x132bae54              @ imm = #-0x7e5e60
13aa0cb0: f001fed6     	<unknown>
13aa0cb4: 1c25e7dc     	stcne	p7, c14, [r5], #-880
13aa0cb8: 24064264     	strhs	r4, [r6], #-612
13aa0cbc: e7d8890b     	ldrb	r8, [r8, r11, lsl #18]
13aa0cc0: 041a0c13     	ldreq	r0, [r10], #-3091
13aa0cc4: 2b0ad04d     	blhs	0x13d54e00 <.text+0x2b4e00> @ imm = #0x2b4134
13aa0cc8: 0c132b64     	<unknown>
13aa0ccc: d03c23fa     	ldrshtle	r2, [r12], -r10
13aa0cd0: 0c12009b     	<unknown>
13aa0cd4: 429ad10f     	addsmi	sp, r10, #-1073741821
13aa0cd8: 7a8a2a00     	bvc	0x11d2b4e0              @ imm = #-0x1d75800
13aa0cdc: d1020903     	<unknown>
13aa0ce0: 4223d009     	eormi	sp, r3, #9
13aa0ce4: 06130e1a     	sadd16eq	r0, r3, r10
13aa0ce8: 2a01d000     	bhs	0x13b14cf0 <.text+0x74cf0> @ imm = #0x74000
13aa0cec: e6c8683b     	<unknown>
13aa0cf0: 095b4213     	ldmdbeq	r11, {r0, r1, r4, r9, lr} ^
13aa0cf4: d000e6c3     	andle	lr, r0, r3, asr #13
13aa0cf8: 2410e671     	ldrhs	lr, [r0], #-1649
13aa0cfc: 6af33301     	bvs	0x1376d908              @ imm = #-0x3333fc
13aa0d00: 62f3240a     	rscsvs	r2, r3, #167772160
13aa0d04: e66c1c30     	uqasx	r1, r12, r0
13aa0d08: 309c1c29     	addslo	r1, r12, r9, lsr #24
13aa0d0c: f000fa5e     	<unknown>
13aa0d10: 1c033316     	<unknown>
13aa0d14: d0142800     	andsle	r2, r4, r0, lsl #16
13aa0d18: db0e692b     	blle	0x13e3b1cc <.text+0x39b1cc> @ imm = #0x39a4ac
13aa0d1c: 781b07da     	ldmdavc	r11, {r1, r3, r4, r6, r7, r8, r9, r10}
13aa0d20: d4066a33     	strle	r6, [r6], #-2611
13aa0d24: 33016233     	<unknown>
13aa0d28: 1c28f001     	stcne	p0, c15, [r8], #-4
13aa0d2c: fe65e678     	mcr2	p6, #0x3, lr, c5, c8, #0x3
13aa0d30: 6a733301     	bvs	0x1576d93c <.text+0x1ccd93c> @ imm = #0x1cccc04
13aa0d34: 6273e7f7     	rsbsvs	lr, r3, #64749568
13aa0d38: 6af33301     	bvs	0x1376d944              @ imm = #-0x3333fc
13aa0d3c: 62f3e64e     	rscsvs	lr, r3, #81788928
13aa0d40: 6ab33301     	bvs	0x1276d94c              @ imm = #-0x13333fc
13aa0d44: 62b3e64a     	adcsvs	lr, r3, #77594624
13aa0d48: 7a8a2a00     	bvc	0x11d2b550              @ imm = #-0x1d75800
13aa0d4c: d1020883     	smlabble	r2, r3, r8, r0
13aa0d50: 4223d0d1     	eormi	sp, r3, #209
13aa0d54: 06130e1a     	sadd16eq	r0, r3, r10
13aa0d58: 2a01d000     	bhs	0x13b14d60 <.text+0x74d60> @ imm = #0x74000
13aa0d5c: e690683b     	<unknown>
13aa0d60: 08dbe7c6     	ldmeq	r11, {r1, r2, r6, r7, r8, r9, r10, sp, lr, pc} ^
13aa0d64: 7a8a2a00     	bvc	0x11d2b56c              @ imm = #-0x1d75800
13aa0d68: d1014220     	<unknown>
13aa0d6c: d0c40613     	sbcle	r0, r4, r3, lsl r6
13aa0d70: 0e1a2a01     	<unknown>
13aa0d74: d000e683     	andle	lr, r0, r3, lsl #13
13aa0d78: 683b085b     	ldmdavs	r11!, {r0, r1, r3, r4, r6, r11}
13aa0d7c: e7b90000     	ldr	r0, [r9, r0]!
13aa0d80: 00002710     	andeq	r2, r0, r0, lsl r7
13aa0d84: 13aa40ec     	<unknown>
13aa0d88: 13aa40f0     	<unknown>
13aa0d8c: 00020002     	andeq	r0, r2, r2
13aa0d90: 000005dc     	ldrdeq	r0, r1, [r0], -r12
13aa0d94: 13aa40e4     	<unknown>
13aa0d98: 13aa2b00     	<unknown>
13aa0d9c: 13aa3000     	<unknown>
13aa0da0: 13aa2b14     	<unknown>
13aa0da4: b5304b0a     	ldrlt	r4, [r0, #-0xb0a]!
13aa0da8: b0841c0d     	addlt	r1, r4, sp, lsl #24
13aa0dac: 68192300     	ldmdavs	r9, {r8, r9, sp}
13aa0db0: 4c089300     	<unknown>
13aa0db4: 93012301     	<unknown>
13aa0db8: 930222c0     	<unknown>
13aa0dbc: 23099403     	<unknown>
13aa0dc0: f000fe7e     	<unknown>
13aa0dc4: 7823b004     	stmdavc	r3!, {r2, r12, sp, pc}
13aa0dc8: 702bbc30     	eorvc	r11, r11, r0, lsr r12
13aa0dcc: bc024708     	<unknown>
13aa0dd0: 13ab0188     	<unknown>
13aa0dd4: 13aa8120     	<unknown>
13aa0dd8: b5701c1e     	ldrblt	r1, [r0, #-0xc1e]!
13aa0ddc: 4b0d0409     	blmi	0x13de1e08 <.text+0x341e08> @ imm = #0x341024
13aa0de0: 681d0412     	ldmdavs	sp, {r1, r4, r10}
13aa0de4: b0844c0c     	addlt	r4, r4, r12, lsl #24
13aa0de8: 0c090c12     	<unknown>
13aa0dec: 23029100     	<unknown>
13aa0df0: 92019302     	andls	r9, r1, #134217728
13aa0df4: 1c2922c0     	stcne	p2, c2, [r9], #-768
13aa0df8: 23079403     	<unknown>
13aa0dfc: f000fe60     	<unknown>
13aa0e00: 88227863     	stmdahi	r2!, {r0, r1, r5, r6, r11, r12, sp, lr}
13aa0e04: 0a12021b     	beq	0x13f21678 <.text+0x481678> @ imm = #0x48086c
13aa0e08: 4313b004     	tstmi	r3, #4
13aa0e0c: 8033bc70     	eorshi	r11, r3, r0, ror r12
13aa0e10: bc024708     	<unknown>
13aa0e14: 13ab0188     	<unknown>
13aa0e18: 13aa8120     	<unknown>
13aa0e1c: b530881c     	ldrlt	r8, [r0, #-0x81c]!
13aa0e20: 785b4d0d     	ldmdavc	r11, {r0, r2, r3, r8, r10, r11, lr} ^
13aa0e24: 0a24021b     	beq	0x143a1698 <.text+0x901698> @ imm = #0x90086c
13aa0e28: 4323802b     	<unknown>
13aa0e2c: 4b0b0409     	blmi	0x13d61e58 <.text+0x2c1e58> @ imm = #0x2c1024
13aa0e30: 681c0412     	ldmdavs	r12, {r1, r4, r10}
13aa0e34: b0840c09     	addlt	r0, r4, r9, lsl #24
13aa0e38: 0c122302     	<unknown>
13aa0e3c: 91009201     	<unknown>
13aa0e40: 93021c21     	<unknown>
13aa0e44: 22402308     	subhs	r2, r0, #8, #6
13aa0e48: 9503f000     	strls	pc, [r3, #-0x0]
13aa0e4c: fe39b004     	cdp2	p0, #0x3, c11, c9, c4, #0x0
13aa0e50: bc30bc02     	ldclt	p12, c11, [r0], #-8
13aa0e54: 47080000     	strmi	r0, [r8, -r0]
13aa0e58: 13aa8120     	<unknown>
13aa0e5c: 13ab0188     	<unknown>
13aa0e60: b5304b0c     	ldrlt	r4, [r0, #-0xb0c]!
13aa0e64: b0841c0d     	addlt	r1, r4, sp, lsl #24
13aa0e68: 68192300     	ldmdavs	r9, {r8, r9, sp}
13aa0e6c: 4c0a9300     	<unknown>
13aa0e70: 93012302     	<unknown>
13aa0e74: 930222c0     	<unknown>
13aa0e78: 230f9403     	<unknown>
13aa0e7c: f000fe20     	<unknown>
13aa0e80: 88227863     	stmdahi	r2!, {r0, r1, r5, r6, r11, r12, sp, lr}
13aa0e84: 0a12021b     	beq	0x13f216f8 <.text+0x4816f8> @ imm = #0x48086c
13aa0e88: 4313b004     	tstmi	r3, #4
13aa0e8c: 802bbc30     	eorhi	r11, r11, r0, lsr r12
13aa0e90: bc024708     	<unknown>
13aa0e94: 13ab0188     	<unknown>
13aa0e98: 13aa8120     	<unknown>
13aa0e9c: b5004b09     	strlt	r4, [r0, #-0xb09]
13aa0ea0: 0409681a     	streq	r6, [r9], #-2074
13aa0ea4: b0842300     	addlt	r2, r4, r0, lsl #6
13aa0ea8: 0c099100     	<unknown>
13aa0eac: 93019302     	<unknown>
13aa0eb0: 93031c11     	<unknown>
13aa0eb4: 23102240     	tsths	r0, #64, #4
13aa0eb8: f000fe02     	<unknown>
13aa0ebc: b004bc02     	andlt	r11, r4, r2, lsl #24
13aa0ec0: 47080000     	strmi	r0, [r8, -r0]
13aa0ec4: 13ab0188     	<unknown>
13aa0ec8: b5004b08     	strlt	r4, [r0, #-0xb08]
13aa0ecc: b084681a     	addlt	r6, r4, r10, lsl r8
13aa0ed0: 23009300     	<unknown>
13aa0ed4: 93012303     	<unknown>
13aa0ed8: 93029103     	<unknown>
13aa0edc: 23111c11     	tsths	r1, #4352
13aa0ee0: 22c0f000     	sbchs	pc, r0, #0
13aa0ee4: fdedb004     	stc2l	p0, c11, [sp, #16]!
13aa0ee8: bc024708     	<unknown>
13aa0eec: 13ab0188     	<unknown>
13aa0ef0: b5004b09     	strlt	r4, [r0, #-0xb09]
13aa0ef4: 0409681a     	streq	r6, [r9], #-2074
13aa0ef8: b0842300     	addlt	r2, r4, r0, lsl #6
13aa0efc: 0c099100     	<unknown>
13aa0f00: 93019302     	<unknown>
13aa0f04: 93031c11     	<unknown>
13aa0f08: 231b2240     	tsths	r11, #64, #4
13aa0f0c: f000fdd8     	<unknown>
13aa0f10: b004bc02     	andlt	r11, r4, r2, lsl #24
13aa0f14: 47080000     	strmi	r0, [r8, -r0]
13aa0f18: 13ab0188     	<unknown>
13aa0f1c: b5004b09     	strlt	r4, [r0, #-0xb09]
13aa0f20: 0409681a     	streq	r6, [r9], #-2074
13aa0f24: b0842300     	addlt	r2, r4, r0, lsl #6
13aa0f28: 0c099100     	<unknown>
13aa0f2c: 93019302     	<unknown>
13aa0f30: 93031c11     	<unknown>
13aa0f34: 23202240     	<unknown>
13aa0f38: f000fdc2     	<unknown>
13aa0f3c: b004bc02     	andlt	r11, r4, r2, lsl #24
13aa0f40: 47080000     	strmi	r0, [r8, -r0]
13aa0f44: 13ab0188     	<unknown>
13aa0f48: b5f06807     	ldrblt	r6, [r0, #0x807]!
13aa0f4c: 30267803     	eorlo	r7, r6, r3, lsl #16
13aa0f50: b081061b     	addlt	r0, r1, r11, lsl r6
13aa0f54: 466c0e1e     	uqadd16mi	r0, r12, lr
13aa0f58: 34021c0d     	strlo	r1, [r2], #-3085
13aa0f5c: 1c381c31     	ldcne	p12, c1, [r8], #-196
13aa0f60: 22041c23     	andhs	r1, r4, #8960
13aa0f64: f7ffff38     	<unknown>
13aa0f68: 2800db21     	stmdahs	r0, {r0, r5, r8, r9, r11, r12, lr, pc}
13aa0f6c: 6869070b     	stmdavs	r9!, {r0, r1, r3, r8, r9, r10} ^
13aa0f70: d4228822     	strtle	r8, [r2], #-2082
13aa0f74: 4b1c4013     	blmi	0x141b0fc8 <.text+0x710fc8> @ imm = #0x71004c
13aa0f78: 8023074b     	eorhi	r0, r3, r11, asr #14
13aa0f7c: d5238823     	strle	r8, [r3, #-0x823]!
13aa0f80: 22804313     	addhs	r4, r0, #1275068416
13aa0f84: 8023078b     	eorhi	r0, r3, r11, lsl #15
13aa0f88: d5238823     	strle	r8, [r3, #-0x823]!
13aa0f8c: 22404313     	subhs	r4, r0, #1275068416
13aa0f90: 802307cb     	eorhi	r0, r3, r11, asr #15
13aa0f94: d5238823     	strle	r8, [r3, #-0x823]!
13aa0f98: 22204313     	eorhs	r4, r0, #1275068416
13aa0f9c: 80231c38     	eorhi	r1, r3, r8, lsr r12
13aa0fa0: 1c312204     	ldcne	p2, c2, [r1], #-16
13aa0fa4: 1c23f7ff     	stcne	p7, c15, [r3], #-1020
13aa0fa8: ff392800     	<unknown>
13aa0fac: db002000     	blle	0x13aa8fb4 <.text+0x8fb4> @ imm = #0x8000
13aa0fb0: b001bcf0     	strdlt	r11, r12, [r1], -r0
13aa0fb4: bc024708     	<unknown>
13aa0fb8: 88232280     	stmdahi	r3!, {r7, r9, sp}
13aa0fbc: 00524313     	subseq	r4, r2, r3, lsl r3
13aa0fc0: 8023074b     	eorhi	r0, r3, r11, asr #14
13aa0fc4: d4db8823     	ldrble	r8, [r11], #2083
13aa0fc8: 22804393     	addhs	r4, r0, #1275068418
13aa0fcc: 8023078b     	eorhi	r0, r3, r11, lsl #15
13aa0fd0: d4db8823     	ldrble	r8, [r11], #2083
13aa0fd4: 22404393     	subhs	r4, r0, #1275068418
13aa0fd8: 802307cb     	eorhi	r0, r3, r11, asr #15
13aa0fdc: d4db8823     	ldrble	r8, [r11], #2083
13aa0fe0: 22204393     	eorhs	r4, r0, #1275068418
13aa0fe4: e7da0000     	ldrb	r0, [r10, r0]
13aa0fe8: fffffeff     	<unknown>
13aa0fec: b5704b0d     	ldrblt	r4, [r0, #-0xb0d]!
13aa0ff0: b0841c0e     	addlt	r1, r4, lr, lsl #24
13aa0ff4: 68192300     	ldmdavs	r9, {r8, r9, sp}
13aa0ff8: 68004d0b     	stmdavs	r0, {r0, r1, r3, r8, r10, r11, lr}
13aa0ffc: 93009301     	<unknown>
13aa1000: 23069302     	<unknown>
13aa1004: 22c02313     	sbchs	r2, r0, #1275068416
13aa1008: 9503f000     	strls	pc, [r3, #-0x0]
13aa100c: fd591c29     	ldc2l	p12, c1, [r9, #-164]
13aa1010: 1c042206     	<unknown>
13aa1014: 1c30f001     	ldcne	p0, c15, [r0], #-4
13aa1018: fce71c20     	stc2l	p12, c1, [r7], #128
13aa101c: b004bc70     	andlt	r11, r4, r0, ror r12
13aa1020: bc024708     	<unknown>
13aa1024: 13ab0188     	<unknown>
13aa1028: 13aa8120     	<unknown>
13aa102c: b5304d0c     	ldrlt	r4, [r0, #-0xd0c]!
13aa1030: b0841c04     	addlt	r1, r4, r4, lsl #24
13aa1034: 22061c28     	andhs	r1, r6, #40, #24
13aa1038: f001fcd6     	<unknown>
13aa103c: 4b096819     	blmi	0x13cfb0a8 <.text+0x25b0a8> @ imm = #0x25a064
13aa1040: 23009300     	<unknown>
13aa1044: 93012306     	<unknown>
13aa1048: 93026820     	<unknown>
13aa104c: 22402314     	subhs	r2, r0, #20, #6
13aa1050: 9503f000     	strls	pc, [r3, #-0x0]
13aa1054: fd35b004     	ldc2	p0, c11, [r5, #-16]!
13aa1058: bc30bc02     	ldclt	p12, c11, [r0], #-8
13aa105c: 47080000     	strmi	r0, [r8, -r0]
13aa1060: 13aa8120     	<unknown>
13aa1064: 13ab0188     	<unknown>
13aa1068: b5f04657     	ldrblt	r4, [r0, #0x657]!
13aa106c: 464e4645     	strbmi	r4, [lr], -r5, asr #12
13aa1070: b4e0b087     	strbtlt	r11, [r0], #135
13aa1074: 466e361a     	uqadd16mi	r3, lr, r10
13aa1078: 46811c0c     	strmi	r1, [r1], r12, lsl #24
13aa107c: 68001c31     	stmdavs	r0, {r0, r4, r5, r10, r11, r12}
13aa1080: f7fffeee     	<unknown>
13aa1084: 2800da00     	stmdahs	r0, {r9, r11, r12, lr, pc}
13aa1088: e06f6821     	rsb	r6, pc, r1, lsr #16
13aa108c: 88320708     	ldmdahi	r2!, {r3, r8, r9, r10}
13aa1090: d4624b37     	strbtle	r4, [r2], #-2871
13aa1094: 401a06cb     	andsmi	r0, r10, r11, asr #13
13aa1098: d5642302     	strble	r2, [r4, #-0x302]!
13aa109c: 431a0413     	tstmi	r10, #318767104
13aa10a0: 0c1a8831     	<unknown>
13aa10a4: 4291d005     	addsmi	sp, r1, #5
13aa10a8: 464b6818     	<unknown>
13aa10ac: f7fffef6     	<unknown>
13aa10b0: 2800db5a     	stmdahs	r0, {r1, r3, r4, r6, r8, r9, r11, r12, lr, pc}
13aa10b4: a8042100     	stmdage	r4, {r8, sp}
13aa10b8: 22084682     	andhs	r4, r8, #136314880
13aa10bc: f001f900     	<unknown>
13aa10c0: 68602300     	stmdavs	r0!, {r8, r9, sp} ^
13aa10c4: 469c4680     	ldrmi	r4, [r12], r0, lsl #13
13aa10c8: 2800d925     	stmdahs	r0, {r0, r2, r5, r8, r11, r12, lr, pc}
13aa10cc: 1c264f29     	stcne	p15, c4, [r6], #-164
13aa10d0: 21013608     	<unknown>
13aa10d4: 2301425b     	<unknown>
13aa10d8: 25005d74     	strhs	r5, [r0, #-0xd74]
13aa10dc: 20011c1a     	andhs	r1, r1, r10, lsl r12
13aa10e0: 400a085b     	andmi	r0, r10, r11, asr r8
13aa10e4: 4204d000     	andmi	sp, r4, #0
13aa10e8: 404a2a00     	submi	r2, r10, r0, lsl #20
13aa10ec: d000407b     	andle	r4, r0, r11, ror r0
13aa10f0: 00402880     	subeq	r2, r0, r0, lsl #17
13aa10f4: ddf33501     	ldclle	p5, c3, [r3, #4]!
13aa10f8: 2d06dbee     	<unknown>
13aa10fc: 43db0f5a     	bicsmi	r0, r11, #360
13aa1100: 00db0f5b     	sbcseq	r0, r11, r11, asr pc
13aa1104: 1c084098     	<unknown>
13aa1108: 1c034650     	<unknown>
13aa110c: 54832301     	strpl	r2, [r3], #769
13aa1110: 449c3606     	ldrmi	r3, [r12], #1542
13aa1114: 45c4d3dd     	strbmi	sp, [r4, #0x3dd]
13aa1118: 4c174648     	<unknown>
13aa111c: 68054651     	stmdavs	r5, {r0, r4, r6, r9, r10, lr}
13aa1120: 22081c20     	andhs	r1, r8, #32, #24
13aa1124: f001fc60     	<unknown>
13aa1128: 4b146819     	blmi	0x13fbb194 <.text+0x51b194> @ imm = #0x51a064
13aa112c: 23009300     	<unknown>
13aa1130: 93012308     	<unknown>
13aa1134: 93021c28     	<unknown>
13aa1138: 22402316     	subhs	r2, r0, #1476395008
13aa113c: 9403f000     	strls	pc, [r3], #-0
13aa1140: fcbf2800     	ldc2	p8, c2, [pc], #0
13aa1144: db112000     	blle	0x13ee914c <.text+0x44914c> @ imm = #0x448000
13aa1148: b007bc38     	andlt	r11, r7, r8, lsr r12
13aa114c: 469846a1     	ldrmi	r4, [r8], r1, lsr #13
13aa1150: 46aabcf0     	<unknown>
13aa1154: bc024708     	<unknown>
13aa1158: 2301431a     	<unknown>
13aa115c: 04130c1a     	ldreq	r0, [r3], #-3098
13aa1160: 06cbd49a     	<unknown>
13aa1164: 4b06401a     	blmi	0x13c311d4 <.text+0x1911d4> @ imm = #0x190068
13aa1168: e79b2015     	<unknown>
13aa116c: 4240e7eb     	submi	lr, r0, #61603840
13aa1170: 0000fffe     	<unknown>
13aa1174: edb88320     	ldc	p3, c8, [r8, #128]!
13aa1178: 13aa8120     	<unknown>
13aa117c: 13ab0188     	<unknown>
13aa1180: 0000fffd     	<unknown>
13aa1184: b5704b0f     	ldrblt	r4, [r0, #-0xb0f]!
13aa1188: 4d0f6819     	stcmi	p8, c6, [pc, #-100]     @ 0x13aa112c <.text+0x112c>
13aa118c: b0832381     	addlt	r2, r3, r1, lsl #7
13aa1190: 68001c2a     	stmdavs	r0, {r1, r3, r5, r10, r11, r12}
13aa1194: 93002308     	<unknown>
13aa1198: f000fcc4     	<unknown>
13aa119c: ae011c04     	cdpge	p12, #0x0, c1, c1, c4, #0x0
13aa11a0: 1c291c30     	stcne	p12, c1, [r9], #-192
13aa11a4: 2208f001     	andhs	pc, r8, #1
13aa11a8: fc1f1e20     	<unknown>
13aa11ac: db0478b3     	blle	0x13bbf480 <.text+0x11f480> @ imm = #0x11e2cc
13aa11b0: 07dad405     	ldrbeq	sp, [r10, r5, lsl #8]
13aa11b4: 20184240     	andshs	r4, r8, r0, asr #4
13aa11b8: b003bc70     	andlt	r11, r3, r0, ror r12
13aa11bc: bc024708     	<unknown>
13aa11c0: 2000e7f9     	strdhs	lr, pc, [r0], -r9
13aa11c4: 13ab0188     	<unknown>
13aa11c8: 13aa8120     	<unknown>
13aa11cc: b5701c06     	ldrblt	r1, [r0, #-0xc06]!
13aa11d0: 1c0d1c08     	<unknown>
13aa11d4: b0812104     	addlt	r2, r1, r4, lsl #2
13aa11d8: f001fc46     	<unknown>
13aa11dc: 1e04d021     	cdpne	p0, #0x0, c13, c4, c1, #0x1
13aa11e0: 8aea4912     	bhi	0x13533630              @ imm = #-0x56dbb8
13aa11e4: 04121853     	ldreq	r1, [r2], #-2131
13aa11e8: 021b1852     	andseq	r1, r11, #5373952
13aa11ec: 0e120c1b     	mrceq	p12, #0x0, r0, c2, c11, #0x0
13aa11f0: 43138023     	tstmi	r3, #35
13aa11f4: 43db8063     	bicsmi	r8, r11, #99
13aa11f8: 4b0d2203     	blmi	0x13de9a0c <.text+0x349a0c> @ imm = #0x34880c
13aa11fc: 68196830     	ldmdavs	r9, {r4, r5, r11, sp, lr}
13aa1200: 92008aeb     	andls	r8, r0, #962560
13aa1204: 1c22f000     	stcne	p0, c15, [r2], #-0
13aa1208: fcb92800     	ldc2	p8, c2, [r9], #0
13aa120c: db061c28     	blle	0x13c282b4 <.text+0x1882b4> @ imm = #0x1870a0
13aa1210: 2104f001     	<unknown>
13aa1214: fc2d2800     	stc2	p8, c2, [sp], #-0
13aa1218: d0042000     	andle	r2, r4, r0
13aa121c: b001bc70     	andlt	r11, r1, r0, ror r12
13aa1220: bc024708     	<unknown>
13aa1224: 20164240     	andshs	r4, r6, r0, asr #4
13aa1228: e7f80000     	ldrb	r0, [r8, r0]!
13aa122c: fffc0000     	<unknown>
13aa1230: 13ab0188     	<unknown>
13aa1234: b5f04657     	ldrblt	r4, [r0, #0x657]!
13aa1238: 4646b4c0     	strbmi	r11, [r6], -r0, asr #9
13aa123c: 4b386b47     	blmi	0x148bbf60 <.text+0xe1bf60> @ imm = #0xe1ad1c
13aa1240: 681d6b83     	ldmdavs	sp, {r0, r1, r7, r8, r9, r11, sp, lr}
13aa1244: b0811c04     	addlt	r1, r1, r4, lsl #24
13aa1248: 468a4690     	<unknown>
13aa124c: 2b00db05     	blhs	0x13ad7e68 <.text+0x37e68> @ imm = #0x36c14
13aa1250: 6b832b00     	blvs	0x11b6be58              @ imm = #-0x1f35400
13aa1254: dd266bc3     	<unknown>
13aa1258: 42abd323     	adcmi	sp, r11, #-1946157056
13aa125c: 230063a3     	<unknown>
13aa1260: 6ba62e00     	blvs	0x1242ca68              @ imm = #-0x1674800
13aa1264: d0256be0     	eorle	r6, r5, r0, ror #23
13aa1268: 19c08802     	stmibne	r0, {r1, r11, pc} ^
13aa126c: 23ff1c11     	<unknown>
13aa1270: 40190a12     	andsmi	r0, r9, r2, lsl r10
13aa1274: 02094311     	andeq	r4, r9, #1140850688
13aa1278: 88424013     	stmdahi	r2, {r0, r1, r4, lr} ^
13aa127c: 021b0a12     	andseq	r0, r11, #73728
13aa1280: 431343db     	tstmi	r3, #1811939331
13aa1284: 041b0c1b     	ldreq	r0, [r11], #-3099
13aa1288: 428bd026     	addmi	sp, r11, #38
13aa128c: 230063e3     	<unknown>
13aa1290: 63a32014     	<unknown>
13aa1294: 4240b001     	submi	r11, r0, #1
13aa1298: bc184698     	<unknown>
13aa129c: 46a2bcf0     	<unknown>
13aa12a0: bc024708     	<unknown>
13aa12a4: 2f00d0d9     	svchs	#0xd0d9
13aa12a8: 2d00d0d7     	stchs	p0, c13, [r0, #-860]
13aa12ac: 6ba62e00     	blvs	0x1242cab4              @ imm = #-0x1674800
13aa12b0: d1d94b1c     	bicsle	r4, r9, r12, lsl r11
13aa12b4: 68192382     	ldmdavs	r9, {r1, r7, r8, r9, sp}
13aa12b8: 93006820     	<unknown>
13aa12bc: 1c3a1c2b     	ldcne	p12, c1, [r10], #-172
13aa12c0: f000fc5c     	<unknown>
13aa12c4: 63a02803     	movvs	r2, #196608
13aa12c8: dc212800     	stcle	p8, c2, [r1], #-0
13aa12cc: d0262800     	eorle	r2, r6, r0, lsl #16
13aa12d0: db012017     	blle	0x13ae9334 <.text+0x49334> @ imm = #0x4805c
13aa12d4: 424063a6     	submi	r6, r0, #-1744830462
13aa12d8: e7dd6be3     	ldrb	r6, [sp, r3, ror #23]
13aa12dc: 464219db     	<unknown>
13aa12e0: 80113304     	andshi	r3, r1, r4, lsl #6
13aa12e4: 46526013     	uadd16mi	r6, r2, r3
13aa12e8: 1d0b041b     	stcne	p4, c0, [r11, #-108]
13aa12ec: 0c1907cb     	<unknown>
13aa12f0: d5021c4b     	strle	r1, [r2, #-0xc4b]
13aa12f4: 041b0c19     	ldreq	r0, [r11], #-3097
13aa12f8: 6ba34299     	blvs	0x12371d64              @ imm = #-0x172f59c
13aa12fc: dc096ba3     	<unknown>
13aa1300: 1a5b63a3     	bne	0x1517a194 <.text+0x16da194> @ imm = #0x16d8e8c
13aa1304: 6be32000     	blvs	0x1336930c              @ imm = #-0x738000
13aa1308: 185b63e3     	ldmdane	r11, {r0, r1, r5, r6, r7, r8, r9, sp, lr} ^
13aa130c: e7c363e6     	strb	r6, [r3, r6, ror #7]
13aa1310: e7a92300     	str	r2, [r9, r0, lsl #6]!
13aa1314: 200f63a3     	andhs	r6, pc, r3, lsr #7
13aa1318: 63e3e7bb     	<unknown>
13aa131c: 63a0e7ba     	movvs	lr, #48758784
13aa1320: 13ab0140     	<unknown>
13aa1324: 13ab0188     	<unknown>
13aa1328: 23006383     	<unknown>
13aa132c: 63c32000     	bicvs	r2, r3, #0
13aa1330: 47700000     	ldrbmi	r0, [r0, -r0]!
13aa1334: b5f00409     	ldrblt	r0, [r0, #0x409]!
13aa1338: 0c0fb085     	<unknown>
13aa133c: 21401c05     	mrshs	r1, spsr
13aa1340: f7fffdec     	<unknown>
13aa1344: 1e04db53     	<unknown>
13aa1348: 482ff001     	stmdami	pc!, {r0, r12, sp, lr, pc}
13aa134c: f8531c28     	<unknown>
13aa1350: 2100f7ff     	<unknown>
13aa1354: fde31e04     	stc2l	p14, c1, [r3, #16]!
13aa1358: db4a482c     	blle	0x14d33410 <.text+0x1293410> @ imm = #0x12920b0
13aa135c: f001f84a     	<unknown>
13aa1360: 1c282128     	stcne	p1, c2, [r8], #-160
13aa1364: f7fffdda     	<unknown>
13aa1368: 1e04db41     	<unknown>
13aa136c: 1c282108     	stcne	p1, c2, [r8], #-32
13aa1370: f7fffdd4     	<unknown>
13aa1374: 1e04db3b     	<unknown>
13aa1378: 1c282128     	stcne	p1, c2, [r8], #-160
13aa137c: f7fffdce     	<unknown>
13aa1380: 1e04db35     	<unknown>
13aa1384: 21001c28     	<unknown>
13aa1388: f7fffd88     	<unknown>
13aa138c: 4b206819     	blmi	0x142bb3f8 <.text+0x81b3f8> @ imm = #0x81a064
13aa1390: 23009300     	<unknown>
13aa1394: 93019302     	<unknown>
13aa1398: 93031c28     	<unknown>
13aa139c: 22402306     	subhs	r2, r0, #402653184
13aa13a0: f000fb8e     	<unknown>
13aa13a4: 2800db10     	stmdahs	r0, {r4, r8, r9, r11, r12, lr, pc}
13aa13a8: 466e2400     	strbtmi	r2, [lr], -r0, lsl #8
13aa13ac: 3611e006     	ldrlo	lr, [r1], -r6
13aa13b0: 78332201     	ldmdavc	r3!, {r0, r9, sp}
13aa13b4: 4213d120     	andsmi	sp, r3, #32, #2
13aa13b8: 34012c63     	strlo	r2, [r1], #-3171
13aa13bc: dc1d1c28     	<unknown>
13aa13c0: 1c31f7ff     	ldcne	p7, c15, [r1], #-1020
13aa13c4: fcef2800     	stc2l	p8, c2, [pc], #0
13aa13c8: daf21e04     	ble	0x13728be0              @ imm = #-0x3787f0
13aa13cc: db11466e     	blle	0x13ef2d8c <.text+0x452d8c> @ imm = #0x4519b8
13aa13d0: 36122300     	ldrlo	r2, [r2], -r0, lsl #6
13aa13d4: 8033e002     	eorshi	lr, r3, r2
13aa13d8: 2001f001     	andhs	pc, r1, r1
13aa13dc: f80b1c33     	<unknown>
13aa13e0: 1c281c39     	stcne	p12, c1, [r8], #-228
13aa13e4: 2202f7ff     	andhs	pc, r2, #66846720
13aa13e8: fcf78833     	ldc2l	p8, c8, [r7], #204
13aa13ec: 2b3bd1f3     	blhs	0x14995bc0 <.text+0xef5bc0> @ imm = #0xef47cc
13aa13f0: 1c20b005     	stcne	p0, c11, [r0], #-20
13aa13f4: bcf0bc02     	ldcllt	p12, c11, [r0], #8
13aa13f8: 4708439a     	<unknown>
13aa13fc: d1012400     	mrsle	r2, apsr
13aa1400: e7e52015     	<unknown>
13aa1404: 4240e7f4     	submi	lr, r0, #244, #14
13aa1408: 00004e20     	andeq	r4, r0, r0, lsr #28
13aa140c: 0001d4c0     	andeq	sp, r1, r0, asr #9
13aa1410: 13ab0188     	<unknown>
13aa1414: b5f0b081     	ldrblt	r11, [r0, #0x81]!
13aa1418: 0409466c     	streq	r4, [r9], #-1644
13aa141c: 25c43402     	strbhs	r3, [r4, #0x402]
13aa1420: 23001c07     	<unknown>
13aa1424: 0c0e01ad     	<unknown>
13aa1428: 8023e002     	eorhi	lr, r3, r2
13aa142c: 2003f000     	andhs	pc, r3, r0
13aa1430: ffe11c23     	<unknown>
13aa1434: 1c381c31     	ldcne	p12, c1, [r8], #-196
13aa1438: 2200f7ff     	andhs	pc, r0, #66846720
13aa143c: fccd8823     	stc2l	p8, c8, [sp], {35}
13aa1440: 42abd1f3     	adcmi	sp, r11, #-1073741764
13aa1444: 4b0b1c38     	blmi	0x13d6852c <.text+0x2c852c> @ imm = #0x2c70e0
13aa1448: 80231c31     	eorhi	r1, r3, r1, lsr r12
13aa144c: 22041c23     	andhs	r1, r4, #8960
13aa1450: f7fffce4     	<unknown>
13aa1454: 2800db08     	stmdahs	r0, {r3, r8, r9, r11, r12, lr, pc}
13aa1458: 23cc019b     	bichs	r0, r12, #-1073741786
13aa145c: 80231c38     	eorhi	r1, r3, r8, lsr r12
13aa1460: 1c312200     	ldcne	p2, c2, [r1], #-0
13aa1464: 1c23f7ff     	stcne	p7, c15, [r3], #-1020
13aa1468: fcd9b001     	ldc2l	p0, c11, [r9], {1}
13aa146c: bcf0bc02     	ldcllt	p12, c11, [r0], #8
13aa1470: 47080000     	strmi	r0, [r8, -r0]
13aa1474: 000005e1     	andeq	r0, r0, r1, ror #11
13aa1478: b5f04647     	ldrblt	r4, [r0, #0x647]!
13aa147c: b480b085     	strlt	r11, [r0], #133
13aa1480: 4f162213     	svcmi	#0x162213
13aa1484: 4c16446a     	<unknown>
13aa1488: 23016839     	<unknown>
13aa148c: 25009302     	strhs	r9, [r0, #-0x302]
13aa1490: 4690231c     	<unknown>
13aa1494: 22c09403     	sbchs	r9, r0, #50331648
13aa1498: 1c069500     	<unknown>
13aa149c: 9501f000     	strls	pc, [r1, #-0x0]
13aa14a0: fb0f7824     	blx	0x13e7f53a <.text+0x3df53a> @ imm = #0x3de092
13aa14a4: 2800db15     	stmdahs	r0, {r0, r2, r4, r8, r9, r11, r12, lr, pc}
13aa14a8: 23024323     	<unknown>
13aa14ac: 46427013     	<unknown>
13aa14b0: 061b0e1b     	sadd16eq	r0, r11, r11
13aa14b4: 68391c30     	ldmdavs	r9!, {r4, r5, r10, r11, r12}
13aa14b8: 93002240     	<unknown>
13aa14bc: 231d9501     	tsths	sp, #4194304
13aa14c0: 95029503     	strls	r9, [r2, #-0x503]
13aa14c4: f000fafc     	<unknown>
13aa14c8: b005bc08     	andlt	r11, r5, r8, lsl #24
13aa14cc: 4698bcf0     	<unknown>
13aa14d0: bc024708     	<unknown>
13aa14d4: 4643701c     	<unknown>
13aa14d8: e7f60000     	ldrb	r0, [r6, r0]!
13aa14dc: 13ab0188     	<unknown>
13aa14e0: 13aa8120     	<unknown>
13aa14e4: 4b026018     	blmi	0x13b3954c <.text+0x9954c> @ imm = #0x98060
13aa14e8: 4b026019     	blmi	0x13b39554 <.text+0x99554> @ imm = #0x98064
13aa14ec: 47700000     	ldrbmi	r0, [r0, -r0]!
13aa14f0: 13ab0184     	<unknown>
13aa14f4: 13ab0188     	<unknown>
13aa14f8: b5f0465f     	ldrblt	r4, [r0, #0x65f]!
13aa14fc: 4656464d     	ldrbmi	r4, [r6], -sp, asr #12
13aa1500: 4644b4f0     	<unknown>
13aa1504: 1c044abc     	<unknown>
13aa1508: 23ff26ff     	<unknown>
13aa150c: cc80b087     	stcgt	p0, c11, [r0], {135}
13aa1510: 4681468b     	strmi	r4, [r1], r11, lsl #13
13aa1514: 25004692     	strhs	r4, [r0, #-0x692]
13aa1518: 46980236     	<unknown>
13aa151c: e0124652     	ands	r4, r2, r2, asr r6
13aa1520: 88134642     	ldmdahi	r3, {r1, r6, r9, r10, lr}
13aa1524: 401a4033     	andsmi	r4, r10, r3, lsr r0
13aa1528: 121b0212     	andsne	r0, r11, #536870913
13aa152c: 431a4643     	tstmi	r10, #70254592
13aa1530: 40134032     	andsmi	r4, r3, r2, lsr r0
13aa1534: 021b1212     	andseq	r1, r11, #536870913
13aa1538: 43133501     	tstmi	r3, #4194304
13aa153c: 80233402     	eorhi	r3, r3, r2, lsl #8
13aa1540: 2d15d81a     	ldchs	p8, c13, [r5, #-104]
13aa1544: 4aad042b     	bmi	0x125e25f8              @ imm = #-0x14bef54
13aa1548: 0c1b6811     	<unknown>
13aa154c: 93002300     	<unknown>
13aa1550: 46529301     	ldrbmi	r9, [r2], -r1, lsl #6
13aa1554: 23029302     	<unknown>
13aa1558: 92031c38     	andls	r1, r3, #56, #24
13aa155c: 22c0230b     	sbchs	r2, r0, #738197504
13aa1560: f000faae     	<unknown>
13aa1564: 2800dada     	stmdahs	r0, {r1, r3, r4, r6, r7, r9, r11, r12, lr, pc}
13aa1568: b007bc78     	andlt	r11, r7, r8, ror r12
13aa156c: 469846a1     	ldrmi	r4, [r8], r1, lsr #13
13aa1570: 46aa46b3     	<unknown>
13aa1574: bcf0bc02     	ldcllt	p12, c11, [r0], #8
13aa1578: 4708464b     	strmi	r4, [r8, -r11, asr #12]
13aa157c: 4e9f6818     	mrcmi	p8, #0x4, r6, c15, c8, #0x0
13aa1580: 4c9d2302     	ldcmi	p3, c2, [sp], {2}
13aa1584: 68312500     	ldmdavs	r1!, {r8, r10, sp}
13aa1588: 930222c0     	<unknown>
13aa158c: 23199500     	tsths	r9, #0, #10
13aa1590: 95019403     	strls	r9, [r1, #-0x403]
13aa1594: f000fa94     	<unknown>
13aa1598: 88224b99     	stmdahi	r2!, {r0, r3, r4, r7, r8, r9, r11, lr}
13aa159c: 466f371a     	uqadd16mi	r3, pc, r10
13aa15a0: 4013803b     	andsmi	r8, r3, r11, lsr r0
13aa15a4: 2800dbdf     	stmdahs	r0, {r0, r1, r2, r3, r4, r6, r7, r8, r9, r11, r12, lr, pc}
13aa15a8: 464a6810     	<unknown>
13aa15ac: 68312401     	ldmdavs	r1!, {r0, r10, sp}
13aa15b0: 22402322     	subhs	r2, r0, #-2013265920
13aa15b4: 94009501     	strls	r9, [r0], #-1281
13aa15b8: 95029503     	strls	r9, [r2, #-0x503]
13aa15bc: f000fa80     	<unknown>
13aa15c0: 2800dbd1     	stmdahs	r0, {r0, r4, r6, r7, r8, r9, r11, r12, lr, pc}
13aa15c4: 464b6818     	<unknown>
13aa15c8: 8839f7ff     	ldmdahi	r9!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa15cc: feb32800     	cdp2	p8, #0xb, c2, c3, c0, #0x0
13aa15d0: dbca464a     	blle	0x12d32f00              @ imm = #-0xd6e6d8
13aa15d4: 68108839     	ldmdavs	r0, {r0, r3, r4, r5, r11, pc}
13aa15d8: f7ffff1c     	<unknown>
13aa15dc: 2800dbc3     	stmdahs	r0, {r0, r1, r6, r7, r8, r9, r11, r12, lr, pc}
13aa15e0: 464b6818     	<unknown>
13aa15e4: f7ffff48     	<unknown>
13aa15e8: 464a6810     	<unknown>
13aa15ec: 4985f7ff     	stmibmi	r5, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa15f0: fc7f2800     	ldc2l	p8, c2, [pc], #-0
13aa15f4: dbb8464b     	blle	0x128b2f28              @ imm = #-0x11ee6d4
13aa15f8: 68184b83     	ldmdavs	r8, {r0, r1, r7, r8, r9, r11, lr}
13aa15fc: 68319300     	ldmdavs	r1!, {r8, r9, r12, pc}
13aa1600: 230e9301     	<unknown>
13aa1604: 22402312     	subhs	r2, r0, #1207959552
13aa1608: 95029503     	strls	r9, [r2, #-0x503]
13aa160c: f000fa58     	<unknown>
13aa1610: 46494648     	strbmi	r4, [r9], -r8, asr #12
13aa1614: 310cf7ff     	<unknown>
13aa1618: fd092800     	stc2	p8, c2, [r9, #-0]
13aa161c: dba4464a     	blle	0x123b2f4c              @ imm = #-0x16ee6d8
13aa1620: 6815883e     	ldmdavs	r5, {r1, r2, r3, r4, r5, r11, pc}
13aa1624: ab062200     	blge	0x13c29e2c <.text+0x189e2c> @ imm = #0x188800
13aa1628: 1c281c31     	stcne	p12, c1, [r8], #-196
13aa162c: 4698f7ff     	<unknown>
13aa1630: fbd31e02     	blx	0x12f68e42              @ imm = #-0xb387f6
13aa1634: da00e0c4     	ble	0x13ad994c <.text+0x3994c> @ imm = #0x38310
13aa1638: 46428813     	<unknown>
13aa163c: 0b5b4223     	bleq	0x15171ed0 <.text+0x16d1ed0> @ imm = #0x16d088c
13aa1640: d000e0a2     	andle	lr, r0, r2, lsr #1
13aa1644: 230a465a     	<unknown>
13aa1648: 81134642     	tsthi	r3, r2, asr #12
13aa164c: 88132201     	ldmdahi	r3, {r0, r9, sp}
13aa1650: 0b1b4013     	bleq	0x141716a4 <.text+0x6d16a4> @ imm = #0x6d004c
13aa1654: d100e0a2     	smlatble	r0, r2, r0, lr
13aa1658: 465b72da     	<unknown>
13aa165c: 46428813     	<unknown>
13aa1660: 22010a1b     	andhs	r0, r1, #110592
13aa1664: 4013d100     	andsmi	sp, r3, r0, lsl #2
13aa1668: e0a2465b     	adc	r4, r2, r11, asr r6
13aa166c: 729a466c     	addsvc	r4, r10, #108, #12
13aa1670: 34162201     	ldrlo	r2, [r6], #-513
13aa1674: 1c281c31     	stcne	p12, c1, [r8], #-196
13aa1678: 1c23f7ff     	stcne	p7, c15, [r3], #-1020
13aa167c: fbad1e02     	blx	0x125e8e8e              @ imm = #-0x14b87f6
13aa1680: da00e09e     	ble	0x13ad9900 <.text+0x39900> @ imm = #0x38278
13aa1684: 8823041a     	stmdahi	r3!, {r1, r3, r4, r10}
13aa1688: 20002100     	andhs	r2, r0, r0, lsl #2
13aa168c: 24010313     	strhs	r0, [r1], #-787
13aa1690: d5012040     	strle	r2, [r1, #-0x40]
13aa1694: 21400f93     	swpbhs	r0, r3, [r0]
13aa1698: 4223d002     	eormi	sp, r3, #2
13aa169c: 21084301     	<unknown>
13aa16a0: 1c080f53     	<unknown>
13aa16a4: 4223d002     	eormi	sp, r3, #2
13aa16a8: 21044301     	<unknown>
13aa16ac: 1c080f13     	<unknown>
13aa16b0: 4223d002     	eormi	sp, r3, #2
13aa16b4: 21024301     	<unknown>
13aa16b8: 1c080ed3     	<unknown>
13aa16bc: 4223d07a     	eormi	sp, r3, #122
13aa16c0: 4320465a     	<unknown>
13aa16c4: 6010af05     	andsvs	r10, r0, r5, lsl #30
13aa16c8: 22041c28     	andhs	r1, r4, #40, #24
13aa16cc: 1c311c3b     	ldcne	p12, c1, [r1], #-236
13aa16d0: f7fffb82     	<unknown>
13aa16d4: 1e02db74     	<unknown>
13aa16d8: 46428813     	<unknown>
13aa16dc: 0b1b2000     	bleq	0x141696e4 <.text+0x6c96e4> @ imm = #0x6c8000
13aa16e0: 21004223     	<unknown>
13aa16e4: d0012040     	andle	r2, r1, r0, asr #32
13aa16e8: 2140883b     	<unknown>
13aa16ec: 041a0e13     	ldreq	r0, [r10], #-3603
13aa16f0: 4223d002     	eormi	sp, r3, #2
13aa16f4: 21084301     	<unknown>
13aa16f8: 1c080dd3     	<unknown>
13aa16fc: 4223d002     	eormi	sp, r3, #2
13aa1700: 21044301     	<unknown>
13aa1704: 1c080d93     	<unknown>
13aa1708: 4223d002     	eormi	sp, r3, #2
13aa170c: 21024301     	<unknown>
13aa1710: 1c080d53     	<unknown>
13aa1714: 4223d051     	eormi	sp, r3, #81
13aa1718: 4320465b     	<unknown>
13aa171c: 60582200     	subsvs	r2, r8, r0, lsl #4
13aa1720: 464b681e     	<unknown>
13aa1724: 4b351c30     	blmi	0x147e87ec <.text+0xd487ec> @ imm = #0xd470c0
13aa1728: 68199200     	ldmdavs	r9, {r9, r12, pc}
13aa172c: 92019202     	andls	r9, r1, #536870912
13aa1730: 9203230a     	andls	r2, r3, #671088640
13aa1734: 2240f000     	subhs	pc, r0, #0
13aa1738: f9c32800     	<unknown>
13aa173c: db0f466d     	blle	0x13e730f8 <.text+0x3d30f8> @ imm = #0x3d19b4
13aa1740: 24003513     	strhs	r3, [r0], #-1299
13aa1744: e005782b     	and	r7, r5, r11, lsr #16
13aa1748: 07dad508     	ldrbeq	sp, [r10, r8, lsl #10]
13aa174c: 34012c63     	strlo	r2, [r1], #-3171
13aa1750: dc051c30     	<unknown>
13aa1754: 1c29f7ff     	stcne	p7, c15, [r9], #-1020
13aa1758: fb252800     	blx	0x143eb762 <.text+0x94b762> @ imm = #0x94a002
13aa175c: daf34b2b     	ble	0x13774410              @ imm = #-0x32d354
13aa1760: 2080681a     	addhs	r6, r0, r10, lsl r8
13aa1764: 01c02118     	biceq	r2, r0, r8, lsl r1
13aa1768: 4282d901     	addmi	sp, r2, #16384
13aa176c: 60181c02     	andsvs	r1, r8, r2, lsl #24
13aa1770: 2380015b     	orrhs	r0, r0, #-1073741802
13aa1774: 429ad038     	addsmi	sp, r10, #56
13aa1778: 429ad825     	addsmi	sp, r10, #2424832
13aa177c: 2380011b     	orrhs	r0, r0, #-1073741818
13aa1780: 429ad029     	addsmi	sp, r10, #41
13aa1784: 200f4240     	andhs	r4, pc, r0, asr #4
13aa1788: e6ee2364     	strbt	r2, [lr], r4, ror #6
13aa178c: 465a8113     	uadd16mi	r8, r10, r3
13aa1790: 46428813     	<unknown>
13aa1794: 22010b1b     	andhs	r0, r1, #27648
13aa1798: 4013d000     	andsmi	sp, r3, r0
13aa179c: e75c465a     	<unknown>
13aa17a0: 72d34642     	sbcsvc	r4, r3, #69206016
13aa17a4: 88132201     	ldmdahi	r3, {r0, r9, sp}
13aa17a8: 0a1b4013     	beq	0x141717fc <.text+0x6d17fc> @ imm = #0x6d004c
13aa17ac: d000e75c     	andle	lr, r0, r12, asr r7
13aa17b0: 465a7293     	uadd8mi	r7, r10, r3
13aa17b4: e75b465b     	<unknown>
13aa17b8: 6019e784     	andsvs	lr, r9, r4, lsl #15
13aa17bc: 465a6051     	usaxmi	r6, r10, r1
13aa17c0: e7ad1e10     	<unknown>
13aa17c4: d0ace6cf     	adcle	lr, r12, pc, asr #13
13aa17c8: 2380019b     	orrhs	r0, r0, #-1073741786
13aa17cc: 429ad00f     	addsmi	sp, r10, #15
13aa17d0: 4282d1d7     	addmi	sp, r2, #-1073741771
13aa17d4: 21c60089     	bichs	r0, r6, r9, lsl #1
13aa17d8: 464b6818     	<unknown>
13aa17dc: 23804319     	orrhs	r4, r0, #1677721600
13aa17e0: 04090c09     	streq	r0, [r9], #-3081
13aa17e4: f7fffb5a     	<unknown>
13aa17e8: e6be218c     	ldrt	r2, [lr], r12, lsl #3
13aa17ec: 0049e7f3     	strdeq	lr, pc, [r9], #-115
13aa17f0: 21860089     	orrhs	r0, r6, r9, lsl #1
13aa17f4: e7f00000     	ldrb	r0, [r0, r0]!
13aa17f8: 13aa8120     	<unknown>
13aa17fc: 13ab0188     	<unknown>
13aa1800: 00001f1f     	andeq	r1, r0, pc, lsl pc
13aa1804: 00000336     	andeq	r0, r0, r6, lsr r3
13aa1808: 00000c15     	andeq	r0, r0, r5, lsl r12
13aa180c: 13ab0140     	<unknown>
13aa1810: b5302301     	ldrlt	r2, [r0, #-0x301]!
13aa1814: 425b1c04     	subsmi	r1, r11, #4, #24
13aa1818: 222cc008     	eorhs	r12, r12, #8
13aa181c: 2100f000     	<unknown>
13aa1820: fd4f2300     	stc2l	p3, c2, [pc, #-0]       @ 0x13aa1828 <.text+0x1828>
13aa1824: 63236363     	<unknown>
13aa1828: 63a363e3     	<unknown>
13aa182c: 4b0f681b     	blmi	0x13e7b8a0 <.text+0x3db8a0> @ imm = #0x3da06c
13aa1830: 4a0f6023     	bmi	0x13e798c4 <.text+0x3d98c4> @ imm = #0x3d808c
13aa1834: 68132b00     	ldmdavs	r3, {r8, r9, r11, sp}
13aa1838: d1084b0e     	<unknown>
13aa183c: 63632301     	<unknown>
13aa1840: 60132500     	andsvs	r2, r3, r0, lsl #10
13aa1844: 1c28bc30     	stcne	p12, c11, [r8], #-192
13aa1848: bc024708     	<unknown>
13aa184c: 6b232516     	blvs	0x1436acac <.text+0x8cacac> @ imm = #0x8c9458
13aa1850: 426d2b00     	rsbmi	r2, sp, #0, #22
13aa1854: d1066823     	<unknown>
13aa1858: 2b00dbf3     	blhs	0x13ad882c <.text+0x3882c> @ imm = #0x36fcc
13aa185c: 6820f001     	stmdavs	r0!, {r0, r12, sp, lr, pc}
13aa1860: f8ffe7ef     	<unknown>
13aa1864: 6b20f001     	blvs	0x142dd870 <.text+0x83d870> @ imm = #0x83c004
13aa1868: f8c7e7f4     	<unknown>
13aa186c: 13ab0184     	<unknown>
13aa1870: 13aa4100     	<unknown>
13aa1874: 13aa4120     	<unknown>
13aa1878: b510213c     	ldrlt	r2, [r0, #-0x13c]
13aa187c: 6800f7ff     	stmdavs	r0, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, sp, lr, pc}
13aa1880: fb4d1c04     	blx	0x14de889a <.text+0x134889a> @ imm = #0x1347012
13aa1884: 4803f000     	stmdami	r3, {r12, sp, lr, pc}
13aa1888: fdb51c20     	ldc2	p12, c1, [r5, #128]!
13aa188c: bc10bc02     	<unknown>
13aa1890: 47080000     	strmi	r0, [r8, -r0]
13aa1894: 0001d4c0     	andeq	sp, r1, r0, asr #9
13aa1898: b5304d0a     	ldrlt	r4, [r0, #-0xd0a]!
13aa189c: 4c0a6829     	<unknown>
13aa18a0: 68202282     	stmdavs	r0!, {r1, r7, r9, sp}
13aa18a4: f000f9a8     	<unknown>
13aa18a8: 68296820     	stmdavs	r9!, {r5, r11, sp, lr}
13aa18ac: 2203f000     	andhs	pc, r3, #0
13aa18b0: f9a36829     	<unknown>
13aa18b4: 68202281     	stmdavs	r0!, {r0, r7, r9, sp}
13aa18b8: f000f99e     	<unknown>
13aa18bc: bc30bc01     	ldclt	p12, c11, [r0], #-4
13aa18c0: 47000000     	strmi	r0, [r0, -r0]
13aa18c4: 13ab0188     	<unknown>
13aa18c8: 13ab0184     	<unknown>
13aa18cc: b5704b21     	ldrblt	r4, [r0, #-0xb21]!
13aa18d0: b0856819     	addlt	r6, r5, r9, lsl r8
13aa18d4: 4c202200     	stcmi	p2, c2, [r0], #-0
13aa18d8: 23021c05     	<unknown>
13aa18dc: 68009200     	stmdavs	r0, {r9, r12, pc}
13aa18e0: 92019302     	andls	r9, r1, #134217728
13aa18e4: 22c0231a     	sbchs	r2, r0, #1744830464
13aa18e8: 9403f000     	strls	pc, [r3], #-0
13aa18ec: f8e98823     	<unknown>
13aa18f0: 7862466e     	stmdavc	r2!, {r1, r2, r3, r5, r6, r9, r10, lr} ^
13aa18f4: 02120a1b     	andseq	r0, r2, #110592
13aa18f8: 3612431a     	sadd16lo	r4, r2, r10
13aa18fc: 2800db25     	stmdahs	r0, {r0, r2, r5, r8, r9, r11, r12, lr, pc}
13aa1900: 49166828     	ldmdbmi	r6, {r3, r5, r11, sp, lr}
13aa1904: 40118031     	andsmi	r8, r1, r1, lsr r0
13aa1908: f7fffaf2     	<unknown>
13aa190c: 2800db1e     	stmdahs	r0, {r1, r2, r3, r4, r8, r9, r11, r12, lr, pc}
13aa1910: ac046828     	<unknown>
13aa1914: 1c21f7ff     	stcne	p7, c15, [r1], #-1020
13aa1918: faa32800     	blx	0x1236b920              @ imm = #-0x1736000
13aa191c: db178821     	blle	0x140839a8 <.text+0x5e39a8> @ imm = #0x5e2084
13aa1920: 23804399     	orrhs	r4, r0, #1677721602
13aa1924: 80210409     	eorhi	r0, r1, r9, lsl #8
13aa1928: 68280c09     	stmdavs	r8!, {r0, r3, r10, r11}
13aa192c: f7fffab6     	<unknown>
13aa1930: 2800db0c     	stmdahs	r0, {r2, r3, r8, r9, r11, r12, lr, pc}
13aa1934: 6828214c     	stmdavs	r8!, {r2, r3, r6, r8, sp}
13aa1938: f7fffaf0     	<unknown>
13aa193c: 2800db06     	stmdahs	r0, {r1, r2, r8, r9, r11, r12, lr, pc}
13aa1940: 22001c10     	andhs	r1, r0, #16, #24
13aa1944: b005bc70     	andlt	r11, r5, r0, ror r12
13aa1948: bc024708     	<unknown>
13aa194c: 80322215     	eorshi	r2, r2, r5, lsl r2
13aa1950: 4252e7f6     	subsmi	lr, r2, #64487424
13aa1954: 13ab0188     	<unknown>
13aa1958: 13aa8120     	<unknown>
13aa195c: fffffeff     	<unknown>
13aa1960: b5306803     	ldrlt	r6, [r0, #-0x803]!
13aa1964: 1c042500     	<unknown>
13aa1968: 2b00db01     	blhs	0x13ad8574 <.text+0x38574> @ imm = #0x36c04
13aa196c: f7ffff94     	<unknown>
13aa1970: 4b032000     	blmi	0x13b69978 <.text+0xc9978> @ imm = #0xc8000
13aa1974: 6365601d     	<unknown>
13aa1978: 6325bc30     	<unknown>
13aa197c: bc024708     	<unknown>
13aa1980: 13aa4100     	<unknown>
13aa1984: b5004b08     	strlt	r4, [r0, #-0xb08]
13aa1988: b0849300     	addlt	r9, r4, r0, lsl #6
13aa198c: 23c0005b     	bichs	r0, r0, #91
13aa1990: 93014b06     	<unknown>
13aa1994: 91029303     	<unknown>
13aa1998: 21012200     	<unknown>
13aa199c: 2300f001     	<unknown>
13aa19a0: f86bb004     	<unknown>
13aa19a4: bc024708     	<unknown>
13aa19a8: 13ab0440     	<unknown>
13aa19ac: 13ab03a0     	<unknown>
13aa19b0: b5f04657     	ldrblt	r4, [r0, #0x657]!
13aa19b4: 4646b4c0     	strbmi	r11, [r6], -r0, asr #9
13aa19b8: 1c06483b     	<unknown>
13aa19bc: b0821c14     	addlt	r1, r2, r4, lsl r12
13aa19c0: 27004281     	strhs	r4, [r0, -r1, lsl #5]
13aa19c4: d0102704     	andsle	r2, r0, r4, lsl #14
13aa19c8: 23001c30     	<unknown>
13aa19cc: 21062200     	<unknown>
13aa19d0: 93009301     	<unknown>
13aa19d4: f001f854     	<unknown>
13aa19d8: 1c38b002     	ldcne	p0, c11, [r8], #-8
13aa19dc: bc184698     	<unknown>
13aa19e0: 46a2bcf0     	<unknown>
13aa19e4: bc024708     	<unknown>
13aa19e8: 7853061b     	ldmdavc	r3, {r0, r1, r3, r4, r9, r10} ^
13aa19ec: 2b00d145     	blhs	0x13ad5f08 <.text+0x35f08> @ imm = #0x34514
13aa19f0: 68433b01     	stmdavs	r3, {r0, r8, r9, r11, r12, sp} ^
13aa19f4: 492d6043     	pushmi	{r0, r1, r6, sp, lr}
13aa19f8: 3301d0e5     	<unknown>
13aa19fc: 4a2c4b2d     	bmi	0x145b46b8 <.text+0xb146b8> @ imm = #0xb12cb4
13aa1a00: 25004690     	strhs	r4, [r0, #-0x690]
13aa1a04: 469ae005     	ldrmi	lr, [r10], r5
13aa1a08: 68433b01     	stmdavs	r3, {r0, r8, r9, r11, r12, sp} ^
13aa1a0c: 310c6043     	<unknown>
13aa1a10: 3301d0d9     	<unknown>
13aa1a14: 684a4b28     	stmdavs	r10, {r3, r5, r8, r9, r11, lr} ^
13aa1a18: 429ad1f5     	addsmi	sp, r10, #1073741885
13aa1a1c: 60a64a27     	adcvs	r4, r6, r7, lsr #20
13aa1a20: 680b4013     	stmdavs	r11, {r0, r1, r4, lr}
13aa1a24: 60e368e3     	rscvs	r6, r3, r3, ror #17
13aa1a28: 46426013     	<unknown>
13aa1a2c: 1c302104     	ldcne	p1, c2, [r0], #-16
13aa1a30: 23209500     	<unknown>
13aa1a34: 9501f001     	strls	pc, [r1, #-0x1]
13aa1a38: f8231e05     	<unknown>
13aa1a3c: d1c468e3     	bicle	r6, r4, r3, ror #17
13aa1a40: 46426013     	<unknown>
13aa1a44: 23016093     	<unknown>
13aa1a48: 21102320     	tsths	r0, r0, lsr #6
13aa1a4c: 1c309500     	ldcne	p5, c9, [r0], #-0
13aa1a50: 9501f001     	strls	pc, [r1, #-0x1]
13aa1a54: f81568e3     	<unknown>
13aa1a58: 46426013     	<unknown>
13aa1a5c: 46537215     	uadd16mi	r7, r3, r5
13aa1a60: 930023c0     	<unknown>
13aa1a64: 93011c30     	<unknown>
13aa1a68: 23202103     	<unknown>
13aa1a6c: f001f808     	<unknown>
13aa1a70: 46526853     	usaxmi	r6, r2, r3
13aa1a74: 2b00d115     	blhs	0x13ad5ed0 <.text+0x35ed0> @ imm = #0x34454
13aa1a78: 2701e7a5     	strhs	lr, [r1, -r5, lsr #15]
13aa1a7c: 68433b01     	stmdavs	r3, {r0, r8, r9, r11, r12, sp} ^
13aa1a80: 490a6043     	stmdbmi	r10, {r0, r1, r6, sp, lr}
13aa1a84: 3301d00b     	<unknown>
13aa1a88: 4d0c680b     	stcmi	p8, c6, [r12, #-44]
13aa1a8c: 68e2402b     	stmvs	r2!, {r0, r1, r3, r5, lr} ^
13aa1a90: 4293d099     	addsmi	sp, r3, #153
13aa1a94: 68433b01     	stmdavs	r3, {r0, r8, r9, r11, r12, sp} ^
13aa1a98: 310c6043     	<unknown>
13aa1a9c: 3301d1f4     	<unknown>
13aa1aa0: 2703e791     	<unknown>
13aa1aa4: 2702e78f     	strhs	lr, [r2, -pc, lsl #15]
13aa1aa8: 13ab03a0     	<unknown>
13aa1aac: 13ab0440     	<unknown>
13aa1ab0: 13ab0220     	<unknown>
13aa1ab4: 13ab0240     	<unknown>
13aa1ab8: 0b957720     	bleq	0x11fff740              @ imm = #-0x1aa2380
13aa1abc: 00ffffff     	ldrshteq	pc, [pc], #255
13aa1ac0: b5704d17     	ldrblt	r4, [r0, #-0xd17]!
13aa1ac4: 0612b081     	ldreq	r11, [r2], -r1, lsl #1
13aa1ac8: 0e129c08     	cdpeq	p12, #0x1, c9, c2, c8, #0x0
13aa1acc: 1c069807     	<unknown>
13aa1ad0: 722a726b     	eorvc	r7, r10, #-1342177274
13aa1ad4: 9b05816b     	blls	0x13c02088 <.text+0x162088> @ imm = #0x1605ac
13aa1ad8: 9b060400     	blls	0x13c22ae0 <.text+0x182ae0> @ imm = #0x181000
13aa1adc: 0c0081ab     	<unknown>
13aa1ae0: 06122340     	ldreq	r2, [r2], -r0, asr #6
13aa1ae4: 602981e8     	eorvs	r8, r9, r8, ror #3
13aa1ae8: 612c622d     	<unknown>
13aa1aec: 626b62ac     	rsbvs	r6, r11, #172, #4
13aa1af0: 62e82a00     	rscvs	r2, r8, #0, #20
13aa1af4: db0c1c2b     	blle	0x13da8ba8 <.text+0x308ba8> @ imm = #0x3070ac
13aa1af8: 33209300     	<unknown>
13aa1afc: 1c302112     	ldcne	p1, c2, [r0], #-72
13aa1b00: 22022300     	andhs	r2, r2, #0, #6
13aa1b04: f000ff74     	<unknown>
13aa1b08: b001bc70     	andlt	r11, r1, r0, ror r12
13aa1b0c: bc024708     	<unknown>
13aa1b10: 1c2b3320     	stcne	p3, c3, [r11], #-128
13aa1b14: 93001c30     	<unknown>
13aa1b18: 21122201     	tsths	r2, r1, lsl #4
13aa1b1c: 2301e7f1     	<unknown>
13aa1b20: 13ab01e0     	<unknown>
13aa1b24: b530b081     	ldrlt	r11, [r0, #-0x81]!
13aa1b28: 1c059804     	<unknown>
13aa1b2c: 4c120600     	<unknown>
13aa1b30: 0e00041b     	mcreq	p4, #0x0, r0, c0, c11, #0x0
13aa1b34: 0c1b6021     	<unknown>
13aa1b38: 73a02140     	movvc	r2, #64, #2
13aa1b3c: 060060a2     	streq	r6, [r0], -r2, lsr #1
13aa1b40: 81a36224     	<unknown>
13aa1b44: 626162a2     	rsbvs	r6, r1, #536870922
13aa1b48: 62e32800     	rscvs	r2, r3, #0, #16
13aa1b4c: db0c1c23     	blle	0x13da8be0 <.text+0x308be0> @ imm = #0x30708c
13aa1b50: 33209300     	<unknown>
13aa1b54: 1c282113     	stcne	p1, c2, [r8], #-76
13aa1b58: 22022300     	andhs	r2, r2, #0, #6
13aa1b5c: f000ff48     	<unknown>
13aa1b60: b001bc30     	andlt	r11, r1, r0, lsr r12
13aa1b64: bc024708     	<unknown>
13aa1b68: 1c233320     	stcne	p3, c3, [r3], #-128
13aa1b6c: 93001c28     	<unknown>
13aa1b70: 21132201     	tsths	r3, r1, lsl #4
13aa1b74: 2301e7f1     	<unknown>
13aa1b78: 13ab0400     	<unknown>
13aa1b7c: b570b081     	ldrblt	r11, [r0, #-0x81]!
13aa1b80: 1c1d9b05     	<unknown>
13aa1b84: 061b0e1b     	sadd16eq	r0, r11, r11
13aa1b88: 1c061c08     	<unknown>
13aa1b8c: 06191c14     	sadd16eq	r1, r9, r4
13aa1b90: 2900db18     	stmdbhs	r0, {r3, r4, r8, r9, r11, r12, lr, pc}
13aa1b94: 4a167493     	bmi	0x1403ede8 <.text+0x59ede8> @ imm = #0x59d24c
13aa1b98: 23406010     	<unknown>
13aa1b9c: 609460d5     	ldrsbvs	r6, [r4], r5
13aa1ba0: 62126253     	andsvs	r6, r2, #805306373
13aa1ba4: 629462d5     	addsvs	r6, r4, #1342177293
13aa1ba8: 2900db18     	stmdbhs	r0, {r3, r4, r8, r9, r11, r12, lr, pc}
13aa1bac: 1c133320     	<unknown>
13aa1bb0: 93001c30     	<unknown>
13aa1bb4: 21152202     	tsths	r5, r2, lsl #4
13aa1bb8: 2300f000     	<unknown>
13aa1bbc: ff19b001     	<unknown>
13aa1bc0: bc70bc02     	ldcllt	p12, c11, [r0], #-8
13aa1bc4: 47084a0b     	strmi	r4, [r8, -r11, lsl #20]
13aa1bc8: 74932340     	ldrvc	r2, [r3], #832
13aa1bcc: 60106094     	<unknown>
13aa1bd0: 60d56212     	sbcsvs	r6, r5, r2, lsl r2
13aa1bd4: 62536294     	subsvs	r6, r3, #148, #4
13aa1bd8: 62d52900     	sbcsvs	r2, r5, #0, #18
13aa1bdc: dae61c13     	ble	0x13428c30              @ imm = #-0x678fb4
13aa1be0: 33209300     	<unknown>
13aa1be4: 1c302115     	ldcne	p1, c2, [r0], #-84
13aa1be8: 22012301     	andhs	r2, r1, #67108864
13aa1bec: e7e50000     	strb	r0, [r5, r0]!
13aa1bf0: 13ab0360     	<unknown>
13aa1bf4: 13ab01a0     	<unknown>
13aa1bf8: b5104c08     	ldrlt	r4, [r0, #-0xc08]
13aa1bfc: b0822300     	addlt	r2, r2, r0, lsl #6
13aa1c00: 60217222     	eorvs	r7, r1, r2, lsr #4
13aa1c04: 21119300     	tsths	r1, r0, lsl #6
13aa1c08: 93011c22     	<unknown>
13aa1c0c: 2320f000     	<unknown>
13aa1c10: ff37b002     	<unknown>
13aa1c14: bc10bc02     	<unknown>
13aa1c18: 47080000     	strmi	r0, [r8, -r0]
13aa1c1c: 13ab0300     	<unknown>
13aa1c20: e3520000     	cmp	r2, #0
13aa1c24: 012fff1e     	bxeq	lr
13aa1c28: e92d0070     	push	{r4, r5, r6}
13aa1c2c: e1803001     	orr	r3, r0, r1
13aa1c30: e3130003     	tst	r3, #3
13aa1c34: 1a000017     	bne	0x13aa1c98 <.text+0x1c98> @ imm = #0x5c
13aa1c38: e352000f     	cmp	r2, #15
13aa1c3c: 9a00000f     	bls	0x13aa1c80 <.text+0x1c80> @ imm = #0x3c
13aa1c40: e352001f     	cmp	r2, #31
13aa1c44: 9a000007     	bls	0x13aa1c68 <.text+0x1c68> @ imm = #0x1c
13aa1c48: e92d0380     	push	{r7, r8, r9}
13aa1c4c: e8b113f8     	ldm	r1!, {r3, r4, r5, r6, r7, r8, r9, r12}
13aa1c50: e8a013f8     	stm	r0!, {r3, r4, r5, r6, r7, r8, r9, r12}
13aa1c54: e2422020     	sub	r2, r2, #32
13aa1c58: e352001f     	cmp	r2, #31
13aa1c5c: 9a000000     	bls	0x13aa1c64 <.text+0x1c64> @ imm = #0x0
13aa1c60: eafffff9     	b	0x13aa1c4c <.text+0x1c4c> @ imm = #-0x1c
13aa1c64: e8bd0380     	pop	{r7, r8, r9}
13aa1c68: e352000f     	cmp	r2, #15
13aa1c6c: 9a000003     	bls	0x13aa1c80 <.text+0x1c80> @ imm = #0xc
13aa1c70: e8b10078     	ldm	r1!, {r3, r4, r5, r6}
13aa1c74: e8a00078     	stm	r0!, {r3, r4, r5, r6}
13aa1c78: e2422010     	sub	r2, r2, #16
13aa1c7c: eafffff9     	b	0x13aa1c68 <.text+0x1c68> @ imm = #-0x1c
13aa1c80: e3520003     	cmp	r2, #3
13aa1c84: 9a000003     	bls	0x13aa1c98 <.text+0x1c98> @ imm = #0xc
13aa1c88: e4913004     	ldr	r3, [r1], #4
13aa1c8c: e4803004     	str	r3, [r0], #4
13aa1c90: e2422004     	sub	r2, r2, #4
13aa1c94: eafffff9     	b	0x13aa1c80 <.text+0x1c80> @ imm = #-0x1c
13aa1c98: e3500506     	cmp	r0, #25165824
13aa1c9c: 2a00000e     	bhs	0x13aa1cdc <.text+0x1cdc> @ imm = #0x38
13aa1ca0: e3a0c0ff     	mov	r12, #255
13aa1ca4: e3520000     	cmp	r2, #0
13aa1ca8: 0a000011     	beq	0x13aa1cf4 <.text+0x1cf4> @ imm = #0x44
13aa1cac: e1a06000     	mov	r6, r0
13aa1cb0: e2063003     	and	r3, r6, #3
13aa1cb4: e7364003     	ldr	r4, [r6, -r3]!
13aa1cb8: e1a03183     	lsl	r3, r3, #3
13aa1cbc: e2633018     	rsb	r3, r3, #24
13aa1cc0: e1c4531c     	bic	r5, r4, r12, lsl r3
13aa1cc4: e4d14001     	ldrb	r4, [r1], #1
13aa1cc8: e1854314     	orr	r4, r5, r4, lsl r3
13aa1ccc: e5864000     	str	r4, [r6]
13aa1cd0: e2800001     	add	r0, r0, #1
13aa1cd4: e2422001     	sub	r2, r2, #1
13aa1cd8: eafffff1     	b	0x13aa1ca4 <.text+0x1ca4> @ imm = #-0x3c
13aa1cdc: e3520000     	cmp	r2, #0
13aa1ce0: 0a000003     	beq	0x13aa1cf4 <.text+0x1cf4> @ imm = #0xc
13aa1ce4: e4d13001     	ldrb	r3, [r1], #1
13aa1ce8: e4c03001     	strb	r3, [r0], #1
13aa1cec: e2422001     	sub	r2, r2, #1
13aa1cf0: eafffff9     	b	0x13aa1cdc <.text+0x1cdc> @ imm = #-0x1c
13aa1cf4: e8bd0070     	pop	{r4, r5, r6}
13aa1cf8: e12fff1e     	bx	lr
13aa1cfc: b5006983     	strlt	r6, [r0, #-0x983]
13aa1d00: 2b00d007     	blhs	0x13ad5d24 <.text+0x35d24> @ imm = #0x3401c
13aa1d04: 181b2200     	ldmdane	r11, {r9, sp}
13aa1d08: 721a2300     	andsvc	r2, r10, #0, #6
13aa1d0c: 61833008     	orrvs	r3, r3, r8
13aa1d10: f000fba7     	<unknown>
13aa1d14: bc014700     	<unknown>
13aa1d18: b5006982     	strlt	r6, [r0, #-0x982]
13aa1d1c: 18137219     	ldmdane	r3, {r0, r3, r4, r9, r12, sp, lr}
13aa1d20: 32016182     	andlo	r6, r1, #-2147483616
13aa1d24: 69c33301     	stmibvs	r3, {r0, r8, r9, r12, sp} ^
13aa1d28: 61c32a0f     	bicvs	r2, r3, pc, lsl #20
13aa1d2c: d1016843     	<unknown>
13aa1d30: 4798bc01     	ldrmi	r11, [r8, r1, lsl #24]
13aa1d34: 47000000     	strmi	r0, [r0, -r0]
13aa1d38: b510b088     	ldrlt	r11, [r0, #-0x88]
13aa1d3c: 1c041c0a     	<unknown>
13aa1d40: 23009307     	<unknown>
13aa1d44: 93064b06     	<unknown>
13aa1d48: 93004b06     	<unknown>
13aa1d4c: 93014668     	<unknown>
13aa1d50: 1c21f000     	stcne	p0, c15, [r1], #-0
13aa1d54: f8559807     	<unknown>
13aa1d58: b008bc10     	andlt	r11, r8, r0, lsl r12
13aa1d5c: bc024708     	<unknown>
13aa1d60: 13aa1d19     	<unknown>
13aa1d64: 13aa1cfd     	<unknown>
13aa1d68: b40fb500     	strlt	r11, [pc], #-1280
13aa1d6c: a901c901     	stmdbge	r1, {r0, r8, r11, lr, pc}
13aa1d70: f7ffffe2     	<unknown>
13aa1d74: bc08b004     	<unknown>
13aa1d78: 471846c0     	ldrmi	r4, [r8, -r0, asr #13]
13aa1d7c: b50068c1     	strlt	r6, [r0, #-0x8c1]
13aa1d80: 69034299     	stmdbvs	r3, {r0, r3, r4, r7, r9, lr}
13aa1d84: d2036882     	andle	r6, r3, #8519680
13aa1d88: 23005453     	<unknown>
13aa1d8c: e0056883     	and	r6, r5, r3, lsl #17
13aa1d90: 6902189b     	stmdbvs	r2, {r0, r1, r3, r4, r7, r11, r12}
13aa1d94: 3b012200     	bllo	0x13aea59c <.text+0x4a59c> @ imm = #0x48800
13aa1d98: 701abc01     	andsvc	r11, r10, r1, lsl #24
13aa1d9c: 47000000     	strmi	r0, [r0, -r0]
13aa1da0: b5000609     	strlt	r0, [r0, #-0x609]
13aa1da4: 0e0968c2     	cdpeq	p8, #0x0, c6, c9, c2, #0x6
13aa1da8: 6903429a     	stmdbvs	r3, {r1, r3, r4, r7, r9, lr}
13aa1dac: d2016883     	andle	r6, r1, #8585216
13aa1db0: 549968c3     	ldrpl	r6, [r9], #2243
13aa1db4: 330160c3     	<unknown>
13aa1db8: bc014700     	<unknown>
13aa1dbc: b5301c05     	ldrlt	r1, [r0, #-0xc05]!
13aa1dc0: 1c0c780b     	<unknown>
13aa1dc4: 2b00d007     	blhs	0x13ad5de8 <.text+0x35de8> @ imm = #0x3401c
13aa1dc8: 682b1c28     	stmdavs	r11!, {r3, r5, r10, r11, r12}
13aa1dcc: 78214798     	stmdavc	r1!, {r3, r4, r7, r8, r9, r10, lr}
13aa1dd0: 34017823     	strlo	r7, [r1], #-2083
13aa1dd4: 2b00d1f7     	blhs	0x13ad65b8 <.text+0x365b8> @ imm = #0x347dc
13aa1dd8: bc30bc01     	ldclt	p12, c11, [r0], #-4
13aa1ddc: 47000000     	strmi	r0, [r0, -r0]
13aa1de0: b5701c05     	ldrblt	r1, [r0, #-0xc05]!
13aa1de4: 06120e16     	sadd16eq	r0, r2, r6
13aa1de8: 1e4cd305     	cdpne	p3, #0x4, c13, c12, c5, #0x0
13aa1dec: 682b1c28     	stmdavs	r11!, {r3, r5, r10, r11, r12}
13aa1df0: 1c314798     	ldcne	p7, c4, [r1], #-608
13aa1df4: 3c01d2f9     	<unknown>
13aa1df8: bc70bc01     	ldcllt	p12, c11, [r0], #-4
13aa1dfc: 47000000     	strmi	r0, [r0, -r0]
13aa1e00: b5f0465f     	ldrblt	r4, [r0, #0x65f]!
13aa1e04: 4656464d     	ldrbmi	r4, [r6], -sp, asr #12
13aa1e08: 4644b4f0     	<unknown>
13aa1e0c: b08a4680     	addlt	r4, r10, r0, lsl #13
13aa1e10: 1c0e4693     	<unknown>
13aa1e14: 21009103     	<unknown>
13aa1e18: 78353601     	ldmdavc	r5!, {r0, r9, r10, r12, sp}
13aa1e1c: 2d00d100     	stchs	p1, c13, [r0, #-0]
13aa1e20: e1d12d25     	bics	r2, r1, r5, lsr #26
13aa1e24: d000e1c4     	andle	lr, r0, r4, asr #3
13aa1e28: 22009202     	andhs	r9, r0, #536870912
13aa1e2c: 46929201     	ldrmi	r9, [r2], r1, lsl #4
13aa1e30: 92002700     	andls	r2, r0, #0, #14
13aa1e34: 78353601     	ldmdavc	r5!, {r0, r9, r10, r12, sp}
13aa1e38: 2d00d01b     	stchs	p0, c13, [r0, #-108]
13aa1e3c: 1c2b3b23     	<unknown>
13aa1e40: 2b0dd817     	blhs	0x13e17ea4 <.text+0x377ea4> @ imm = #0x37605c
13aa1e44: 009b4ac1     	addseq	r4, r11, r1, asr #21
13aa1e48: 589b469f     	ldmpl	r11, {r0, r1, r2, r3, r4, r7, r9, r10, lr}
13aa1e4c: 23019300     	<unknown>
13aa1e50: e00c2101     	and	r2, r12, r1, lsl #2
13aa1e54: 468ae009     	strmi	lr, [r10], r9
13aa1e58: 22019201     	andhs	r9, r1, #268435456
13aa1e5c: e0062301     	and	r2, r6, r1, lsl #6
13aa1e60: 9302e003     	<unknown>
13aa1e64: 465b2104     	ldrbmi	r2, [r11], -r4, lsl #2
13aa1e68: 448b681f     	strmi	r6, [r11], #2079
13aa1e6c: 78353601     	ldmdavc	r5!, {r0, r9, r10, r12, sp}
13aa1e70: 2d00d1e3     	stchs	p1, c13, [r0, #-908]
13aa1e74: 1c2b3b30     	<unknown>
13aa1e78: 061b0e1b     	sadd16eq	r0, r11, r11
13aa1e7c: 2b09d80d     	blhs	0x13d17eb8 <.text+0x277eb8> @ imm = #0x276034
13aa1e80: 220a1c3b     	andhs	r1, r10, #15104
13aa1e84: 4353195b     	cmpmi	r3, #1490944
13aa1e88: 1c1f3f30     	<unknown>
13aa1e8c: 78353601     	ldmdavc	r5!, {r0, r9, r10, r12, sp}
13aa1e90: 1c2b3b30     	<unknown>
13aa1e94: 061b0e1b     	sadd16eq	r0, r11, r11
13aa1e98: 2b09d9f2     	blhs	0x13d18668 <.text+0x278668> @ imm = #0x2767c8
13aa1e9c: 21002d6c     	<unknown>
13aa1ea0: d1043101     	<unknown>
13aa1ea4: 78353601     	ldmdavc	r5!, {r0, r9, r10, r12, sp}
13aa1ea8: 2d6cd0fa     	stclhs	p0, c13, [r12, #-1000]!
13aa1eac: 1c2b3b58     	<unknown>
13aa1eb0: 2b20d900     	blhs	0x142d82b8 <.text+0x8382b8> @ imm = #0x836400
13aa1eb4: e177009b     	<unknown>
13aa1eb8: 4aa5589b     	bmi	0x123f812c              @ imm = #-0x16a9d94
13aa1ebc: 469f465b     	<unknown>
13aa1ec0: 22044493     	andhs	r4, r4, #-1828716544
13aa1ec4: 78dd2f01     	ldmvc	sp, {r0, r8, r9, r10, r11, sp} ^
13aa1ec8: dd079b01     	<unknown>
13aa1ecc: 2b00d104     	blhs	0x13ad62e4 <.text+0x362e4> @ imm = #0x34410
13aa1ed0: 46401e79     	<unknown>
13aa1ed4: 2220f7ff     	eorhs	pc, r0, #66846720
13aa1ed8: ff834641     	<unknown>
13aa1edc: 680b4640     	stmdavs	r11, {r6, r9, r10, lr}
13aa1ee0: 1c294798     	stcne	p7, c4, [r9], #-608
13aa1ee4: 2f01dc00     	svchs	#0x1dc00
13aa1ee8: e1689a01     	<unknown>
13aa1eec: 2a00d100     	bhs	0x13ad62f4 <.text+0x362f4> @ imm = #0x34400
13aa1ef0: e1644640     	<unknown>
13aa1ef4: 1e792220     	cdpne	p2, #0x7, c2, c9, c0, #0x1
13aa1ef8: f7ffff72     	<unknown>
13aa1efc: e15e465b     	cmp	lr, r11, asr r6
13aa1f00: 2104448b     	smlabbhs	r4, r11, r4, r4
13aa1f04: 681d2d00     	ldmdavs	sp, {r8, r10, r11, sp}
13aa1f08: d1004d92     	swple	r4, r2, [r0]
13aa1f0c: 1c282180     	stcne	p1, c2, [r8], #-512
13aa1f10: 00c9f000     	sbceq	pc, r9, r0
13aa1f14: fa5f4682     	blx	0x15273924 <.text+0x17d3924> @ imm = #0x17d1a08
13aa1f18: 4557dd08     	ldrbmi	sp, [r7, #-0xd08]
13aa1f1c: 9a012a00     	bls	0x13aec724 <.text+0x4c724> @ imm = #0x4a800
13aa1f20: d1054640     	<unknown>
13aa1f24: 46531af9     	usub8mi	r1, r3, r9
13aa1f28: 2220f7ff     	eorhs	pc, r0, #66846720
13aa1f2c: ff594640     	<unknown>
13aa1f30: 1c29f7ff     	stcne	p7, c15, [r9], #-1020
13aa1f34: ff434557     	<unknown>
13aa1f38: dc00e13f     	<unknown>
13aa1f3c: 99012900     	stmdbls	r1, {r8, r11, sp}
13aa1f40: d100e13b     	<unknown>
13aa1f44: 46404652     	<unknown>
13aa1f48: 1ab92220     	bne	0x128ea7d0              @ imm = #-0x11b7780
13aa1f4c: f7ffff48     	<unknown>
13aa1f50: e1342902     	teq	r4, r2, lsl #18
13aa1f54: d107465b     	qaddle	r4, r11, r7
13aa1f58: 22084493     	andhs	r4, r8, #-1828716544
13aa1f5c: 685c681b     	ldmdavs	r12, {r0, r1, r3, r4, r11, sp, lr} ^
13aa1f60: 46a19303     	strtmi	r9, [r1], r3, lsl #6
13aa1f64: e004465b     	and	r4, r4, r11, asr r6
13aa1f68: 22044493     	andhs	r4, r4, #-1828716544
13aa1f6c: 681b4699     	ldmdavs	r11, {r0, r3, r4, r7, r9, r10, lr}
13aa1f70: 2d70d108     	ldclhs	p1, c13, [r0, #-32]!
13aa1f74: 464b2b00     	strbmi	r2, [r11], -r0, lsl #22
13aa1f78: d0032578     	andle	r2, r3, r8, ror r5
13aa1f7c: 22019200     	andhs	r9, r1, #0, #4
13aa1f80: e0014d75     	and	r4, r1, r5, ror sp
13aa1f84: e7c22d78     	<unknown>
13aa1f88: d1022357     	qaddle	r2, r7, r2
13aa1f8c: 469ae001     	ldrmi	lr, [r10], r1
13aa1f90: 22374692     	eorshs	r4, r7, #153092096
13aa1f94: ac042001     	<unknown>
13aa1f98: 2902d101     	stmdbhs	r2, {r0, r8, r12, lr, pc}
13aa1f9c: 223ce000     	eorshs	lr, r12, #0
13aa1fa0: 221c2a00     	andshs	r2, r12, #0, #20
13aa1fa4: db1e230f     	blle	0x1422abe8 <.text+0x78abe8> @ imm = #0x788c3c
13aa1fa8: 469c2a1c     	<unknown>
13aa1fac: dd071c13     	stcle	p12, c1, [r7, #-76]
13aa1fb0: 3b209903     	bllo	0x142c83c4 <.text+0x8283c4> @ imm = #0x82640c
13aa1fb4: 40d91c0b     	sbcsmi	r1, r9, r11, lsl #24
13aa1fb8: 4661400b     	strbtmi	r4, [r1], -r11
13aa1fbc: e003464b     	and	r4, r3, r11, asr #12
13aa1fc0: 40d34661     	sbcsmi	r4, r3, r1, ror #12
13aa1fc4: 400b2b00     	andmi	r2, r11, r0, lsl #22
13aa1fc8: d1012800     	mrsle	r2, apsr
13aa1fcc: d1082000     	<unknown>
13aa1fd0: 1c213401     	stcne	p4, c3, [r1], #-4
13aa1fd4: 2b09d801     	blhs	0x13d17fe0 <.text+0x277fe0> @ imm = #0x276004
13aa1fd8: 3330e000     	teqlo	r0, #0
13aa1fdc: 4453700b     	ldrbmi	r7, [r3], #-11
13aa1fe0: 3a04d5e2     	blo	0x13bd7770 <.text+0x137770> @ imm = #0x135788
13aa1fe4: 2800d002     	stmdahs	r0, {r1, r12, lr, pc}
13aa1fe8: 23307023     	teqhs	r0, #35
13aa1fec: 34012300     	strlo	r2, [r1], #-768
13aa1ff0: 7023a804     	eorvc	r10, r3, r4, lsl #16
13aa1ff4: 2118f000     	tsths	r8, r0
13aa1ff8: f9ed4682     	<unknown>
13aa1ffc: 464a2a00     	strbmi	r2, [r10], -r0, lsl #20
13aa2000: d0049b00     	andle	r9, r4, r0, lsl #22
13aa2004: 2b00d001     	blhs	0x13ad6010 <.text+0x36010> @ imm = #0x34004
13aa2008: 2102448a     	smlabbhs	r2, r10, r4, r4
13aa200c: 4557dd33     	ldrbmi	sp, [r7, #-0xd33]
13aa2010: 9a012a00     	bls	0x13aec818 <.text+0x4c818> @ imm = #0x4a800
13aa2014: d1309b02     	teqle	r0, r2, lsl #22
13aa2018: 2b00d016     	blhs	0x13ad6078 <.text+0x36078> @ imm = #0x34058
13aa201c: 46492900     	strbmi	r2, [r9], -r0, lsl #18
13aa2020: d00c9a00     	andle	r9, r12, r0, lsl #20
13aa2024: 2a00d009     	bhs	0x13ad6050 <.text+0x36050> @ imm = #0x34024
13aa2028: 46402101     	strbmi	r2, [r0], -r1, lsl #2
13aa202c: 2230f7ff     	eorshs	pc, r0, #66846720
13aa2030: fed74640     	cdp2	p6, #0xd, c4, c7, c0, #0x2
13aa2034: 21011c2a     	<unknown>
13aa2038: f7fffed2     	<unknown>
13aa203c: 46404653     	<unknown>
13aa2040: 1af92230     	bne	0x138ea908              @ imm = #-0x1b7740
13aa2044: f7fffecc     	<unknown>
13aa2048: e0264640     	eor	r4, r6, r0, asr #12
13aa204c: 46521ab9     	<unknown>
13aa2050: 2220f7ff     	eorhs	pc, r0, #66846720
13aa2054: fec5464b     	cdp2	p6, #0xc, c4, c5, c11, #0x2
13aa2058: 2b00d01d     	blhs	0x13ad60d4 <.text+0x360d4> @ imm = #0x34074
13aa205c: 99002900     	stmdbls	r0, {r8, r11, sp}
13aa2060: d01a4640     	andsle	r4, r10, r0, asr #12
13aa2064: 21012230     	<unknown>
13aa2068: f7fffeba     	<unknown>
13aa206c: 46402101     	strbmi	r2, [r0], -r1, lsl #2
13aa2070: 1c2af7ff     	stcne	p7, c15, [r10], #-1020
13aa2074: feb5e00f     	cdp2	p0, #0xb, c14, c5, c15, #0x0
13aa2078: 464a2a00     	strbmi	r2, [r10], -r0, lsl #20
13aa207c: d00c9b00     	andle	r9, r12, r0, lsl #22
13aa2080: 2b00d009     	blhs	0x13ad60ac <.text+0x360ac> @ imm = #0x34024
13aa2084: 46402101     	strbmi	r2, [r0], -r1, lsl #2
13aa2088: 2230f7ff     	eorshs	pc, r0, #66846720
13aa208c: fea94640     	cdp2	p6, #0xa, c4, c9, c0, #0x2
13aa2090: 21011c2a     	<unknown>
13aa2094: f7fffea4     	<unknown>
13aa2098: 4640a904     	strbmi	r10, [r0], -r4, lsl #18
13aa209c: f7fffe8e     	<unknown>
13aa20a0: 4557dc00     	ldrbmi	sp, [r7, #-0xc00]
13aa20a4: e08a9901     	add	r9, r10, r1, lsl #18
13aa20a8: 2900d100     	stmdbhs	r0, {r8, r12, lr, pc}
13aa20ac: e0864640     	add	r4, r6, r0, asr #12
13aa20b0: 46521ab9     	<unknown>
13aa20b4: 2220f7ff     	eorhs	pc, r0, #66846720
13aa20b8: fe93e07f     	mrc2	p0, #0x4, lr, c3, c15, #0x3
13aa20bc: 465b2104     	ldrbmi	r2, [r11], -r4, lsl #2
13aa20c0: 448b681d     	strmi	r6, [r11], #2077
13aa20c4: ac0a2200     	<unknown>
13aa20c8: 46912d00     	ldrmi	r2, [r1], r0, lsl #26
13aa20cc: da022301     	ble	0x13b2acd8 <.text+0x8acd8> @ imm = #0x88c04
13aa20d0: 4699426d     	ldrmi	r4, [r9], sp, ror #4
13aa20d4: 3c012300     	<unknown>
13aa20d8: 70233c01     	eorvc	r3, r3, r1, lsl #24
13aa20dc: 1c28210a     	stcne	p1, c2, [r8], #-40
13aa20e0: f000fbfc     	<unknown>
13aa20e4: 30307020     	eorslo	r7, r0, r0, lsr #32
13aa20e8: 1c28210a     	stcne	p1, c2, [r8], #-40
13aa20ec: f000fbac     	<unknown>
13aa20f0: 1c052800     	<unknown>
13aa20f4: d1f14649     	mvnsle	r4, r9, asr #12
13aa20f8: 2900d001     	stmdbhs	r0, {r0, r12, lr, pc}
13aa20fc: 252de005     	strhs	lr, [sp, #-0x5]!
13aa2100: 46522a00     	ldrbmi	r2, [r2], -r0, lsl #20
13aa2104: d001252b     	andle	r2, r1, r11, lsr #10
13aa2108: e0002500     	and	r2, r0, r0, lsl #10
13aa210c: 1c202118     	stcne	p1, c2, [r0], #-96
13aa2110: f000f960     	<unknown>
13aa2114: 46822d00     	strmi	r2, [r2], r0, lsl #26
13aa2118: d0012301     	andle	r2, r1, r1, lsl #6
13aa211c: 449a4557     	ldrmi	r4, [r10], #1367
13aa2120: dd2a9901     	stcle	p9, c9, [r10, #-4]!
13aa2124: 2900d127     	stmdbhs	r0, {r0, r1, r2, r5, r8, r12, lr, pc}
13aa2128: 9a022a00     	bls	0x13b2c930 <.text+0x8c930> @ imm = #0x8a800
13aa212c: d0162d00     	andsle	r2, r6, r0, lsl #26
13aa2130: d0044640     	andle	r4, r4, r0, asr #12
13aa2134: 21011c2a     	<unknown>
13aa2138: f7fffe52     	<unknown>
13aa213c: 46404653     	<unknown>
13aa2140: 1af92230     	bne	0x138eaa08              @ imm = #-0x1b7740
13aa2144: f7fffe4c     	<unknown>
13aa2148: e01d0000     	ands	r0, sp, r0
13aa214c: 13aa2b38     	<unknown>
13aa2150: 13aa2b70     	<unknown>
13aa2154: 13aa2b28     	<unknown>
13aa2158: 13aa2b30     	<unknown>
13aa215c: 46404652     	<unknown>
13aa2160: 1ab92220     	bne	0x128ea9e8              @ imm = #-0x11b7780
13aa2164: f7fffe3c     	<unknown>
13aa2168: 2d00d00c     	stchs	p0, c13, [r0, #-48]
13aa216c: 46402101     	strbmi	r2, [r0], -r1, lsl #2
13aa2170: 1c2af7ff     	stcne	p7, c15, [r10], #-1020
13aa2174: fe35e006     	cdp2	p0, #0x3, c14, c5, c6, #0x0
13aa2178: 2d00d004     	stchs	p0, c13, [r0, #-16]
13aa217c: 46402101     	strbmi	r2, [r0], -r1, lsl #2
13aa2180: 1c2af7ff     	stcne	p7, c15, [r10], #-1020
13aa2184: fe2d4640     	cdp2	p6, #0x2, c4, c13, c0, #0x2
13aa2188: 1c21f7ff     	stcne	p7, c15, [r1], #-1020
13aa218c: fe174557     	mrc2	p5, #0x0, r4, c7, c7, #0x2
13aa2190: dd149b01     	<unknown>
13aa2194: 2b00d011     	blhs	0x13ad61e0 <.text+0x361e0> @ imm = #0x34044
13aa2198: 46404652     	<unknown>
13aa219c: 1ab92220     	bne	0x128eaa24              @ imm = #-0x11b7780
13aa21a0: f7fffe1e     	<unknown>
13aa21a4: e00a4641     	and	r4, r10, r1, asr #12
13aa21a8: 680b4640     	stmdavs	r11, {r6, r9, r10, lr}
13aa21ac: 1c294798     	stcne	p7, c4, [r9], #-608
13aa21b0: e0044642     	and	r4, r4, r2, asr #12
13aa21b4: 68134640     	ldmdavs	r3, {r6, r9, r10, lr}
13aa21b8: 1c294798     	stcne	p7, c4, [r9], #-608
13aa21bc: 78353601     	ldmdavc	r5!, {r0, r9, r10, r12, sp}
13aa21c0: 2d00d000     	stchs	p0, c13, [r0, #-0]
13aa21c4: e62d4641     	strt	r4, [sp], -r1, asr #12
13aa21c8: 684b4640     	stmdavs	r11, {r6, r9, r10, lr} ^
13aa21cc: 4798b00a     	ldrmi	r11, [r8, r10]
13aa21d0: bc784698     	ldcllt	p6, c4, [r8], #-608
13aa21d4: 46a146aa     	strtmi	r4, [r1], r10, lsr #13
13aa21d8: 46b3bcf0     	<unknown>
13aa21dc: bc014700     	<unknown>
13aa21e0: b510b085     	ldrlt	r11, [r0, #-0x85]
13aa21e4: 24009403     	strhs	r9, [r0], #-1027
13aa21e8: 90029104     	andls	r9, r2, r4, lsl #2
13aa21ec: 49069100     	stmdbmi	r6, {r8, r12, pc}
13aa21f0: 49069101     	stmdbmi	r6, {r0, r8, r12, pc}
13aa21f4: 46681c11     	uqadd16mi	r1, r8, r1
13aa21f8: 1c1af7ff     	<unknown>
13aa21fc: fe019803     	cdp2	p8, #0x0, c9, c1, c3, #0x0
13aa2200: b005bc10     	andlt	r11, r5, r0, lsl r12
13aa2204: bc024708     	<unknown>
13aa2208: 13aa1da1     	<unknown>
13aa220c: 13aa1d7d     	<unknown>
13aa2210: b40cb500     	strlt	r11, [r12], #-1280
13aa2214: ab01cb04     	blge	0x13b14e2c <.text+0x74e2c> @ imm = #0x72c10
13aa2218: f7ffffe2     	<unknown>
13aa221c: bc08b002     	<unknown>
13aa2220: 471846c0     	ldrmi	r4, [r8, -r0, asr #13]
13aa2224: b5101c0c     	ldrlt	r1, [r0, #-0xc0c]
13aa2228: 1e11d101     	cdpne	p1, #0x1, c13, c1, c1, #0x0
13aa222c: 2000e012     	andhs	lr, r0, r2, lsl r0
13aa2230: 39012900     	stmdblo	r1, {r8, r11, sp}
13aa2234: d00c7802     	andle	r7, r12, r2, lsl #16
13aa2238: 7823429a     	stmdavc	r3!, {r1, r3, r4, r7, r9, lr}
13aa223c: d1083001     	<unknown>
13aa2240: 34013901     	strlo	r3, [r1], #-2305
13aa2244: 2900d003     	stmdbhs	r0, {r0, r1, r12, lr, pc}
13aa2248: 78027823     	stmdavc	r2, {r0, r1, r5, r11, r12, sp, lr}
13aa224c: 429ad0f6     	addsmi	sp, r10, #246
13aa2250: 78027823     	stmdavc	r2, {r0, r1, r5, r11, r12, sp, lr}
13aa2254: 1ad0bc10     	bne	0x12ed129c              @ imm = #-0xbd0fc0
13aa2258: bc024708     	<unknown>
13aa225c: b5f04647     	ldrblt	r4, [r0, #0x647]!
13aa2260: b4800609     	strlt	r0, [r0], #1545
13aa2264: 0e0e1c04     	cdpeq	p12, #0x0, c1, c14, c4, #0x0
13aa2268: 4b144298     	blmi	0x13fb2cd0 <.text+0x512cd0> @ imm = #0x510a60
13aa226c: d81b1e55     	ldmdale	r11, {r0, r2, r4, r6, r9, r10, r11, r12}
13aa2270: d31f2003     	tstle	pc, #3
13aa2274: 46802218     	<unknown>
13aa2278: 469427ff     	<unknown>
13aa227c: 46434023     	strbmi	r4, [r3], -r3, lsr #32
13aa2280: 1ae16808     	bne	0x132fc2a8              @ imm = #-0x7a5fe0
13aa2284: 00db4662     	sbcseq	r4, r11, r2, ror #12
13aa2288: 1ad31c3a     	bne	0x12f69378              @ imm = #-0xb38f18
13aa228c: 409a4390     	<unknown>
13aa2290: 1c021c30     	<unknown>
13aa2294: 40981c03     	addsmi	r1, r8, r3, lsl #24
13aa2298: 1c104318     	<unknown>
13aa229c: 60083401     	andvs	r3, r8, r1, lsl #8
13aa22a0: 3d01d2eb     	stclo	p2, c13, [r1, #-940]
13aa22a4: e0051e55     	and	r1, r5, r5, asr lr
13aa22a8: d3037026     	<unknown>
13aa22ac: 34013d01     	strlo	r3, [r1], #-3329
13aa22b0: d2fbbc08     	rscsle	r11, r11, #8, #24
13aa22b4: 4698bcf0     	<unknown>
13aa22b8: bc014700     	<unknown>
13aa22bc: 017fffff     	ldrsheq	pc, [pc, #-255]!
13aa22c0: b5f04647     	ldrblt	r4, [r0, #0x647]!
13aa22c4: b4801c07     	strlt	r1, [r0], #3079
13aa22c8: 1e15d05d     	mrcne	p0, #0x0, sp, c5, c13, #0x2
13aa22cc: 1c0623ff     	<unknown>
13aa22d0: 40194688     	andsmi	r4, r9, r8, lsl #13
13aa22d4: 23031c02     	<unknown>
13aa22d8: 401ad00e     	andsmi	sp, r10, lr
13aa22dc: 23041a9c     	<unknown>
13aa22e0: 42acd303     	adcmi	sp, r12, #201326592
13aa22e4: 1c2af7ff     	stcne	p7, c15, [r10], #-1020
13aa22e8: ffb9e04d     	<unknown>
13aa22ec: 1c22f7ff     	stcne	p7, c15, [r2], #-1020
13aa22f0: ffb51b2d     	<unknown>
13aa22f4: 2303439e     	<unknown>
13aa22f8: 36042380     	strlo	r2, [r4], -r0, lsl #7
13aa22fc: 005b429d     	<unknown>
13aa2300: d92f230f     	stmdble	pc!, {r0, r1, r2, r3, r8, r9, sp}
13aa2304: 1c32401a     	ldcne	p0, c4, [r2], #-104
13aa2308: d02b2310     	eorle	r2, r11, r0, lsl r3
13aa230c: 1a9c42a5     	bne	0x121b2da8              @ imm = #-0x18ef56c
13aa2310: d2011c2c     	andle	r1, r1, #44, #24
13aa2314: 2500230c     	strhs	r2, [r0, #-0x30c]
13aa2318: 4023469c     	<unknown>
13aa231c: d00e4662     	andle	r4, lr, r2, ror #12
13aa2320: 4641020b     	strbmi	r0, [r1], -r11, lsl #4
13aa2324: 4319040b     	tstmi	r9, #184549376
13aa2328: 43191c33     	tstmi	r9, #13056
13aa232c: 2a03d903     	bhs	0x13b98740 <.text+0xf8740> @ imm = #0xf640c
13aa2330: c3023a04     	<unknown>
13aa2334: 2a03d8fb     	bhs	0x13b98728 <.text+0xf8728> @ imm = #0xf63ec
13aa2338: 2303401c     	<unknown>
13aa233c: 2c00d004     	<unknown>
13aa2340: 1c304641     	ldcne	p6, c4, [r0], #-260
13aa2344: 1c22f7ff     	stcne	p7, c15, [r2], #-1020
13aa2348: ff892d00     	<unknown>
13aa234c: d01c220f     	andsle	r2, r12, pc, lsl #4
13aa2350: 1c334013     	ldcne	p0, c4, [r3], #-76
13aa2354: 18ed3d10     	stmne	sp!, {r4, r8, r10, r11, r12, sp} ^
13aa2358: 43963610     	orrsmi	r3, r6, #16, #12
13aa235c: 1c2c4394     	stcne	p3, c4, [r12], #-592
13aa2360: e0022303     	and	r2, r2, r3, lsl #6
13aa2364: 1c2c439c     	stcne	p3, c4, [r12], #-624
13aa2368: 2c00d006     	<unknown>
13aa236c: 1c304641     	ldcne	p6, c4, [r0], #-260
13aa2370: 1c22f000     	stcne	p0, c15, [r2], #-0
13aa2374: fb891936     	blx	0x11ce8856              @ imm = #-0x1db9b26
13aa2378: 1b2d2d00     	blne	0x145ed780 <.text+0xb4d780> @ imm = #0xb4b400
13aa237c: d0041c30     	andle	r1, r4, r0, lsr r12
13aa2380: 46411c2a     	strbmi	r1, [r1], -r10, lsr #24
13aa2384: f7ffff6a     	<unknown>
13aa2388: 1c38bc08     	ldcne	p12, c11, [r8], #-32
13aa238c: 4698bcf0     	<unknown>
13aa2390: bc024708     	<unknown>
13aa2394: b5301c04     	ldrlt	r1, [r0, #-0xc04]!
13aa2398: 1c0d1e11     	<unknown>
13aa239c: d1012000     	mrsle	r2, apsr
13aa23a0: e0153901     	ands	r3, r5, r1, lsl #18
13aa23a4: d3107802     	tstle	r0, #131072
13aa23a8: 1c10782b     	<unknown>
13aa23ac: 429ad10b     	addsmi	sp, r10, #-1073741822
13aa23b0: 2900d009     	stmdbhs	r0, {r0, r3, r12, lr, pc}
13aa23b4: 2800d007     	stmdahs	r0, {r0, r1, r2, r12, lr, pc}
13aa23b8: 34013501     	strlo	r3, [r1], #-1281
13aa23bc: 3901d303     	stmdblo	r1, {r0, r1, r8, r9, r12, lr, pc}
13aa23c0: 7820782b     	stmdavc	r0!, {r0, r1, r3, r5, r11, r12, sp, lr}
13aa23c4: 4298d0f3     	addsmi	sp, r8, #243
13aa23c8: 7822782b     	stmdavc	r2!, {r0, r1, r3, r5, r11, r12, sp, lr}
13aa23cc: 1ad0bc30     	bne	0x12ed1494              @ imm = #-0xbd0f40
13aa23d0: bc024708     	<unknown>
13aa23d4: b5001c02     	strlt	r1, [r0, #-0xc02]
13aa23d8: 78132b00     	ldmdavc	r3, {r8, r9, r11, sp}
13aa23dc: d0073901     	andle	r3, r7, r1, lsl #18
13aa23e0: d3053001     	<unknown>
13aa23e4: 78032b00     	stmdavc	r3, {r8, r9, r11, sp}
13aa23e8: d0013901     	andle	r3, r1, r1, lsl #18
13aa23ec: d2f91a80     	rscsle	r1, r9, #128, #20
13aa23f0: bc024708     	<unknown>
13aa23f4: b570b082     	ldrblt	r11, [r0, #-0x82]!
13aa23f8: 1c052600     	<unknown>
13aa23fc: a8012101     	stmdage	r1, {r0, r8, sp}
13aa2400: f000fada     	<unknown>
13aa2404: 1e04da01     	<unknown>
13aa2408: 1c26e014     	stcne	p0, c14, [r6], #-80
13aa240c: 1c282100     	stcne	p1, c2, [r8], #-0
13aa2410: 1c224b0b     	<unknown>
13aa2414: f000fb00     	<unknown>
13aa2418: 1e05da01     	<unknown>
13aa241c: 1c2ee00a     	stcne	p0, c14, [lr], #-40
13aa2420: 1c204669     	stcne	p6, c4, [r0], #-420
13aa2424: 2200f000     	andhs	pc, r0, #0
13aa2428: fad31c28     	blx	0x12f694d0              @ imm = #-0xb38f60
13aa242c: f000fafc     	<unknown>
13aa2430: 1c20f000     	stcne	p0, c15, [r0], #-0
13aa2434: fac91c30     	blx	0x12ce94fc              @ imm = #-0xdb8f40
13aa2438: b002bc70     	andlt	r11, r2, r0, ror r12
13aa243c: bc024708     	<unknown>
13aa2440: babecafe     	blt	0x12a55040              @ imm = #-0x104d408
13aa2444: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa2448: 2001dfab     	andhs	sp, r1, r11, lsr #31
13aa244c: 47104672     	<unknown>
13aa2450: 1c012002     	<unknown>
13aa2454: dfab4710     	svcle	#0xab4710
13aa2458: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa245c: 2003dfab     	andhs	sp, r3, r11, lsr #31
13aa2460: 47104672     	<unknown>
13aa2464: 1c012004     	<unknown>
13aa2468: dfab4710     	svcle	#0xab4710
13aa246c: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa2470: 2005dfab     	andhs	sp, r5, r11, lsr #31
13aa2474: 47104672     	<unknown>
13aa2478: 1c012006     	<unknown>
13aa247c: dfab4710     	svcle	#0xab4710
13aa2480: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa2484: 2007dfab     	andhs	sp, r7, r11, lsr #31
13aa2488: 47104672     	<unknown>
13aa248c: 1c012008     	<unknown>
13aa2490: dfab4710     	svcle	#0xab4710
13aa2494: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa2498: 2009dfab     	andhs	sp, r9, r11, lsr #31
13aa249c: 47104672     	<unknown>
13aa24a0: 1c01200a     	<unknown>
13aa24a4: dfab4710     	svcle	#0xab4710
13aa24a8: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa24ac: 200cdfab     	andhs	sp, r12, r11, lsr #31
13aa24b0: 47104672     	<unknown>
13aa24b4: 1c01200d     	<unknown>
13aa24b8: dfab4710     	svcle	#0xab4710
13aa24bc: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa24c0: 200edfab     	andhs	sp, lr, r11, lsr #31
13aa24c4: 47104672     	<unknown>
13aa24c8: 1c01200f     	<unknown>
13aa24cc: dfab4710     	svcle	#0xab4710
13aa24d0: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa24d4: 2010dfab     	andshs	sp, r0, r11, lsr #31
13aa24d8: 47104672     	<unknown>
13aa24dc: 1c012011     	<unknown>
13aa24e0: dfab4710     	svcle	#0xab4710
13aa24e4: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa24e8: 2012dfab     	andshs	sp, r2, r11, lsr #31
13aa24ec: 47104672     	<unknown>
13aa24f0: 1c012013     	<unknown>
13aa24f4: dfab4710     	svcle	#0xab4710
13aa24f8: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa24fc: 2015dfab     	andshs	sp, r5, r11, lsr #31
13aa2500: 47104672     	<unknown>
13aa2504: 1c012016     	<unknown>
13aa2508: dfab4710     	svcle	#0xab4710
13aa250c: 46721c01     	ldrbtmi	r1, [r2], -r1, lsl #24
13aa2510: 2030dfab     	eorshs	sp, r0, r11, lsr #31
13aa2514: 47104672     	<unknown>
13aa2518: 1c012031     	<unknown>
13aa251c: dfab4710     	svcle	#0xab4710
13aa2520: e1811401     	orr	r1, r1, r1, lsl #8
13aa2524: e1811801     	orr	r1, r1, r1, lsl #16
13aa2528: e3c2300f     	bic	r3, r2, #15
13aa252c: e3530000     	cmp	r3, #0
13aa2530: 0a000007     	beq	0x13aa2554 <.text+0x2554> @ imm = #0x1c
13aa2534: e92d0030     	push	{r4, r5}
13aa2538: e1a0c001     	mov	r12, r1
13aa253c: e1a04001     	mov	r4, r1
13aa2540: e1a05001     	mov	r5, r1
13aa2544: e8a01032     	stm	r0!, {r1, r4, r5, r12}
13aa2548: e2533010     	subs	r3, r3, #16
13aa254c: 1afffffc     	bne	0x13aa2544 <.text+0x2544> @ imm = #-0x10
13aa2550: e8bd0030     	pop	{r4, r5}
13aa2554: e202200f     	and	r2, r2, #15
13aa2558: e3520000     	cmp	r2, #0
13aa255c: 0a000002     	beq	0x13aa256c <.text+0x256c> @ imm = #0x8
13aa2560: e4801004     	str	r1, [r0], #4
13aa2564: e2522004     	subs	r2, r2, #4
13aa2568: 1afffffc     	bne	0x13aa2560 <.text+0x2560> @ imm = #-0x10
13aa256c: e12fff1e     	bx	lr
13aa2570: e6000010     	<unknown>
13aa2574: e12fff1e     	bx	lr
13aa2578: e6000030     	<unknown>
13aa257c: e12fff1e     	bx	lr
13aa2580: e6000050     	<unknown>
13aa2584: e12fff1e     	bx	lr
13aa2588: e6000070     	<unknown>
13aa258c: e12fff1e     	bx	lr
13aa2590: e6000090     	<unknown>
13aa2594: e12fff1e     	bx	lr
13aa2598: e60000b0     	<unknown>
13aa259c: e12fff1e     	bx	lr
13aa25a0: e60000d0     	<unknown>
13aa25a4: e12fff1e     	bx	lr
13aa25a8: e60000f0     	<unknown>
13aa25ac: e12fff1e     	bx	lr
13aa25b0: e6000110     	<unknown>
13aa25b4: e12fff1e     	bx	lr
13aa25b8: e6000130     	<unknown>
13aa25bc: e12fff1e     	bx	lr
13aa25c0: e6000150     	<unknown>
13aa25c4: e12fff1e     	bx	lr
13aa25c8: e6000170     	<unknown>
13aa25cc: e12fff1e     	bx	lr
13aa25d0: e6000190     	<unknown>
13aa25d4: e12fff1e     	bx	lr
13aa25d8: e60001b0     	<unknown>
13aa25dc: e12fff1e     	bx	lr
13aa25e0: e60001d0     	<unknown>
13aa25e4: e12fff1e     	bx	lr
13aa25e8: e60001f0     	<unknown>
13aa25ec: e12fff1e     	bx	lr
13aa25f0: e6000210     	<unknown>
13aa25f4: e12fff1e     	bx	lr
13aa25f8: e6000230     	<unknown>
13aa25fc: e12fff1e     	bx	lr
13aa2600: e6000250     	<unknown>
13aa2604: e12fff1e     	bx	lr
13aa2608: e6000270     	<unknown>
13aa260c: e12fff1e     	bx	lr
13aa2610: e6000290     	<unknown>
13aa2614: e12fff1e     	bx	lr
13aa2618: e60002b0     	<unknown>
13aa261c: e12fff1e     	bx	lr
13aa2620: e60002d0     	<unknown>
13aa2624: e12fff1e     	bx	lr
13aa2628: e60002f0     	<unknown>
13aa262c: e12fff1e     	bx	lr
13aa2630: e6000310     	<unknown>
13aa2634: e12fff1e     	bx	lr
13aa2638: e6000330     	<unknown>
13aa263c: e12fff1e     	bx	lr
13aa2640: e6000350     	<unknown>
13aa2644: e12fff1e     	bx	lr
13aa2648: e6000370     	<unknown>
13aa264c: e12fff1e     	bx	lr
13aa2650: e6000390     	<unknown>
13aa2654: e12fff1e     	bx	lr
13aa2658: e60003b0     	<unknown>
13aa265c: e12fff1e     	bx	lr
13aa2660: e60003d0     	<unknown>
13aa2664: e12fff1e     	bx	lr
13aa2668: e60003f0     	<unknown>
13aa266c: e12fff1e     	bx	lr
13aa2670: e6000410     	<unknown>
13aa2674: e12fff1e     	bx	lr
13aa2678: e6000430     	<unknown>
13aa267c: e12fff1e     	bx	lr
13aa2680: e6000450     	<unknown>
13aa2684: e12fff1e     	bx	lr
13aa2688: e6000470     	<unknown>
13aa268c: e12fff1e     	bx	lr
13aa2690: e6000490     	<unknown>
13aa2694: e12fff1e     	bx	lr
13aa2698: e60004b0     	<unknown>
13aa269c: e12fff1e     	bx	lr
13aa26a0: e60004d0     	<unknown>
13aa26a4: e12fff1e     	bx	lr
13aa26a8: e60004f0     	<unknown>
13aa26ac: e12fff1e     	bx	lr
13aa26b0: e6000510     	<unknown>
13aa26b4: e12fff1e     	bx	lr
13aa26b8: e6000530     	<unknown>
13aa26bc: e12fff1e     	bx	lr
13aa26c0: e6000550     	<unknown>
13aa26c4: e12fff1e     	bx	lr
13aa26c8: e6000570     	<unknown>
13aa26cc: e12fff1e     	bx	lr
13aa26d0: e6000590     	<unknown>
13aa26d4: e12fff1e     	bx	lr
13aa26d8: e60005b0     	<unknown>
13aa26dc: e12fff1e     	bx	lr
13aa26e0: e60005d0     	<unknown>
13aa26e4: e12fff1e     	bx	lr
13aa26e8: e60005f0     	<unknown>
13aa26ec: e12fff1e     	bx	lr
13aa26f0: e6000610     	<unknown>
13aa26f4: e12fff1e     	bx	lr
13aa26f8: e6000630     	<unknown>
13aa26fc: e12fff1e     	bx	lr
13aa2700: e6000650     	<unknown>
13aa2704: e12fff1e     	bx	lr
13aa2708: e6000670     	<unknown>
13aa270c: e12fff1e     	bx	lr
13aa2710: e6000690     	<unknown>
13aa2714: e12fff1e     	bx	lr
13aa2718: e60006b0     	<unknown>
13aa271c: e12fff1e     	bx	lr
13aa2720: e60006d0     	<unknown>
13aa2724: e12fff1e     	bx	lr
13aa2728: e60006f0     	<unknown>
13aa272c: e12fff1e     	bx	lr
13aa2730: e6000710     	<unknown>
13aa2734: e12fff1e     	bx	lr
13aa2738: e6000730     	<unknown>
13aa273c: e12fff1e     	bx	lr
13aa2740: e6000750     	<unknown>
13aa2744: e12fff1e     	bx	lr
13aa2748: e6000770     	<unknown>
13aa274c: e12fff1e     	bx	lr
13aa2750: e6000790     	<unknown>
13aa2754: e12fff1e     	bx	lr
13aa2758: e60007b0     	<unknown>
13aa275c: e12fff1e     	bx	lr
13aa2760: e60007d0     	<unknown>
13aa2764: e12fff1e     	bx	lr
13aa2768: e60007f0     	<unknown>
13aa276c: e12fff1e     	bx	lr
13aa2770: e6000810     	<unknown>
13aa2774: e12fff1e     	bx	lr
13aa2778: e6000830     	<unknown>
13aa277c: e12fff1e     	bx	lr
13aa2780: e6000850     	<unknown>
13aa2784: e12fff1e     	bx	lr
13aa2788: e6000870     	<unknown>
13aa278c: e12fff1e     	bx	lr
13aa2790: e6000890     	<unknown>
13aa2794: e12fff1e     	bx	lr
13aa2798: e60008b0     	<unknown>
13aa279c: e12fff1e     	bx	lr
13aa27a0: e60008d0     	<unknown>
13aa27a4: e12fff1e     	bx	lr
13aa27a8: e60008f0     	<unknown>
13aa27ac: e12fff1e     	bx	lr
13aa27b0: e6000910     	<unknown>
13aa27b4: e12fff1e     	bx	lr
13aa27b8: e6000930     	<unknown>
13aa27bc: e12fff1e     	bx	lr
13aa27c0: e6000950     	<unknown>
13aa27c4: e12fff1e     	bx	lr
13aa27c8: e6000970     	<unknown>
13aa27cc: e12fff1e     	bx	lr
13aa27d0: e6000990     	<unknown>
13aa27d4: e12fff1e     	bx	lr
13aa27d8: e60009b0     	<unknown>
13aa27dc: e12fff1e     	bx	lr
13aa27e0: e60009d0     	<unknown>
13aa27e4: e12fff1e     	bx	lr
13aa27e8: e60009f0     	<unknown>
13aa27ec: e12fff1e     	bx	lr
13aa27f0: e6000a10     	<unknown>
13aa27f4: e12fff1e     	bx	lr
13aa27f8: e6000a30     	<unknown>
13aa27fc: e12fff1e     	bx	lr
13aa2800: e6000a50     	<unknown>
13aa2804: e12fff1e     	bx	lr
13aa2808: e6000a70     	<unknown>
13aa280c: e12fff1e     	bx	lr
13aa2810: e6000a90     	<unknown>
13aa2814: e12fff1e     	bx	lr
13aa2818: e6000ab0     	<unknown>
13aa281c: e12fff1e     	bx	lr
13aa2820: e6000ad0     	<unknown>
13aa2824: e12fff1e     	bx	lr
13aa2828: e6000af0     	<unknown>
13aa282c: e12fff1e     	bx	lr
13aa2830: e6000b10     	<unknown>
13aa2834: e12fff1e     	bx	lr
13aa2838: e6000b30     	<unknown>
13aa283c: e12fff1e     	bx	lr
13aa2840: e6000b50     	<unknown>
13aa2844: e12fff1e     	bx	lr
13aa2848: 2900d041     	stmdbhs	r0, {r0, r6, r12, lr, pc}
13aa284c: b4101c04     	ldrlt	r1, [r0], #-3076
13aa2850: 404c46a4     	submi	r4, r12, r4, lsr #13
13aa2854: 23012200     	<unknown>
13aa2858: 2900d500     	stmdbhs	r0, {r8, r10, r12, lr, pc}
13aa285c: 42492800     	submi	r2, r9, #0, #16
13aa2860: d5004240     	strle	r4, [r0, #-0x240]
13aa2864: 4288d32c     	addmi	sp, r8, #44, #6
13aa2868: 24010724     	strhs	r0, [r1], #-1828
13aa286c: 42a1d204     	adcmi	sp, r1, #4, #4
13aa2870: 4281d202     	addmi	sp, r1, #536870912
13aa2874: 0109011b     	<unknown>
13aa2878: e7f800e4     	ldrb	r0, [r8, r4, ror #1]!
13aa287c: 42a1d204     	adcmi	sp, r1, #4, #4
13aa2880: 4281d202     	addmi	sp, r1, #536870912
13aa2884: 0049005b     	subeq	r0, r9, r11, asr r0
13aa2888: e7f84288     	ldrb	r4, [r8, r8, lsl #5]!
13aa288c: d3011a40     	<unknown>
13aa2890: 431a084c     	tstmi	r10, #76, #16
13aa2894: 42a0d302     	adcmi	sp, r0, #134217728
13aa2898: 1b00085c     	blne	0x13aa4a10 <.text+0x4a10> @ imm = #0x2170
13aa289c: 4322088c     	<unknown>
13aa28a0: 42a0d302     	adcmi	sp, r0, #134217728
13aa28a4: 1b00089c     	blne	0x13aa4b1c <.text+0x4b1c> @ imm = #0x2270
13aa28a8: 432208cc     	<unknown>
13aa28ac: 42a0d302     	adcmi	sp, r0, #134217728
13aa28b0: 1b0008dc     	blne	0x13aa4c28 <.text+0x4c28> @ imm = #0x2370
13aa28b4: 43222800     	<unknown>
13aa28b8: d003091b     	andle	r0, r3, r11, lsl r9
13aa28bc: d0010909     	andle	r0, r1, r9, lsl #18
13aa28c0: e7e31c10     	<unknown>
13aa28c4: 46642c00     	strbtmi	r2, [r4], -r0, lsl #24
13aa28c8: d5004240     	strle	r4, [r0, #-0x240]
13aa28cc: bc104770     	<unknown>
13aa28d0: b500f000     	strlt	pc, [r0, #-0x0]
13aa28d4: f86f2000     	<unknown>
13aa28d8: bd0046c0     	stclt	p6, c4, [r0, #-768]
13aa28dc: 23012900     	<unknown>
13aa28e0: d062d500     	rsble	sp, r2, r0, lsl #10
13aa28e4: 4249b410     	submi	r11, r9, #16, #8
13aa28e8: b4012800     	strlt	r2, [r1], #-2048
13aa28ec: d5004240     	strle	r4, [r0, #-0x240]
13aa28f0: 4288d353     	addmi	sp, r8, #1275068417
13aa28f4: 24010724     	strhs	r0, [r1], #-1828
13aa28f8: 42a1d204     	adcmi	sp, r1, #4, #4
13aa28fc: 4281d202     	addmi	sp, r1, #536870912
13aa2900: 0109011b     	<unknown>
13aa2904: e7f800e4     	ldrb	r0, [r8, r4, ror #1]!
13aa2908: 42a1d204     	adcmi	sp, r1, #4, #4
13aa290c: 4281d202     	addmi	sp, r1, #536870912
13aa2910: 0049005b     	subeq	r0, r9, r11, asr r0
13aa2914: e7f82200     	ldrb	r2, [r8, r0, lsl #4]!
13aa2918: 4288d300     	addmi	sp, r8, #0, #6
13aa291c: 1a40084c     	bne	0x14aa4a54 <.text+0x1004a54> @ imm = #0x1002130
13aa2920: 42a0d305     	adcmi	sp, r0, #335544320
13aa2924: 1b00469c     	blne	0x13ab439c <.text+0x1439c> @ imm = #0x11a70
13aa2928: 240141e3     	strhs	r4, [r1], #-483
13aa292c: 431a4663     	tstmi	r10, #103809024
13aa2930: 088c42a0     	stmeq	r12, {r5, r7, r9, lr}
13aa2934: d3051b00     	<unknown>
13aa2938: 469c2402     	ldrmi	r2, [r12], r2, lsl #8
13aa293c: 41e3431a     	mvnmi	r4, r10, lsl r3
13aa2940: 466308cc     	strbtmi	r0, [r3], -r12, asr #17
13aa2944: 42a0d305     	adcmi	sp, r0, #335544320
13aa2948: 1b00469c     	blne	0x13ab43c0 <.text+0x143c0> @ imm = #0x11a70
13aa294c: 240341e3     	strhs	r4, [r3], #-483
13aa2950: 431a4663     	tstmi	r10, #103809024
13aa2954: 469c2800     	ldrmi	r2, [r12], r0, lsl #16
13aa2958: d003091b     	andle	r0, r3, r11, lsl r9
13aa295c: d0010909     	andle	r0, r1, r9, lsl #18
13aa2960: e7d9240e     	ldrb	r2, [r9, lr, lsl #8]
13aa2964: 07244022     	streq	r4, [r4, -r2, lsr #32]!
13aa2968: d0184663     	andsle	r4, r8, r3, ror #12
13aa296c: 24074223     	strhs	r4, [r7], #-547
13aa2970: d0144663     	andsle	r4, r4, r3, ror #12
13aa2974: 240341e3     	strhs	r4, [r3], #-483
13aa2978: 421ad001     	andsmi	sp, r10, #1
13aa297c: 08cc1900     	stmeq	r12, {r8, r11, r12} ^
13aa2980: 46632402     	strbtmi	r2, [r3], -r2, lsl #8
13aa2984: 41e3421a     	mvnmi	r4, r10, lsl r2
13aa2988: d001088c     	andle	r0, r1, r12, lsl #17
13aa298c: 19004663     	stmdbne	r0, {r0, r1, r5, r6, r9, r10, lr}
13aa2990: 240141e3     	strhs	r4, [r1], #-483
13aa2994: 421ad001     	andsmi	sp, r10, #1
13aa2998: 084c1900     	stmdaeq	r12, {r8, r11, r12} ^
13aa299c: bc102c00     	<unknown>
13aa29a0: d5004240     	strle	r4, [r0, #-0x240]
13aa29a4: bc104770     	<unknown>
13aa29a8: b500f000     	strlt	pc, [r0, #-0x0]
13aa29ac: f8032000     	<unknown>
13aa29b0: bd0046c0     	stclt	p6, c4, [r0, #-768]
13aa29b4: 477046c0     	ldrbmi	r4, [r0, -r0, asr #13]!
13aa29b8: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29bc: eafffeff     	b	0x13aa25c0 <.text+0x25c0> @ imm = #-0x404
13aa29c0: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29c4: eaffff01     	b	0x13aa25d0 <.text+0x25d0> @ imm = #-0x3fc
13aa29c8: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29cc: eafffefd     	b	0x13aa25c8 <.text+0x25c8> @ imm = #-0x40c
13aa29d0: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29d4: eaffff01     	b	0x13aa25e0 <.text+0x25e0> @ imm = #-0x3fc
13aa29d8: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29dc: eaffff4f     	b	0x13aa2720 <.text+0x2720> @ imm = #-0x2c4
13aa29e0: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29e4: eaffff55     	b	0x13aa2740 <.text+0x2740> @ imm = #-0x2ac
13aa29e8: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29ec: eafffc8b     	b	0x13aa1c20 <.text+0x1c20> @ imm = #-0xdd4
13aa29f0: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29f4: eaffff21     	b	0x13aa2680 <.text+0x2680> @ imm = #-0x37c
13aa29f8: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa29fc: eaffff49     	b	0x13aa2728 <.text+0x2728> @ imm = #-0x2dc
13aa2a00: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a04: eafffedd     	b	0x13aa2580 <.text+0x2580> @ imm = #-0x48c
13aa2a08: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a0c: eafffed9     	b	0x13aa2578 <.text+0x2578> @ imm = #-0x49c
13aa2a10: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a14: eaffff0d     	b	0x13aa2650 <.text+0x2650> @ imm = #-0x3cc
13aa2a18: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a1c: eafffef5     	b	0x13aa25f8 <.text+0x25f8> @ imm = #-0x42c
13aa2a20: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a24: eaffff25     	b	0x13aa26c0 <.text+0x26c0> @ imm = #-0x36c
13aa2a28: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a2c: eafffef7     	b	0x13aa2610 <.text+0x2610> @ imm = #-0x424
13aa2a30: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a34: eafffef3     	b	0x13aa2608 <.text+0x2608> @ imm = #-0x434
13aa2a38: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a3c: eafffeef     	b	0x13aa2600 <.text+0x2600> @ imm = #-0x444
13aa2a40: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a44: eafffed3     	b	0x13aa2598 <.text+0x2598> @ imm = #-0x4b4
13aa2a48: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a4c: eafffec7     	b	0x13aa2570 <.text+0x2570> @ imm = #-0x4e4
13aa2a50: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a54: eafffefb     	b	0x13aa2648 <.text+0x2648> @ imm = #-0x414
13aa2a58: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a5c: eafffed5     	b	0x13aa25b8 <.text+0x25b8> @ imm = #-0x4ac
13aa2a60: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a64: eafffefb     	b	0x13aa2658 <.text+0x2658> @ imm = #-0x414
13aa2a68: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a6c: eaffff35     	b	0x13aa2748 <.text+0x2748> @ imm = #-0x32c
13aa2a70: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a74: eaffff35     	b	0x13aa2750 <.text+0x2750> @ imm = #-0x32c
13aa2a78: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a7c: eaffff0b     	b	0x13aa26b0 <.text+0x26b0> @ imm = #-0x3d4
13aa2a80: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a84: eafffefb     	b	0x13aa2678 <.text+0x2678> @ imm = #-0x414
13aa2a88: 477846c0     	ldrbmi	r4, [r8, -r0, asr #13]!
13aa2a8c: eafffea3     	b	0x13aa2520 <.text+0x2520> @ imm = #-0x574
13aa2a90: 00000040     	andeq	r0, r0, r0, asr #32
13aa2a94: 00008000     	andeq	r8, r0, r0
13aa2a98: 24494f53     	strbhs	r4, [r9], #-3923
13aa2a9c: 56657273     	uqsub16pl	r7, r5, r3
13aa2aa0: 696f6e3a     	stmdbvs	pc!, {r1, r3, r4, r5, r9, r10, r11, sp, lr} ^
13aa2aa4: 20455448     	subhs	r5, r5, r8, asr #8
13aa2aa8: 3a203034     	blo	0x142aeb80 <.text+0x80eb80> @ imm = #0x80c0d0
13aa2aac: 2f31332f     	svchs	#0x31332f
13aa2ab0: 31302030     	teqlo	r0, r0, lsr r0
13aa2ab4: 373a3438     	<unknown>
13aa2ab8: 3a353420     	blo	0x147efb40 <.text+0xd4fb40> @ imm = #0xd4d080
13aa2abc: 36344d20     	ldrtlo	r4, [r4], -r0, lsr #26
13aa2ac0: 24000000     	strhs	r0, [r0], #-0
13aa2ac4: 13aa0b1a     	<unknown>
13aa2ac8: 13aa0a92     	<unknown>
13aa2acc: 13aa0a92     	<unknown>
13aa2ad0: 13aa0bd6     	<unknown>
13aa2ad4: 13aa099c     	<unknown>
13aa2ad8: 13aa0b94     	<unknown>
13aa2adc: 13aa09e2     	<unknown>
13aa2ae0: 13aa0b66     	<unknown>
13aa2ae4: 13aa0a2a     	<unknown>
13aa2ae8: 13aa09ec     	<unknown>
13aa2aec: 2f646576     	svchs	#0x646576
13aa2af0: 2f757362     	svchs	#0x757362
13aa2af4: 2f76656e     	svchs	#0x76656e
13aa2af8: 00000000     	andeq	r0, r0, r0
13aa2afc: 25730a00     	ldrbhs	r0, [r3, #-0xa00]!
13aa2b00: 2f646576     	svchs	#0x646576
13aa2b04: 2f6e6574     	svchs	#0x6e6574
13aa2b08: 2f757362     	svchs	#0x757362
13aa2b0c: 6574682f     	ldrbvs	r6, [r4, #-0x82f]!
13aa2b10: 746f7000     	strbtvc	r7, [pc], #-0
13aa2b14: 2f646576     	svchs	#0x646576
13aa2b18: 2f6e6574     	svchs	#0x6e6574
13aa2b1c: 2f69702f     	svchs	#0x69702f
13aa2b20: 626f7474     	rsbvs	r7, pc, #116, #8
13aa2b24: 6f6d0000     	svcvs	#0x6d0000
13aa2b28: 286e756c     	stmdahs	lr!, {r2, r3, r5, r6, r8, r10, r12, sp, lr} ^
13aa2b2c: 6c290000     	stcvs	p0, c0, [r9], #-0
13aa2b30: 286e696c     	stmdahs	lr!, {r2, r3, r5, r6, r8, r11, sp, lr} ^
13aa2b34: 29000000     	<unknown>
13aa2b38: 13aa1e4c     	<unknown>
13aa2b3c: 13aa1e74     	<unknown>
13aa2b40: 13aa1e74     	<unknown>
13aa2b44: 13aa1e74     	<unknown>
13aa2b48: 13aa1e74     	<unknown>
13aa2b4c: 13aa1e74     	<unknown>
13aa2b50: 13aa1e74     	<unknown>
13aa2b54: 13aa1e64     	<unknown>
13aa2b58: 13aa1e52     	<unknown>
13aa2b5c: 13aa1e74     	<unknown>
13aa2b60: 13aa1e58     	<unknown>
13aa2b64: 13aa1e74     	<unknown>
13aa2b68: 13aa1e74     	<unknown>
13aa2b6c: 13aa1e5e     	<unknown>
13aa2b70: 13aa1f52     	<unknown>
13aa2b74: 13aa21a6     	<unknown>
13aa2b78: 13aa21a6     	<unknown>
13aa2b7c: 13aa21a6     	<unknown>
13aa2b80: 13aa21a6     	<unknown>
13aa2b84: 13aa21a6     	<unknown>
13aa2b88: 13aa21a6     	<unknown>
13aa2b8c: 13aa21a6     	<unknown>
13aa2b90: 13aa21a6     	<unknown>
13aa2b94: 13aa21a6     	<unknown>
13aa2b98: 13aa21a6     	<unknown>
13aa2b9c: 13aa1ebe     	<unknown>
13aa2ba0: 13aa20bc     	<unknown>
13aa2ba4: 13aa21a6     	<unknown>
13aa2ba8: 13aa21a6     	<unknown>
13aa2bac: 13aa21a6     	<unknown>
13aa2bb0: 13aa21a6     	<unknown>
13aa2bb4: 13aa21a6     	<unknown>
13aa2bb8: 13aa21a6     	<unknown>
13aa2bbc: 13aa21a6     	<unknown>
13aa2bc0: 13aa21a6     	<unknown>
13aa2bc4: 13aa21a6     	<unknown>
13aa2bc8: 13aa21a6     	<unknown>
13aa2bcc: 13aa21a6     	<unknown>
13aa2bd0: 13aa1f52     	<unknown>
13aa2bd4: 13aa21a6     	<unknown>
13aa2bd8: 13aa21a6     	<unknown>
13aa2bdc: 13aa1efe     	<unknown>
13aa2be0: 13aa21a6     	<unknown>
13aa2be4: 13aa20bc     	<unknown>
13aa2be8: 13aa21a6     	<unknown>
13aa2bec: 13aa21a6     	<unknown>
13aa2bf0: 13aa1f52     	<unknown>
