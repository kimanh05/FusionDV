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
li x13, 0xab73cfc3f960a009
li x14, 0x7ca0d8734d13a49a
li x15, 0xe566f50a71905c2f
li x16, 0x6d773aaea5086a9d
li x17, 0x848e2824e2a1f3d9
li x18, 0x595a81ed9f3590c4
li x19, 0x1901221923604205
li x20, 0xcc5b333df4f97d95
li x8, 0xac6b034d47bb48e0
fmv.d.x f13, x8
li x8, 0xbc376647b491d7cc
fmv.d.x f14, x8
li x8, 0x71433dd1ba627cdb
fmv.d.x f15, x8
li x8, 0x379a38b799b23255
fmv.d.x f16, x8
li x8, 0x4a4a7e0e6221c140
fmv.d.x f17, x8
li x8, 0x27fb2f60bc1d130b
fmv.d.x f18, x8
li x8, 0x4da661062bfb419b
fmv.d.x f19, x8
li x8, 0x29b7549a4d22837a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x127c13c87f473adf
sd x10, 0(x9)
li x10, 0x13dbcedd30f3bb5a
sd x10, 8(x9)
li x10, 0xa8fb4f6079d3069c
sd x10, 16(x9)
li x10, 0xb516639fc71ab65a
sd x10, 24(x9)
li x10, 0xceff0db170d68546
sd x10, 32(x9)
li x10, 0x74f0d18230baa98e
sd x10, 40(x9)
li x10, 0x712adc88c3de9646
sd x10, 48(x9)
li x10, 0x56576438e23171f9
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
fmul.d f16, f18, f15, rtz
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x19, 0x7
fdiv.s f13, f14, f19, rup
csrrs x19, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsqrt.d f19, f20, rtz
csrrs x13, fflags, x0
c.mv x20, x18
fcvt.d.wu f17, x18
csrrs x14, fflags, x0
mul x15, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919057
lbu x15, 5(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x18, x18
fcvt.d.w f18, x20
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x16
fdiv.d f13, f14, f13, rdn
csrrs x19, fflags, x0
c.srli x14, 40
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, rtz
csrrs x13, fflags, x0
sllw x14, x15, x18
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x14, f15, f19
csrrs x17, fflags, x0
c.addiw x16, -20
remu x14, x19, x17
fcvt.l.s x18, f20, rup
csrrs x17, fflags, x0
fence.i
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x13
li x10, 2415919062
flw f17, 6(x10)
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x17
fence.tso
fli.s f14, 2.0
csrrs x18, fflags, x0
c.nop
sub x16, x19, x13
li x12, 2415919044
ld x15, 10(x12)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
li x11, 2415919042
c.sw x15, 0(x11)
fleq.d x20, f16, f18
csrrs x18, fflags, x0
fmin.d f20, f16, f13
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add x14, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x13, f18, f17
csrrs x19, fflags, x0
sra x18, x14, x20
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f20, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f19, f15, f16
csrrs x15, fflags, x0
c.or x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
divw x16, x16, x13
remw x15, x19, x14
remuw x16, x17, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.w.s x17, f17, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ir, iow
fleq.d x15, f20, f16
csrrs x20, fflags, x0
fence.i
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x19, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f20, f18, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x14, x15
fltq.d x17, f16, f14
csrrs x16, fflags, x0
fence.i
c.subw x13, x14
fcvt.wu.d x18, f14, dyn
csrrs x19, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 9(x8)
fsgnjn.s f15, f16, f19
csrrs x20, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x15, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, rne
csrrs x16, fflags, x0
flt.s x15, f19, f19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fleq.d x13, f13, f17
csrrs x19, fflags, x0
fence.i
c.and x13, x13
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