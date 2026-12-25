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
li x13, 0x6f6a69b7c2917b82
li x14, 0x6591801b96f57390
li x15, 0x933ee5474c0599ad
li x16, 0x73f011a076b9e260
li x17, 0xa2078eb743d563c7
li x18, 0xfdbf61d737255c2e
li x19, 0x3fcb71b5767eb15e
li x20, 0xed84c527e08bde86
li x8, 0x3a0951c0f8a52133
fmv.d.x f13, x8
li x8, 0xfb6c3cda7981cbf1
fmv.d.x f14, x8
li x8, 0x9518419fa0fcd736
fmv.d.x f15, x8
li x8, 0x6fed34211a2308d5
fmv.d.x f16, x8
li x8, 0x57718b806b875f3d
fmv.d.x f17, x8
li x8, 0xd24b923cb3689ddd
fmv.d.x f18, x8
li x8, 0xc6953d72a06de2e2
fmv.d.x f19, x8
li x8, 0x8875f3b17efd6091
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3169a13a938ebe5d
sd x10, 0(x9)
li x10, 0x561677d1989fe2ad
sd x10, 8(x9)
li x10, 0xec98c31baa3b8237
sd x10, 16(x9)
li x10, 0xd0f7fd7bb3c15fcf
sd x10, 24(x9)
li x10, 0xe8c3bce44bce5c12
sd x10, 32(x9)
li x10, 0x56784ab943d9ede8
sd x10, 40(x9)
li x10, 0x2c6500e26eb48ebd
sd x10, 48(x9)
li x10, 0xb10d9840d969ed2b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, dyn
csrrs x15, fflags, x0
fltq.d x18, f19, f20
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x18
mulw x18, x19, x20
c.or x13, x13
c.sub x15, x15
mulh x16, x17, x14
slliw x18, x13, 10
froundnx.d f19, f14, rmm
csrrs x20, fflags, x0
li x13, -7595935210240494095
csrrw x14, mscratch, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x19, 22
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x11)
fsgnjn.d f13, f15, f16
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rmm
csrrs x13, fflags, x0
fnmsub.s f19, f15, f15, f13, dyn
csrrs x18, fflags, x0
fence.i
fence.i
fcvt.s.w f15, x14, rne
csrrs x20, fflags, x0
c.srai x13, 39
fmin.s f19, f13, f13
csrrs x15, fflags, x0
fcvt.s.wu f18, x20, rtz
csrrs x15, fflags, x0
fence.i
li x9, 2415919064
c.sd x15, 16(x9)
fence.i
fleq.d x16, f14, f17
csrrs x18, fflags, x0
fli.d f15, 8.0
csrrs x14, fflags, x0
fround.d f20, f20, rmm
csrrs x16, fflags, x0
srai x15, x20, 51
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f16, f14, f15
csrrs x17, fflags, x0
remu x17, x19, x13
fence.i
feq.s x18, f16, f17
csrrs x15, fflags, x0
fltq.s x18, f19, f15
csrrs x17, fflags, x0
fadd.d f18, f17, f19, rmm
csrrs x13, fflags, x0
fence.i
fence.i
mul x13, x13, x16
or x19, x19, x20
fcvt.d.s f13, f20
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x17, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x20
fsgnj.s f20, f16, f18
csrrs x15, fflags, x0
fleq.d x16, f17, f14
csrrs x20, fflags, x0
c.nop
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x20
fdiv.d f15, f15, f18, rup
csrrs x13, fflags, x0
fleq.d x15, f13, f15
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -11
fmaxm.d f14, f17, f20
csrrs x18, fflags, x0
fmsub.s f15, f16, f14, f20, dyn
csrrs x13, fflags, x0
c.addi x17, -22
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 13(x11)
csrrs x18, fflags, x0
fmsub.d f18, f13, f18, f13, dyn
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
csrrsi x16, mtval, 1
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x18
mulhu x13, x13, x20
remuw x15, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
addiw x18, x15, 2009
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
csrrsi x20, dscratch1, 6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsgnjn.s f13, f14, f19
csrrs x16, fflags, x0
c.mv x20, x15
xori x16, x17, -1476
fdiv.s f20, f15, f15, rdn
csrrs x14, fflags, x0
fence.tso
fli.s f14, -1.0
csrrs x15, fflags, x0
li x11, 2415919070
c.lw x13, 8(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 24
remw x20, x13, x16
c.ebreak
fnmsub.s f19, f16, f14, f15, rup
csrrs x19, fflags, x0
li x16, 13
csrrw x16, fflags, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
srli x13, x15, 2
fminm.d f14, f15, f17
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x9)
sltu x15, x13, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.s f16, f18, dyn
csrrs x17, fflags, x0
fence.i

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