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
li x13, 0x7e30b42c2287d535
li x14, 0xd4d95762f9ae3ba5
li x15, 0x572c9756c8739e24
li x16, 0x3f96b3aceb0b067d
li x17, 0x411b366d7518f029
li x18, 0x749b3118700d72fd
li x19, 0x7a9a418488c1fffc
li x20, 0x249ee3539c7dd037
li x8, 0xbc73b50c2a28e907
fmv.d.x f13, x8
li x8, 0x7849ed68b786ed2d
fmv.d.x f14, x8
li x8, 0x6d84173e548b98ae
fmv.d.x f15, x8
li x8, 0x2f56548aa2cc6f1
fmv.d.x f16, x8
li x8, 0x8b4022736559ad2d
fmv.d.x f17, x8
li x8, 0xfcabeda495fe4a49
fmv.d.x f18, x8
li x8, 0x4e8e1d390eac8824
fmv.d.x f19, x8
li x8, 0xde1cd1fa9b6c033e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeed68c0f5b6ec924
sd x10, 0(x9)
li x10, 0x6df35314a1ae0803
sd x10, 8(x9)
li x10, 0x62d6acc9b8008245
sd x10, 16(x9)
li x10, 0x8360c4051f6e2b26
sd x10, 24(x9)
li x10, 0xddeb303e6bb72495
sd x10, 32(x9)
li x10, 0xb58f703e3bfd06e
sd x10, 40(x9)
li x10, 0xcc1da45d383020ac
sd x10, 48(x9)
li x10, 0xab9ed525da6c6c7c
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x16, x15, x20
li x19, 13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, fflags, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x19, x17, -1823
fround.d f13, f18, rup
csrrs x16, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x17, x13, 24
csrrsi x14, fflags, 31
xor x13, x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x17, rdn
csrrs x17, fflags, x0
c.sub x15, x15
li x10, 2415919063
c.sd x14, 16(x10)
divu x19, x13, x17
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 10(x12)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x13, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x20
fli.d f16, 16.0
csrrs x19, fflags, x0
remu x15, x17, x18
fcvt.d.w f17, x19
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 17
fcvt.d.wu f20, x17
csrrs x17, fflags, x0
fence.i
div x18, x19, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
andi x18, x19, 761
fminm.d f14, f16, f14
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 9(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919047
c.sw x13, 16(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x17
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 9(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f13, f17, f14
csrrs x20, fflags, x0
fli.s f14, inf
csrrs x17, fflags, x0
li x12, 2415919057
sw x15, 11(x12)
froundnx.s f15, f14, rne
csrrs x20, fflags, x0
fcvt.wu.s x17, f14, rmm
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 24
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, mcause, x16
fsgnjx.s f19, f20, f19
csrrs x20, fflags, x0
divw x17, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f20, f17, f16
csrrs x16, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.d f18, f19, rne
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 14
c.srli x13, 19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x17, 1709
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x16, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 4
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, fflags, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fltq.s x13, f17, f15
csrrs x18, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 14(x10)
fence rw, ior
and x14, x15, x19
fence.i
slliw x18, x16, 30
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2991687790 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3720191738 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x13
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x17
c.ebreak
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 2
li x11, 2415919052
fsd f19, 13(x11)
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 548374019 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1654463188 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x18, 0xb
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x18, x20, x19
mulh x13, x18, x19
fence.i
mul x15, x20, x16
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x18, x14
fli.d f17, nan
csrrs x18, fflags, x0
c.nop
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 43
froundnx.d f18, f16, dyn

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