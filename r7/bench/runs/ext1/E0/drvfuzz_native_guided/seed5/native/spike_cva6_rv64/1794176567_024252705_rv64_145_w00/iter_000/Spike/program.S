    .section .text
    .globl  _start

_start:
    la      t0, trap_handler
    csrw    mtvec, t0

    csrr    t0, mstatus
    li      t1, 0x00003000       # set FS field to Dirty (0b11) so FP regs usable
    or      t0, t0, t1
    csrw    mstatus, t0
    csrw    fcsr, x0             # clear floating-point status

    # Relax PMP: one NAPOT entry covers the full address space to allow S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0

    j       user_code

user_code:
li x13, 0x4a69bba771442f44
li x14, 0xd9f9a1c4706e41c5
li x15, 0x226a751f0b3dee18
li x16, 0x481707ab50115e22
li x17, 0x23725d530bafbcdc
li x18, 0xa163e2dfbb40449e
li x19, 0x9169d9a506df30ae
li x20, 0x9613b46207da0d00
li x8, 0xe3841dc1cc9b8b1b
fmv.d.x f13, x8
li x8, 0xbd9eea7d4cf39aff
fmv.d.x f14, x8
li x8, 0xde8c8fcf44dcfe80
fmv.d.x f15, x8
li x8, 0xbd19d0ee433970b6
fmv.d.x f16, x8
li x8, 0xd7117899a9841dcb
fmv.d.x f17, x8
li x8, 0xe2f6b9fe160e536b
fmv.d.x f18, x8
li x8, 0x3ae02de13427b738
fmv.d.x f19, x8
li x8, 0x172d9e723a4a0a75
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9513961cb074e5f0
sd x10, 0(x9)
li x10, 0x85f277503e567fec
sd x10, 8(x9)
li x10, 0x6961abe45d61e5ca
sd x10, 16(x9)
li x10, 0x63eee794b6e83769
sd x10, 24(x9)
li x10, 0x5823a4996ed659a
sd x10, 32(x9)
li x10, 0xbd5b8731a2e77fce
sd x10, 40(x9)
li x10, 0xe18b32093719a274
sd x10, 48(x9)
li x10, 0x54d1cb5c1db0bd4c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9007773582167496124
csrrc x14, dscratch1, x15
fcvt.s.w f18, x15, rtz
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x13, fflags, x0
srliw x16, x15, 22
fence.i
fence.i
fcvt.s.wu f15, x13, rtz
csrrs x16, fflags, x0
c.srli x14, 54
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, dyn
csrrs x20, fflags, x0
remuw x14, x18, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x13, -23
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x14
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 16(x12)
csrrs x13, fflags, x0
fsgnj.d f15, f17, f14
csrrs x20, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mulhu x17, x19, x14
fli.d f16, 16.0
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 8
fence.i
fsgnjn.d f20, f17, f13
csrrs x16, fflags, x0
csrrwi x13, mtval2, 12
fence.i
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 10(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f15, f14, f13
csrrs x13, fflags, x0
xor x14, x18, x13
fsgnj.s f15, f16, f18
csrrs x17, fflags, x0
fence.i
fle.d x15, f18, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8825121484032360659 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x14, 13
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x18
csrrwi x17, mscratch, 19
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x15, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x15, x16, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x16
slliw x14, x16, 10
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 6(x8)
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x17, fflags, x0
mulhu x20, x13, x16
li x2, 2415919067
c.ldsp x20, 8(sp)
sraiw x16, x19, 18
c.lui x18, 0x14
fmaxm.s f17, f14, f17
csrrs x13, fflags, x0
li x2, 2415919068
c.sdsp x16, 0(sp)
li x2, 2415919040
c.swsp x18, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x16, x15, x19
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 3(x10)
csrrwi x17, time, 14
fdiv.s f15, f14, f15, rtz
csrrs x14, fflags, x0
fcvt.s.d f18, f16, rmm
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f20, f13, f14
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 20
fcvt.l.s x17, f14, rup
csrrs x15, fflags, x0
fence.i
fle.d x17, f17, f18
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8873973153536188909 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3645949222095385309 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x20, x17
csrrwi x17, cycle, 26
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
fli.d f19, 128.0
csrrs x18, fflags, x0
fence.i
fcvt.d.l f17, x16, rtz
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x13, 52
ori x14, x16, 733
rem x19, x17, x18
sltu x19, x15, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 62
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x20
fminm.s f17, f14, f13
csrrs x16, fflags, x0
fence.i
li x9, 2415919042
c.ld x15, 16(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 24
divw x15, x17, x14
fmaxm.s f16, f17, f20
csrrs x13, fflags, x0
li x8, 2415919033
lwu x19, 9(x8)
fnmadd.s f14, f17, f17, f16, rdn
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x18

exit:
    li      t0, 1                # report success
    la      t1, tohost
    sd      t0, 0(t1)
1:
    j       1b


.align 2
switch_to_s_mode:
    # Set up the page table: identity-map the 1GB region containing 0x80000000
    la      t0, pgtbl
    li      t1, (0x80000 << 10) | 0xCF # PPN=0x80000, full permissions
    sd      t1, 16(t0)

    # Write satp to enable paging (Sv39)
    li      t2, 8
    slli    t2, t2, 60
    srli    t1, t0, 12
    or      t2, t2, t1
    csrw    satp, t2
    sfence.vma

    # Set MPP to S-mode (1) and prepare for mret
    li      t0, ~(3 << 11)
    csrr    t1, mstatus
    and     t1, t1, t0
    li      t2, (1 << 11)
    or      t1, t1, t2
    csrw    mstatus, t1

    csrw    mepc, ra
    mret

.align 2
exit_s_mode:
    ecall                        # Trigger Environment Call (Cause 9)
    ret                          # Handler will actually adjust mepc to skip this spot


    .align  2
trap_handler:
    csrr    t0, mepc             # faulting PC
    csrr    t1, mcause           # trap cause
    csrr    t4, mtval

    # Extract the exception code
    slli    t5, t1, 1
    srli    t1, t5, 1

    # --- Added: handle requests to return to M-mode ---
    li      t3, 9                # Ecall from S-mode
    bne     t1, t3, check_page_fault
    # If it is an ecall, set MPP so mret returns to M-mode
    li      t2, 3 << 11
    csrs    mstatus, t2          # Set MPP to 3 (Machine)
    li      t2, 4                # Skip the ecall instruction
    j       update_mepc

check_page_fault:
    # --- Added: detect page faults (13 or 15) ---
    li      t3, 13
    beq     t1, t3, handle_as_normal_fault
    li      t3, 15
    beq     t1, t3, handle_as_normal_fault
    
    # If it's neither a page fault nor an ecall, fall back to the original logic
    j       original_logic

handle_as_normal_fault:
    # Page faults still need instruction-length decoding and skipping; reuse the original logic
    j       original_logic

original_logic:
    # Original logic: decode instruction length
    li      t2, 2                
    li      t3, 2                
    beq     t1, t3, illegal_len
    li      t3, 1                
    beq     t1, t3, instr_fault_len
    li      t3, 12               
    beq     t1, t3, instr_fault_len

    lhu     t4, 0(t0)
    j       decode_length

other_len:
    lhu     t4, 0(t0)
    j       decode_length

illegal_len:
    beqz    t4, other_len
    j       decode_length
    
instr_fault_len:
    li      t2, 4
    j       update_mepc

decode_length:
    andi    t4, t4, 3
    li      t3, 3
    bne     t4, t3, compressed_len
    li      t2, 4
    j       update_mepc

compressed_len:
    li      t2, 2

update_mepc:
    add     t0, t0, t2
    csrw    mepc, t0
    csrw    mcause, x0
    csrw    mtval, x0
    mret

    .section .data
    .balign 4096
pgtbl:
    .zero 4096
    

    .section .tohost,"aw",@progbits
    .align  6
    .globl  tohost
    .globl  fromhost
tohost:
    .dword  0
fromhost:
    .dword  0