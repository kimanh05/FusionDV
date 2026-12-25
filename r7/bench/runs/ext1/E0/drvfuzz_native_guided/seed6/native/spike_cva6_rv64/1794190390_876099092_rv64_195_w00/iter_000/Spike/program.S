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
li x13, 0xf7c564c6e24f77c
li x14, 0x77d6d4a90f1c1aa6
li x15, 0xb11ba263ad6d4b2a
li x16, 0x5366c8061d8e4bb4
li x17, 0x865e500a3c08d4a3
li x18, 0xfa99ea4b40a11e2e
li x19, 0xe23eb53eecbe3f34
li x20, 0x941dcf034e9b3afa
li x8, 0xe2d7d2753d1dc92c
fmv.d.x f13, x8
li x8, 0x93924b2b2e989a54
fmv.d.x f14, x8
li x8, 0x9d56fd0f4db6064a
fmv.d.x f15, x8
li x8, 0xba2adfa3f8c3f99e
fmv.d.x f16, x8
li x8, 0x3f7cb86510991f2b
fmv.d.x f17, x8
li x8, 0xa52d2c05b3a14b86
fmv.d.x f18, x8
li x8, 0xa9b06281e53f92c1
fmv.d.x f19, x8
li x8, 0x7e858f7651389950
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5688876a6bc052d2
sd x10, 0(x9)
li x10, 0x508e6d3eb835312c
sd x10, 8(x9)
li x10, 0xfddc9b044f779334
sd x10, 16(x9)
li x10, 0x514c15ed281cf9de
sd x10, 24(x9)
li x10, 0x9585192aaea77927
sd x10, 32(x9)
li x10, 0x4d1a32748f6bb048
sd x10, 40(x9)
li x10, 0x1c45c782a458e501
sd x10, 48(x9)
li x10, 0xbf4b764187f80c70
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 7(x9)
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x17, x15
fsub.d f17, f20, f13, rmm
csrrs x17, fflags, x0
fcvt.d.w f13, x19
csrrs x17, fflags, x0
fmadd.d f20, f14, f17, f20, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f16, f14, f16, f18, dyn
csrrs x18, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 5(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.d f14, f18, rmm
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
remuw x16, x20, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x16, 982
rem x17, x20, x17
fli.d f14, 0.4375
csrrs x18, fflags, x0
fence.i
fmadd.s f19, f20, f17, f16, rup
csrrs x20, fflags, x0
fence.i
li x8, 2415919035
sw x15, 6(x8)
fcvt.w.d x14, f13, dyn
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rtz
csrrs x14, fflags, x0
fcvt.d.wu f13, x18
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 452912680644800302 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 7651351264409497360 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x19, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 12(x10)
c.sub x14, x15
fcvt.s.w f14, x19, dyn
csrrs x18, fflags, x0
c.add x18, x20
remw x17, x17, x18
srlw x17, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, dyn
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x19
c.or x13, x13
fence.i
or x18, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -27
froundnx.s f19, f14, dyn
csrrs x18, fflags, x0
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x20, x20
fli.d f18, 65536.0
csrrs x14, fflags, x0
divu x16, x15, x16
fminm.d f13, f20, f17
csrrs x13, fflags, x0
li x16, -5383692486128004294
csrrw x19, instret, x16
li x2, 2415919041
c.ldsp x14, 16(sp)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.slli x16, 53
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 7(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f20, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
rem x19, x20, x20
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 16(x11)
fli.s f13, 0.375
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
addi x20, x20, -1280
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 9
csrrw x20, fflags, x17
fence.i
fltq.s x15, f16, f17
csrrs x14, fflags, x0
fcvt.s.wu f20, x17, dyn
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x14, x19
fli.s f17, 0.5
csrrs x16, fflags, x0
fltq.s x19, f17, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x17, x19, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x14
fcvt.wu.s x14, f20, dyn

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