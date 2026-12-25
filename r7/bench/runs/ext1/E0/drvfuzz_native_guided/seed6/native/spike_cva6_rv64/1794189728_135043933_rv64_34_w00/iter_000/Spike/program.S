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
li x13, 0xef2b7e16da1e67b6
li x14, 0x6d20f62582b30fb5
li x15, 0x9d6a744737dbfaed
li x16, 0x5de8c2c812c86f03
li x17, 0xcc82d08e22bf0d5a
li x18, 0x480a0a82475c10a
li x19, 0x781263d88027fa6f
li x20, 0x69351ccf5cac4451
li x8, 0x99006ac3e519614a
fmv.d.x f13, x8
li x8, 0x959b74fd20450362
fmv.d.x f14, x8
li x8, 0x6a26d55b9b5305fe
fmv.d.x f15, x8
li x8, 0x577d1c4eb6889e19
fmv.d.x f16, x8
li x8, 0x432800cc180b4838
fmv.d.x f17, x8
li x8, 0x7a847ac88b2e703b
fmv.d.x f18, x8
li x8, 0xb4a6c1425cb68974
fmv.d.x f19, x8
li x8, 0x11f4d1947618bd48
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfbfdf816e9b48fe0
sd x10, 0(x9)
li x10, 0x33403c387db777a9
sd x10, 8(x9)
li x10, 0xde40d1d3610d24d2
sd x10, 16(x9)
li x10, 0x84575aede8f27af9
sd x10, 24(x9)
li x10, 0x592dab2353edf1e9
sd x10, 32(x9)
li x10, 0xbf26923964700ccd
sd x10, 40(x9)
li x10, 0x6dd77a9aa37f5271
sd x10, 48(x9)
li x10, 0xc92d11f4a18494e9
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
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x18
fnmadd.d f15, f17, f17, f14, dyn
csrrs x13, fflags, x0
fsub.s f13, f16, f17, rne
csrrs x15, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mul x15, x15, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fli.d f16, -1.0
csrrs x20, fflags, x0
subw x20, x13, x15
mulw x17, x19, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 13(x11)
fmax.s f20, f14, f19
csrrs x13, fflags, x0
mulhu x18, x16, x17
c.addi x17, 8
fence.i
csrrwi x14, mtval, 29
li x2, 2415919057
c.ldsp x19, 0(sp)
fminm.d f19, f17, f16
csrrs x15, fflags, x0
fmv.x.d x20, f16
csrrs x15, fflags, x0
fleq.d x16, f13, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x17, 0xc
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, rup
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x19, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x16, fflags, x0
fadd.s f20, f18, f16, rne
csrrs x13, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 9(x8)
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f19, f17, f18
csrrs x19, fflags, x0
li x9, 2415919058
ld x17, 14(x9)
fcvt.d.wu f17, x19
csrrs x14, fflags, x0
fmaxm.s f20, f19, f17
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x13, x18
fdiv.s f16, f18, f16, dyn
csrrs x19, fflags, x0
li x2, 2415919054
c.swsp x17, 8(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
fminm.d f13, f20, f13
csrrs x20, fflags, x0
li x10, 2415919037
c.lw x15, 0(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rdn
csrrs x15, fflags, x0
fcvt.wu.d x14, f17, dyn
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, rne
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, 12
csrrwi x18, dscratch0, 1
li x2, 2415919064
c.sdsp x18, 16(sp)
xor x13, x18, x18
sraiw x13, x20, 19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x16
fround.s f14, f16, dyn
csrrs x18, fflags, x0
divuw x17, x18, x14
froundnx.s f19, f16, dyn
csrrs x19, fflags, x0
fence.i
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 13(x11)
csrrs x15, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x14, fflags, x0
remw x15, x17, x14
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x17
mul x14, x18, x18
csrrci x20, frm, 17
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x17, x15, x17
fmin.d f13, f13, f14
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x17
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x17, -9223372036854775802
csrrw x16, mcause, x17
c.mv x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x17, x15, x18
froundnx.d f19, f14, dyn
csrrs x13, fflags, x0
fdiv.s f15, f18, f19, dyn
csrrs x14, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x15, x13, x17
fmsub.d f18, f19, f16, f17, dyn
csrrs x16, fflags, x0
sltu x15, x15, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 12(x10)
srli x15, x14, 37
fmax.d f14, f16, f19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0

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