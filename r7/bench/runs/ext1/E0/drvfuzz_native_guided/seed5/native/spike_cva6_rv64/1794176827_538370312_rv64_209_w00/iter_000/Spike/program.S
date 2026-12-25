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
li x13, 0x77409240763d2ed1
li x14, 0xca611b496d5e5ac9
li x15, 0x8f755419bbc5a356
li x16, 0xf3c00a11507e7daa
li x17, 0xb42eb9e787eb7645
li x18, 0x54cb138771b265a6
li x19, 0x54958468a6849b65
li x20, 0x72aff9bbb6e8d3f3
li x8, 0xcdc5604e4938c38d
fmv.d.x f13, x8
li x8, 0x93f56c30badc7511
fmv.d.x f14, x8
li x8, 0x8e893f0b08b60329
fmv.d.x f15, x8
li x8, 0xbee34abcbb312a3c
fmv.d.x f16, x8
li x8, 0xdc1e239d1bd1e33a
fmv.d.x f17, x8
li x8, 0xd3520cc3dab27dfe
fmv.d.x f18, x8
li x8, 0x246623e4d7270a3f
fmv.d.x f19, x8
li x8, 0x60dcb12472e95caf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa51f73390673d3d3
sd x10, 0(x9)
li x10, 0x17685c446d605527
sd x10, 8(x9)
li x10, 0xf8fdff51dbe8c9cc
sd x10, 16(x9)
li x10, 0x500bf343e512a4dd
sd x10, 24(x9)
li x10, 0x7958ab9a46a20a47
sd x10, 32(x9)
li x10, 0x25915389748bc505
sd x10, 40(x9)
li x10, 0x32419f1d56ca86f2
sd x10, 48(x9)
li x10, 0xe9b1128cede2cc24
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.d f19, f19, f14
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x16
c.ebreak
fmv.w.x f20, x14
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsub.s f18, f19, f19, rne
csrrs x13, fflags, x0
fence.i
sll x14, x16, x13
c.addi16sp sp, 16
srai x19, x13, 33
fli.s f16, 0.3125
csrrs x18, fflags, x0
mulh x19, x19, x13
fence.i
csrrci x18, fflags, 16
fmsub.d f19, f17, f16, f20, dyn
csrrs x17, fflags, x0
fmv.w.x f15, x19
csrrs x14, fflags, x0
fltq.d x15, f14, f14
csrrs x20, fflags, x0
sllw x14, x17, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x15
c.addi16sp sp, 16
div x14, x15, x16
mulhsu x14, x17, x15
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x10)
fcvt.wu.d x18, f13, rup
csrrs x14, fflags, x0
fminm.d f16, f18, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fli.s f13, 0.375
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919051
sh x20, 11(x12)
c.li x14, 23
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x15, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, dyn
csrrs x14, fflags, x0
sll x16, x14, x13
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x14
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x20
c.and x15, x15
c.srai x13, 59
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f18, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
c.ebreak
li x11, 2415919051
sb x18, 5(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f18, f15, f18, f18, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x18, 0xf
lui x15, 770048
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x18
fminm.d f16, f19, f18
csrrs x17, fflags, x0
fcvt.w.s x14, f13, rtz
csrrs x14, fflags, x0
fmax.d f19, f18, f18
csrrs x17, fflags, x0
fence.i
fsgnjx.d f17, f17, f14
csrrs x13, fflags, x0
li x17, -4124280284083994368
csrrc x14, time, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3901250458 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2446528019 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x16, x20
fsub.d f16, f19, f17, rdn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x13, f20
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
c.addw x13, x15
fsgnj.s f18, f15, f20
csrrs x18, fflags, x0
fli.d f20, 16.0
csrrs x15, fflags, x0
fcvt.wu.s x15, f13, dyn
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x17
li x16, -2046247055655142189
csrrs x19, mscratch, x16
li x8, 2415919042
ld x13, 12(x8)
fli.d f19, 0x1.0p-16
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 4
li x14, -1 # SDModel boundary_value: integer boundary operand
add x20, x14, x20
fcvt.s.d f15, f17, dyn
csrrs x20, fflags, x0
fence.i
fmaxm.s f16, f19, f14
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
sll x15, x17, x18
li x2, 2415919061
c.swsp x18, 4(sp)
li x9, 2415919040
fld f20, 10(x9)
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f19, f20, rtz # Post data-sensitive cleanup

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