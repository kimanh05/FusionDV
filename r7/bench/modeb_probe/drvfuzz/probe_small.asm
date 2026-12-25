li x5, 0x80002000
li x6, 0x1234
sd x6, 8(x5)
ld x7, 8(x5)
sw x6, 20(x5)
fcvt.d.l f1, x6
fadd.d f2, f1, f1
unimp
addi x9, x7, 1
