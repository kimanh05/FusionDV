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
li x13, 0xb054f8acd5fabe9b
li x14, 0x879f505c1f1f4674
li x15, 0x1f8bdc62c09f2205
li x16, 0xed5481a43230f22a
li x17, 0xcc4def717bb4dff1
li x18, 0x4879d13d3b197bc
li x19, 0x7534e51353e2205b
li x20, 0xf1ae4fc99920e3d2
li x8, 0xd0d7200b97c2f7f5
fmv.d.x f13, x8
li x8, 0x4858338e7a284495
fmv.d.x f14, x8
li x8, 0x586f52d9c7a51c1e
fmv.d.x f15, x8
li x8, 0x1fcc677c505226b
fmv.d.x f16, x8
li x8, 0x5268ceef16d52d2c
fmv.d.x f17, x8
li x8, 0x16afa6fe6b26ca54
fmv.d.x f18, x8
li x8, 0x2d44bc4426e85123
fmv.d.x f19, x8
li x8, 0x59dd2ecb0863a5b7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x852ce94e92b5ff48
sd x10, 0(x9)
li x10, 0xe6c08dcf1d811b45
sd x10, 8(x9)
li x10, 0x39ae0a8b8a097c30
sd x10, 16(x9)
li x10, 0xb33a509e2a8e88b4
sd x10, 24(x9)
li x10, 0x67eafbe6f6e6f4e1
sd x10, 32(x9)
li x10, 0x71937dabd8e1f1ec
sd x10, 40(x9)
li x10, 0xeec9ca5b1cb7b8db
sd x10, 48(x9)
li x10, 0xbbe98fc9f2082e6b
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
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919064
c.swsp x13, 8(sp)
remuw x20, x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x14
fsgnjx.s f15, f20, f17
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f20, f18, f18
csrrs x19, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f19, 32768.0
csrrs x14, fflags, x0
csrrsi x17, dcsr, 18
c.mv x16, x16
c.li x14, 21
c.srai x14, 34
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x17, x20
li x15, -6872631075173191386
csrrw x20, mtval, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919052
c.ld x13, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1510990517 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x16
mulhu x18, x18, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 10
fsgnj.d f18, f15, f13
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x13, x14
c.lui x13, 0x10
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 11(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
and x20, x15, x14
fence.i
fmsub.d f14, f17, f19, f14, rmm
csrrs x20, fflags, x0
c.and x15, x13
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x20, x18
fsgnj.d f13, f14, f14
csrrs x13, fflags, x0
fence.i
c.or x15, x14
fminm.s f20, f13, f18
csrrs x14, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, dyn
csrrs x18, fflags, x0
c.srli x13, 20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.ebreak
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x17, x14
fence.i
fence.i
mulhu x13, x19, x18
li x9, 2415919067
fld f16, 6(x9)
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x17, x15
flt.s x17, f14, f13
csrrs x13, fflags, x0
mulhsu x18, x20, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x20, x20, x15
li x12, 2415919042
lbu x14, 15(x12)
fcvt.wu.d x17, f15, rtz
csrrs x15, fflags, x0
fsub.d f19, f18, f17, rne
csrrs x16, fflags, x0
fmadd.s f16, f18, f17, f19, rne
csrrs x19, fflags, x0
fmsub.s f16, f14, f13, f20, rmm
csrrs x20, fflags, x0
fcvt.d.l f19, x13, rne
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 43
fltq.d x13, f13, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f14, f20, f16, dyn
csrrs x19, fflags, x0
li x18, -6831078841916400321
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x13, time, x18
li x9, 2415919068
c.lw x14, 0(x9)
fli.d f13, 8.0
csrrs x13, fflags, x0
li x8, 2415919057
c.ld x15, 0(x8)
fminm.s f17, f14, f18
csrrs x13, fflags, x0
remw x20, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 5(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x19
ori x15, x14, 1092
fence.i
slliw x14, x16, 18
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 2(x8)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f16, f17, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919065
c.lwsp x16, 0(sp)
fence.i
sub x20, x14, x14
li x9, 2415919062
c.sd x14, 0(x9)
fltq.s x15, f13, f13
csrrs x20, fflags, x0
fence.i
li x10, 2415919068
fsw f19, 4(x10)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f14, f15, rdn # Post data-sensitive cleanup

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