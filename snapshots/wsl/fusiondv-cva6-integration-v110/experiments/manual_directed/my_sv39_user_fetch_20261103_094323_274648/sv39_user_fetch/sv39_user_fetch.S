/* COV-067 FL-060 TP-033: U-mode U/X instruction fetch; exact illegal sentinel trap to M. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  csrw mie,zero
  csrw medeleg,zero
  li t0,0xe1800
  csrc mstatus,t0
  csrw satp,zero
  la t0,user_trap_handler
  csrw mtvec,t0
  csrw pmpcfg0,zero
  li t0,0x24000000
  csrw pmpaddr0,t0
  li t0,15
  csrw pmpcfg0,t0
  la s1,vm_root
  la s2,vm_l1
  la s3,vm_l0
  la s4,vm_data
  li s5,0x123456789abcdef
  sd s5,0(s4)
  li s6,0x40000000
  la t0,vm_l1
  srli t0,t0,12
  slli t0,t0,10
  ori t0,t0,1
  sd t0,8(s1)
  la t0,vm_l0
  srli t0,t0,12
  slli t0,t0,10
  ori t0,t0,1
  sd t0,0(s2)
  srli t0,s1,12
  li t1,0x8000000000000000
  or t0,t0,t1
  csrw satp,t0
  li s0,1
  li s7,0
  la t0,vm_exec
  srli t0,t0,12
  slli t0,t0,10
  ori t0,t0,0xd9
  sd t0,0(s3)
  fence rw,rw
  fence.i
  sfence.vma x0,x0
  li t0,0xe1800
  csrc mstatus,t0
  csrw mepc,s6
  mret
  j fail
.balign 4
user_trap_handler:
  csrr t0,mcause
  li t1,2
  bne t0,t1,fail
  csrr t0,mepc
  addi t1,s6,4
  bne t0,t1,fail
  csrr t0,mtval
  li t1,0xffffffff
  bne t0,t1,fail
  li t0,42
  bne s7,t0,fail
  csrw satp,zero
  sfence.vma x0,x0
  li a0,1
  j finish
fail:
  slli a0,s0,1
  ori a0,a0,1
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
.section .vmdata,"aw",@progbits
.balign 4096
vm_root: .zero 4096
vm_l1: .zero 4096
vm_l0: .zero 4096
vm_data: .zero 4096

.balign 4096
vm_exec:
  addi s7,zero,42
  .word 0xffffffff
