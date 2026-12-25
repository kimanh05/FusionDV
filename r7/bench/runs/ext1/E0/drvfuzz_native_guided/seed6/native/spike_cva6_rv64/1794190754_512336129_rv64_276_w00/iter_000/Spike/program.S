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
li x13, 0xc891ba6b503b4bf9
li x14, 0xc80d65644dbb2b7f
li x15, 0x93b8d5781a6b58b1
li x16, 0x69026a3ea388cd7e
li x17, 0x233300406b19da5b
li x18, 0x7e86853dbb37b34d
li x19, 0xd4c6af6fef07a0f8
li x20, 0x1221d437e4902aac
li x8, 0x89875c2b97fbf9fd
fmv.d.x f13, x8
li x8, 0x4f7028b074511d23
fmv.d.x f14, x8
li x8, 0xe3cd69d4e4d2c676
fmv.d.x f15, x8
li x8, 0x2882efa128e81df6
fmv.d.x f16, x8
li x8, 0xecd25339691f2ef8
fmv.d.x f17, x8
li x8, 0x8f80c1f021b3d55f
fmv.d.x f18, x8
li x8, 0x1d5cdb17aeb804b7
fmv.d.x f19, x8
li x8, 0xdb79b5611e2397a9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd95efd97ab5f287c
sd x10, 0(x9)
li x10, 0x62dba34669f33dff
sd x10, 8(x9)
li x10, 0x10c7667faf57b71
sd x10, 16(x9)
li x10, 0xaa66e2bab439dd96
sd x10, 24(x9)
li x10, 0x8d2dfa13654323ea
sd x10, 32(x9)
li x10, 0x5c1f331a7e46b1db
sd x10, 40(x9)
li x10, 0xc24e346f7b6c1be3
sd x10, 48(x9)
li x10, 0x9fe9aa3d0016605c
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
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4010250261 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x18, f14, f17
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x18, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fminm.s f17, f14, f17
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x16, x20, 569
c.addi16sp sp, 16
fsub.s f18, f13, f14, rne
csrrs x18, fflags, x0
div x13, x19, x13
slliw x13, x16, 20
fence or, iow
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
addw x19, x18, x16
c.nop
fence.i
divuw x18, x17, x15
c.add x16, x19
fcvt.s.w f15, x13, dyn
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x13, fflags, x0
fle.d x19, f15, f15
csrrs x14, fflags, x0
fmadd.s f18, f19, f15, f18, rup
csrrs x20, fflags, x0
fence.i
fminm.d f19, f13, f15
csrrs x20, fflags, x0
fsgnj.d f20, f18, f18
csrrs x20, fflags, x0
fnmadd.s f20, f17, f15, f13, rne
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmaxm.s f15, f18, f19
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x20, x17
mulhsu x13, x16, x16
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 12(x9)
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 40
c.subw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x17
fsqrt.s f13, f14, rmm
csrrs x15, fflags, x0
divw x15, x17, x18
fadd.d f15, f17, f13, rmm
csrrs x17, fflags, x0
li x11, 2415919067
ld x15, 9(x11)
li x2, 2415919033
c.sdsp x18, 16(sp)
and x16, x15, x16
mulhu x15, x20, x16
csrrci x13, dcsr, 3
fminm.d f16, f19, f20
csrrs x14, fflags, x0
fence.i
mulhsu x13, x17, x19
remw x14, x18, x19
c.srli x13, 13
fmadd.s f19, f14, f20, f18, dyn
csrrs x16, fflags, x0
fcvt.s.l f17, x16, rup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x18, 56
sltu x16, x13, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, dyn
csrrs x18, fflags, x0
c.add x18, x13
fdiv.d f17, f15, f19, rmm
csrrs x17, fflags, x0
and x13, x18, x16
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.w f19, x20
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x16, x14
fmaxm.s f14, f15, f15
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f14, f13, f13, f14, rne
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 11
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.s f15, f19
csrrs x13, fflags, x0
li x19, -4751797245559002126
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval, x19
lui x19, 438272
csrrwi x13, dcsr, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 1(x11)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x16, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, -8
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x19
fence.i
fcvt.s.wu f14, x19, dyn
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -8
li x14, 1 # SDModel boundary_value: integer boundary operand
and x14, x14, x17
c.li x16, 6
fmadd.s f18, f13, f16, f20, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup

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