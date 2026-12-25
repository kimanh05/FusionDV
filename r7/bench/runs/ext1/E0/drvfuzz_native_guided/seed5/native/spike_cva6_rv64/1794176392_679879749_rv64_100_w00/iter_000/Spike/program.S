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
li x13, 0xc657ebe72992eddc
li x14, 0xdd6a4818b85d10b5
li x15, 0xd09c17f5ad3b1218
li x16, 0xf0d3453c9d0cd17
li x17, 0xcb89b2ef3bd4e228
li x18, 0x523915f47942bdcd
li x19, 0x56122b3bc9b634ac
li x20, 0xd047924b8728daf8
li x8, 0x7e9f17792eb7d90a
fmv.d.x f13, x8
li x8, 0xbe9146e7512bcfad
fmv.d.x f14, x8
li x8, 0x6dcd6bec03b02637
fmv.d.x f15, x8
li x8, 0x85adfa49d259981a
fmv.d.x f16, x8
li x8, 0xd0e1a664af652620
fmv.d.x f17, x8
li x8, 0xe1d9e5a44d4a0f23
fmv.d.x f18, x8
li x8, 0x342920cf477e7e7e
fmv.d.x f19, x8
li x8, 0x73e4f359f40f4bff
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x41f8c41ee02c2392
sd x10, 0(x9)
li x10, 0x888bc63be701d73
sd x10, 8(x9)
li x10, 0xad5d06205a2e2735
sd x10, 16(x9)
li x10, 0x7285a8b8de9b0af5
sd x10, 24(x9)
li x10, 0xfbbad44c0ca3473d
sd x10, 32(x9)
li x10, 0xc833e1581466924c
sd x10, 40(x9)
li x10, 0x81383f41734a0775
sd x10, 48(x9)
li x10, 0x60e5ab031d87960b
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
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f16, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rtz
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 22
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x20
ori x15, x14, 475
li x2, 2415919068
c.swsp x19, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addiw x20, -7
fence.i
fence.i
li x9, 2415919034
flw f14, 4(x9)
csrrs x14, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 8(x10)
flt.d x18, f13, f13
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x14, dyn
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f15, f19, f13, f18, rtz
csrrs x20, fflags, x0
c.addiw x13, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x19, -10
c.andi x14, -26
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x14
c.andi x13, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x13, f13, f20
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x14
fence.i
li x19, 6679183426888837368
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval2, x19
li x12, 2415919040
ld x20, 9(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x19, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x19, x13, x17
fcvt.d.wu f19, x14
csrrs x19, fflags, x0
fsgnj.d f20, f14, f19
csrrs x18, fflags, x0
csrrci x13, fcsr, 7
fence.i
fmin.s f13, f13, f14
csrrs x15, fflags, x0
feq.d x14, f20, f14
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x13, -1923
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x14, x19, 23
fminm.d f20, f20, f15
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 106
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x14, x18, x16
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x15, fflags, x0
froundnx.d f13, f20, rtz
csrrs x19, fflags, x0
mulw x18, x19, x18
fround.d f15, f19, rup
csrrs x13, fflags, x0
fence.i
slti x19, x14, -512
csrrsi x19, fcsr, 8
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fence.i
c.nop
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 2(x11)
csrrs x18, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 11(x12)
fltq.d x17, f15, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, dyn
csrrs x17, fflags, x0
srl x20, x13, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x15, x18
c.andi x14, 14
fence orw, ow
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 852497089850475216 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4128105931074687364 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x13
fmax.s f16, f16, f16
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x17
mul x15, x20, x20
li x16, -9223372036854775808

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