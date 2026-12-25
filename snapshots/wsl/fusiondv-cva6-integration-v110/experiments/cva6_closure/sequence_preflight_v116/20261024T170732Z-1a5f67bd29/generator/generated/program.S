.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x15, h0_start
jalr x0, x15, 0
h0_start:
                  li x22, 0x4112d
                  csrw 0x301, x22
kernel_sp:        
                  la x28, kernel_stack_end

trap_vec_init:    
                  la x22, mtvec_handler
                  ori x22, x22, 0
                  csrw 0x305, x22 # MTVEC

mepc_setup:       
                  la x22, init
                  csrw 0x341, x22

init_machine_mode:
                  li x22, 0xa00001c00
                  csrw 0x300, x22 # MSTATUS
                  li x22, 0x0
                  csrw 0x304, x22 # MIE
                  mret
init:             
                  li x0, 0xf74d73d9
                  li x1, 0xfc5debe4
                  li x2, 0xa
                  li x3, 0x80000000
                  li x4, 0x8
                  li x5, 0xfb6ad476
                  li x6, 0x2
                  li x7, 0x7ad74221
                  li x8, 0xa
                  li x9, 0x68b073d1
                  li x10, 0x2
                  li x11, 0x8
                  li x12, 0xf635472d
                  li x13, 0x0
                  li x14, 0x0
                  li x15, 0x41af5575
                  li x16, 0xfefa92a9
                  li x17, 0x80000000
                  li x18, 0xd
                  li x19, 0x0
                  li x20, 0xf5481307
                  li x21, 0x299e45c4
                  li x22, 0x0
                  li x23, 0x80000000
                  li x24, 0x73134438
                  li x25, 0xf
                  li x27, 0xf6d24495
                  li x29, 0x80000000
                  li x30, 0x0
                  li x31, 0xa5757a7
                  la x26, user_stack_end
main:             lui         tp, 573852
                  sltu        t1, s3, a6
                  srlw        s5, s5, s8
                  divw        zero, a7, zero
                  sltiu       s4, a6, 867
                  blt         t6, s6, 15f
                  blt         t1, t5, 18f
                  addw        a2, s8, s11
                  srai        s11, s6, 33
                  srlw        s1, s0, a0
                  srl         zero, s4, a0
                  c.sub       a3, a3
                  slli        ra, a7, 25
                  sltu        zero, t1, a3
                  srli        zero, t4, 7
15:               srlw        s8, t4, a0
                  nop
                  sltiu       s7, ra, -1140
18:               blt         s10, t0, 19f
19:               srliw       a0, gp, 30
                  c.addiw     s9, -1
                  div         s1, ra, a2
                  c.nop
                  mulhu       t2, t0, t2
                  c.srli      a3, 19
                  c.bnez      a2, 38f
                  mulhu       t2, zero, sp
                  sltu        s5, t4, a5
                  mul         zero, s3, a6
                  c.or        a3, a3
                  sraw        t4, tp, s1
                  sub         t6, s7, a4
                  sltu        s0, s0, t1
                  mulh        t5, s4, sp
                  sra         a6, s0, t5
                  srlw        s11, a0, t6
                  and         ra, a7, s0
                  ori         s11, s0, 872
38:               addw        a1, tp, s8
                  addw        ra, s3, s1
                  addi        t5, gp, -1640
                  remuw       gp, t6, gp
                  and         s11, s7, s0
                  mulhu       a6, s2, t4
                  sltu        a0, s9, a5
                  c.and       a2, a3
                  div         s4, t2, t5
                  c.srli      a3, 7
                  slliw       s11, a5, 29
                  addi        gp, a0, -571
                  c.sub       a3, a1
                  subw        t0, s4, a2
                  c.addi4spn  a3, sp, 480
                  c.slli      a6, 9
                  addi        s6, s7, 135
                  addi        t5, s7, -394
                  beq         t1, s6, 57f
57:               c.addi      s11, 14
                  divuw       gp, a4, s4
                  c.and       a3, a3
                  slt         s2, s0, s3
                  bge         s0, a6, 77f
                  or          t2, a4, a5
                  sltiu       s8, s0, 1594
                  sltu        a2, t5, a2
                  div         a1, a4, s5
                  remw        s7, s11, ra
                  c.nop
                  c.lui       s9, 5
                  or          a1, a4, s9
                  mulhu       t6, a3, s11
                  slli        zero, sp, 53
                  c.addi      s4, -1
                  sllw        t0, s0, ra
                  divuw       t4, s7, s0
                  sltiu       a2, a2, 134
                  sraw        a0, zero, a5
77:               c.andi      s0, -1
                  bgeu        t6, t2, 94f
                  srli        zero, s5, 48
                  c.slli      a0, 1
                  sraw        tp, s10, s0
                  xor         sp, s6, t3
                  div         a1, a7, t5
                  sltu        s5, s0, tp
                  sub         s0, t3, a0
                  xor         a2, s6, s4
                  bge         a3, s7, 105f
                  remuw       s5, s4, s9
                  and         s8, a4, t3
                  c.addw      a3, a3
                  slli        a0, s1, 9
                  ori         s8, t1, -1764
                  auipc       a2, 483206
94:               andi        s8, s11, -2002
                  mulhu       tp, s10, s5
                  sll         t2, t0, sp
                  c.xor       a3, a3
                  c.srai      a3, 1
                  c.xor       a3, a4
                  srli        a3, s2, 20
                  nop
                  or          zero, s6, a1
                  c.mv        a0, t4
                  sub         t2, t0, a0
105:              xori        a6, t5, 627
                  remuw       gp, s0, a0
                  c.sub       s0, a3
                  mulh        s8, s11, s9
                  addi        s5, s0, -1852
                  mulhsu      t4, s0, t5
                  xor         a3, a6, t1
                  sllw        ra, tp, a6
                  srl         zero, t2, tp
                  c.add       ra, t4
                  c.andi      a3, -1
                  slti        t4, s6, 727
                  addw        s1, a7, t2
                  divu        s3, s1, a0
                  mulhsu      s4, s8, s11
                  c.sub       a3, a3
                  bge         ra, gp, 130f
                  bltu        s0, s1, 123f
123:              c.addw      a3, a0
                  c.or        a0, a5
                  lui         zero, 318729
                  remw        t5, zero, s0
                  c.addi16sp  sp, -16
                  slli        t4, t6, 18
                  lui         s1, 494906
130:              c.xor       a3, a3
                  la x15, test_done
                  jalr x0, x15, 0
test_done:        
                  li gp, 1
                  ecall
write_tohost:     
                  sw gp, tohost, t5

_exit:            
                  j write_tohost

instr_end:        
                  nop

.section .data
.align 6; .global tohost; tohost: .dword 0;
.align 6; .global fromhost; fromhost: .dword 0;
.section .user_stack,"aw",@progbits;
.align 12
user_stack_start:
.rept 4999
.8byte 0x0
.endr
user_stack_end:
.8byte 0x0
.align 12
kernel_instr_start:
.text
.align 12
mtvec_handler:    
                  csrrw x26, 0x340, x26
                  add x26, x28, zero
                  1: addi x26, x26, -248
                  sd x1, 8(x26)
                  sd x2, 16(x26)
                  sd x3, 24(x26)
                  sd x4, 32(x26)
                  sd x5, 40(x26)
                  sd x6, 48(x26)
                  sd x7, 56(x26)
                  sd x8, 64(x26)
                  sd x9, 72(x26)
                  sd x10, 80(x26)
                  sd x11, 88(x26)
                  sd x12, 96(x26)
                  sd x13, 104(x26)
                  sd x14, 112(x26)
                  sd x15, 120(x26)
                  sd x16, 128(x26)
                  sd x17, 136(x26)
                  sd x18, 144(x26)
                  sd x19, 152(x26)
                  sd x20, 160(x26)
                  sd x21, 168(x26)
                  sd x22, 176(x26)
                  sd x23, 184(x26)
                  sd x24, 192(x26)
                  sd x25, 200(x26)
                  sd x26, 208(x26)
                  sd x27, 216(x26)
                  sd x28, 224(x26)
                  sd x29, 232(x26)
                  sd x30, 240(x26)
                  sd x31, 248(x26)
                  csrr x22, 0x300 # MSTATUS
                  csrr x22, 0x342 # MCAUSE
                  srli x22, x22, 63
                  bne x22, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x22, 0x341 # MEPC
                  csrr x22, 0x342 # MCAUSE
                  li x31, 0xb # ECALL_MMODE
                  beq x22, x31, ecall_handler
                  li x31, 0x2 # ILLEGAL_INSTRUCTION
                  beq x22, x31, illegal_instr_handler
                  csrr x31, 0x343 # MTVAL
                  1: la x15, test_done
                  jalr x1, x15, 0

ecall_handler:    
                  la x22, _start
                  sd x0, 0(x22)
                  sd x1, 8(x22)
                  sd x2, 16(x22)
                  sd x3, 24(x22)
                  sd x4, 32(x22)
                  sd x5, 40(x22)
                  sd x6, 48(x22)
                  sd x7, 56(x22)
                  sd x8, 64(x22)
                  sd x9, 72(x22)
                  sd x10, 80(x22)
                  sd x11, 88(x22)
                  sd x12, 96(x22)
                  sd x13, 104(x22)
                  sd x14, 112(x22)
                  sd x15, 120(x22)
                  sd x16, 128(x22)
                  sd x17, 136(x22)
                  sd x18, 144(x22)
                  sd x19, 152(x22)
                  sd x20, 160(x22)
                  sd x21, 168(x22)
                  sd x22, 176(x22)
                  sd x23, 184(x22)
                  sd x24, 192(x22)
                  sd x25, 200(x22)
                  sd x26, 208(x22)
                  sd x27, 216(x22)
                  sd x28, 224(x22)
                  sd x29, 232(x22)
                  sd x30, 240(x22)
                  sd x31, 248(x22)
                  la x15, write_tohost
                  jalr x0, x15, 0

illegal_instr_handler:
                  csrr  x22, 0x341
                  addi  x22, x22, 4
                  csrw  0x341, x22
                  ld x1, 8(x26)
                  ld x2, 16(x26)
                  ld x3, 24(x26)
                  ld x4, 32(x26)
                  ld x5, 40(x26)
                  ld x6, 48(x26)
                  ld x7, 56(x26)
                  ld x8, 64(x26)
                  ld x9, 72(x26)
                  ld x10, 80(x26)
                  ld x11, 88(x26)
                  ld x12, 96(x26)
                  ld x13, 104(x26)
                  ld x14, 112(x26)
                  ld x15, 120(x26)
                  ld x16, 128(x26)
                  ld x17, 136(x26)
                  ld x18, 144(x26)
                  ld x19, 152(x26)
                  ld x20, 160(x26)
                  ld x21, 168(x26)
                  ld x22, 176(x26)
                  ld x23, 184(x26)
                  ld x24, 192(x26)
                  ld x25, 200(x26)
                  ld x26, 208(x26)
                  ld x27, 216(x26)
                  ld x28, 224(x26)
                  ld x29, 232(x26)
                  ld x30, 240(x26)
                  ld x31, 248(x26)
                  addi x26, x26, 248
                  add x28, x26, zero
                  csrrw x26, 0x340, x26
                  mret

pt_fault_handler: 

.align 12
mmode_intr_handler:
                  csrr  x22, 0x300 # MSTATUS;
                  csrr  x22, 0x304 # MIE;
                  csrr  x22, 0x344 # MIP;
                  csrrc x22, 0x344, x22 # MIP;
                  ld x1, 8(x26)
                  ld x2, 16(x26)
                  ld x3, 24(x26)
                  ld x4, 32(x26)
                  ld x5, 40(x26)
                  ld x6, 48(x26)
                  ld x7, 56(x26)
                  ld x8, 64(x26)
                  ld x9, 72(x26)
                  ld x10, 80(x26)
                  ld x11, 88(x26)
                  ld x12, 96(x26)
                  ld x13, 104(x26)
                  ld x14, 112(x26)
                  ld x15, 120(x26)
                  ld x16, 128(x26)
                  ld x17, 136(x26)
                  ld x18, 144(x26)
                  ld x19, 152(x26)
                  ld x20, 160(x26)
                  ld x21, 168(x26)
                  ld x22, 176(x26)
                  ld x23, 184(x26)
                  ld x24, 192(x26)
                  ld x25, 200(x26)
                  ld x26, 208(x26)
                  ld x27, 216(x26)
                  ld x28, 224(x26)
                  ld x29, 232(x26)
                  ld x30, 240(x26)
                  ld x31, 248(x26)
                  addi x26, x26, 248
                  add x28, x26, zero
                  csrrw x26, 0x340, x26
                  mret;

kernel_instr_end: nop
.align 12
kernel_data_start:
.section .kernel_stack,"aw",@progbits;
.align 12
kernel_stack_start:
.rept 4999
.8byte 0x0
.endr
kernel_stack_end:
.8byte 0x0
