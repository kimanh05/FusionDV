/* Post-E0 legal C immediate/register crosses, independent of E0 frozen inputs. */
.section .text.init,"ax",@progbits
.option norelax
.option norvc
.globl _start
_start:
  la t0,fail
  csrw mtvec,t0
  la sp,scratch
  mv s1,sp
.option rvc
  c.addi16sp sp,-512
  c.addi16sp sp,496
  c.addi16sp sp,16
.option norvc
  bne sp,s1,fail
.option rvc
  c.addi4spn s0,sp,4
  c.addi4spn s0,sp,1020
  c.li s0,-32
  c.li s0,31
  c.addi s0,-32
  c.addiw s0,-32
  c.andi s0,-32
  c.lui s0,0xfffe0
  c.slli s0,63
  c.srli s0,63
  c.srai s0,63
.option norvc
  la t0,scratch
  mv sp,t0
  mv s0,t0
  li s1,0x1234
.option rvc
  c.sd s1,0(s0)
  c.ld a0,0(s0)
  c.sw s1,8(s0)
  c.lw a1,8(s0)
  c.sdsp s1,16(sp)
  c.ldsp a2,16(sp)
  c.swsp s1,24(sp)
  c.lwsp a3,24(sp)
.option norvc
  bne a0,s1,fail
  bne a1,s1,fail
  bne a2,s1,fail
  bne a3,s1,fail
  li a0,1
  j finish
fail: li a0,3
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
.section .data,"aw",@progbits
.balign 1024
.zero 512
scratch: .zero 2048
.section .tohost,"aw",@progbits
.balign 64
.globl tohost
tohost: .dword 0
.balign 64
.globl fromhost
fromhost: .dword 0
