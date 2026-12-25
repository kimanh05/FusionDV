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
li x13, 0x5b5981e4817f539d
li x14, 0x3c91287c6f62fc19
li x15, 0xe3300bcb63f0f55e
li x16, 0xe187e819a40b656b
li x17, 0x634e819e329e2214
li x18, 0xa0bae3f1e623dacf
li x19, 0x4a650883f581e768
li x20, 0x7b053e1874ef985a
li x8, 0x8a53561d24ce7d3f
fmv.d.x f13, x8
li x8, 0x43048b3082bb5adb
fmv.d.x f14, x8
li x8, 0x575cb6bd2888c0fb
fmv.d.x f15, x8
li x8, 0xef423644fd6ef9fd
fmv.d.x f16, x8
li x8, 0x17c45993e6e7e211
fmv.d.x f17, x8
li x8, 0x12450fd52aca2533
fmv.d.x f18, x8
li x8, 0xa1f40347c9749243
fmv.d.x f19, x8
li x8, 0xe0843f252cb7e400
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x64c68e306cbcd485
sd x10, 0(x9)
li x10, 0x6ca03ac2939c7ec7
sd x10, 8(x9)
li x10, 0x53b53b710e15310c
sd x10, 16(x9)
li x10, 0xbece1948391e5d64
sd x10, 24(x9)
li x10, 0xdfb44051c7471b67
sd x10, 32(x9)
li x10, 0x50ee92fc58cbdea4
sd x10, 40(x9)
li x10, 0x11c5fe220d474307
sd x10, 48(x9)
li x10, 0x22c6dafef4cddaf3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
c.or x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f20, f13, f18
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f17, f19, f17, f19, rne
csrrs x14, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x15, x19, -1829
li x8, 2415919060
c.sd x15, 16(x8)
fmadd.d f15, f19, f20, f13, rtz
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x17
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 1(x12)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f20, 0x1.0p-15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x14, x20, x18
csrrwi x16, mtval2, 7
fsgnjn.d f18, f19, f18
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x15, f16, f15
csrrs x20, fflags, x0
fminm.s f15, f19, f15
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x19
fcvt.lu.d x15, f13, rne
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
rem x14, x16, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x15
c.addiw x13, -13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f17, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.lui x20, 0x17
li x12, 2415919057
sh x19, 16(x12)
fround.s f15, f15, rdn
csrrs x20, fflags, x0
c.mv x15, x15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
subw x20, x17, x18
fdiv.d f19, f14, f15, rdn
csrrs x14, fflags, x0
fmsub.s f15, f17, f15, f16, rup
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, 14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x14
fleq.s x14, f19, f16
csrrs x16, fflags, x0
c.slli x16, 55
li x19, 6449566108120168690
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x15, mscratch, x19
srl x16, x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x14, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x16, x19, x16
fcvt.wu.s x15, f13, dyn
csrrs x13, fflags, x0
fle.d x17, f14, f18
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x19, fflags, x0
fcvt.w.d x15, f14, dyn
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x17, x13, x16
c.lui x13, 0xfffe3
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 6(x10)
fmax.d f17, f14, f20
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 8(x10)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919041
lbu x19, 1(x9)
c.li x16, 10
li x11, 2415919045
lhu x16, 13(x11)
sltu x20, x13, x16
fsgnj.s f16, f18, f18
csrrs x16, fflags, x0
li x2, 2415919058
c.swsp x14, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 28
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
remuw x18, x15, x14
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x12)
fmaxm.s f18, f14, f15
csrrs x20, fflags, x0
fsgnjx.s f19, f19, f13
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -6
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
divuw x13, x18, x14
c.addi x19, 2
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x17, x14, x20
slli x18, x18, 9
li x11, 2415919050
sw x19, 14(x11)
slt x20, x20, x14
li x10, 2415919056
fld f16, 7(x10)
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x18, 537
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 1(x12)
froundnx.d f16, f14, rup
csrrs x16, fflags, x0
li x16, -7192148992330977217
csrrs x16, mtval, x16
fcvt.lu.s x19, f18, rup
csrrs x13, fflags, x0
csrrsi x17, dscratch1, 14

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