.option norvc
.option norelax
.section .text.init,"ax",@progbits
.globl _start
_start:
# case 1: div normal
li gp, 1
li t0, 100
li t1, 7
div t2, t0, t1
li t3, 14
bne t2,t3,fail
# case 2: div zero
li gp, 2
li t0, -15
li t1, 0
div t2, t0, t1
li t3, -1
bne t2,t3,fail
# case 3: divu normal
li gp, 3
li t0, 100
li t1, 7
divu t2, t0, t1
li t3, 14
bne t2,t3,fail
# case 4: divu zero
li gp, 4
li t0, -15
li t1, 0
divu t2, t0, t1
li t3, -1
bne t2,t3,fail
# case 5: rem normal
li gp, 5
li t0, 100
li t1, 7
rem t2, t0, t1
li t3, 2
bne t2,t3,fail
# case 6: rem zero
li gp, 6
li t0, -15
li t1, 0
rem t2, t0, t1
li t3, -15
bne t2,t3,fail
# case 7: remu normal
li gp, 7
li t0, 100
li t1, 7
remu t2, t0, t1
li t3, 2
bne t2,t3,fail
# case 8: remu zero
li gp, 8
li t0, -15
li t1, 0
remu t2, t0, t1
li t3, -15
bne t2,t3,fail
# case 9: divw normal
li gp, 9
li t0, 100
li t1, 7
divw t2, t0, t1
li t3, 14
bne t2,t3,fail
# case 10: divw zero
li gp, 10
li t0, -15
li t1, 0
divw t2, t0, t1
li t3, -1
bne t2,t3,fail
# case 11: divuw normal
li gp, 11
li t0, 100
li t1, 7
divuw t2, t0, t1
li t3, 14
bne t2,t3,fail
# case 12: divuw zero
li gp, 12
li t0, -15
li t1, 0
divuw t2, t0, t1
li t3, -1
bne t2,t3,fail
# case 13: remw normal
li gp, 13
li t0, 100
li t1, 7
remw t2, t0, t1
li t3, 2
bne t2,t3,fail
# case 14: remw zero
li gp, 14
li t0, -15
li t1, 0
remw t2, t0, t1
li t3, -15
bne t2,t3,fail
# case 15: remuw normal
li gp, 15
li t0, 100
li t1, 7
remuw t2, t0, t1
li t3, 2
bne t2,t3,fail
# case 16: remuw zero
li gp, 16
li t0, -15
li t1, 0
remuw t2, t0, t1
li t3, -15
bne t2,t3,fail
# case 17: div overflow
li gp, 17
li t0, -9223372036854775808
li t1, -1
div t2, t0, t1
li t3, -9223372036854775808
bne t2,t3,fail
# case 18: rem overflow
li gp, 18
li t0, -9223372036854775808
li t1, -1
rem t2, t0, t1
li t3, 0
bne t2,t3,fail
# case 19: divw overflow
li gp, 19
li t0, -2147483648
li t1, -1
divw t2, t0, t1
li t3, -2147483648
bne t2,t3,fail
# case 20: remw overflow
li gp, 20
li t0, -2147483648
li t1, -1
remw t2, t0, t1
li t3, 0
bne t2,t3,fail
# case 21: divw w_low32_zero
li gp, 21
li t0, 1311768467015204865
li t1, 1311768464867721216
divw t2, t0, t1
li t3, -1
bne t2,t3,fail
# case 22: divuw w_low32_zero
li gp, 22
li t0, 1311768467015204865
li t1, 1311768464867721216
divuw t2, t0, t1
li t3, -1
bne t2,t3,fail
# case 23: remw w_low32_zero
li gp, 23
li t0, 1311768467015204865
li t1, 1311768464867721216
remw t2, t0, t1
li t3, -2147483647
bne t2,t3,fail
# case 24: remuw w_low32_zero
li gp, 24
li t0, 1311768467015204865
li t1, 1311768464867721216
remuw t2, t0, t1
li t3, -2147483647
bne t2,t3,fail
# case 25: divw w_low32_overflow
li gp, 25
li t0, 1311768467015204864
li t1, 1311768469162688511
divw t2, t0, t1
li t3, -2147483648
bne t2,t3,fail
# case 26: remw w_low32_overflow
li gp, 26
li t0, 1311768467015204864
li t1, 1311768469162688511
remw t2, t0, t1
li t3, 0
bne t2,t3,fail
li gp,0
la t0,tohost
li t1,1
sd t1,0(t0)
1: j 1b
fail:
slli gp,gp,1
ori gp,gp,1
la t0,tohost
sd gp,0(t0)
2: j 2b
.section .tohost,"aw",@progbits
.balign 64
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
