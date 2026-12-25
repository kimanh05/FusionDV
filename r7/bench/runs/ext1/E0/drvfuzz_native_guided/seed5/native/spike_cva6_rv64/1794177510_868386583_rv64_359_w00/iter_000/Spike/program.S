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
li x13, 0x8e93d53f857f6eca
li x14, 0x24a49539e592407d
li x15, 0xc47c319a130f0cc3
li x16, 0x46a613873060f3d8
li x17, 0x888c71206486e1
li x18, 0x65340ddf78da4f94
li x19, 0xaeb7e7e0da475719
li x20, 0xfd2ba9462c3cde21
li x8, 0x44f490a5fc57d32f
fmv.d.x f13, x8
li x8, 0x4fd97651120ec4f8
fmv.d.x f14, x8
li x8, 0x9f639236c638c889
fmv.d.x f15, x8
li x8, 0x5214f6310c3f8c66
fmv.d.x f16, x8
li x8, 0xa8865d6aedc71d85
fmv.d.x f17, x8
li x8, 0xa2be399dcfaf324f
fmv.d.x f18, x8
li x8, 0x545b485f7efb3a86
fmv.d.x f19, x8
li x8, 0x6a0ece364668bfa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x250dabeaef8195e8
sd x10, 0(x9)
li x10, 0xc02fa9a4e138ba73
sd x10, 8(x9)
li x10, 0x4af7398f073fa2a6
sd x10, 16(x9)
li x10, 0xbd4160c10b40cf8e
sd x10, 24(x9)
li x10, 0xaff9bf825aa1fb11
sd x10, 32(x9)
li x10, 0x3102bb1d911cf66c
sd x10, 40(x9)
li x10, 0xd05cb8925ced6025
sd x10, 48(x9)
li x10, 0xe9d4fcd06169b33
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
fltq.s x13, f13, f17
csrrs x14, fflags, x0
fmin.s f14, f15, f15
csrrs x16, fflags, x0
fence.i
remuw x18, x13, x19
li x10, 2415919062
c.ld x14, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrs x14, mcause, x17
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x9)
fsgnjx.s f13, f20, f15
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x14, x19
li x10, 2415919072
c.sd x14, 16(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x15
rem x14, x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x15
li x10, 2415919058
lwu x15, 15(x10)
fcvt.w.s x18, f13, rne
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
rem x20, x15, x16
fmin.s f15, f16, f15
csrrs x17, fflags, x0
li x11, 2415919048
sw x17, 9(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 8(x11)
csrrs x18, fflags, x0
rem x17, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x14, x14, -1006
fnmsub.s f18, f20, f20, f17, rup
csrrs x15, fflags, x0
fence.i
c.srli x13, 39
fsgnjx.d f18, f18, f18
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
add x20, x16, x15
fli.s f14, 0.25
csrrs x19, fflags, x0
fmv.d.x f18, x18
csrrs x16, fflags, x0
fcvt.s.d f15, f17, rtz
csrrs x15, fflags, x0
fmv.d.x f19, x18
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x13
fence.i
fcvt.w.s x13, f15, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
sll x19, x17, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
fence.i
fli.d f19, 0.875
csrrs x19, fflags, x0
fcvt.s.wu f18, x15, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3684053589 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4126166645 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x16, x19, x20
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fmv.x.w x19, f20
csrrs x13, fflags, x0
xori x15, x17, 856
fence.i
li x12, 2415919050
lhu x14, 11(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x18, x19, x13
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x15, 344064
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x19, 0xfffe0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919065
c.swsp x18, 12(sp)
fmin.s f16, f16, f17
csrrs x16, fflags, x0
fmsub.s f15, f18, f18, f17, rdn
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x17
fleq.s x16, f18, f13
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 18
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 4(x9)
csrrs x20, fflags, x0
fcvt.s.d f14, f19, rtz
csrrs x20, fflags, x0
fleq.d x14, f17, f14
csrrs x16, fflags, x0
fminm.s f13, f15, f16
csrrs x19, fflags, x0
fadd.s f18, f17, f17, dyn
csrrs x18, fflags, x0
divu x19, x13, x19
fmv.x.d x16, f20
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, -5
c.and x13, x14
fsub.d f19, f17, f17, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x13, x13
li x8, 2415919072
lb x16, 2(x8)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x14, x18
sllw x20, x19, x14
li x11, 2415919051
c.lw x14, 12(x11)
li x11, 2415919048
fsw f20, 3(x11)
csrrs x20, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x20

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