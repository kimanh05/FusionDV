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
li x13, 0x805426f3dd7db84
li x14, 0x8da61a5d0da2e1e3
li x15, 0x156b0db729b58e77
li x16, 0xc9979321e4f38d20
li x17, 0x14b22b5b9db26a7e
li x18, 0xdb1d6528a28d3dae
li x19, 0xd5ced101d5f2f9c8
li x20, 0x63c0c635039ed02d
li x8, 0x4da191e77a94a3d6
fmv.d.x f13, x8
li x8, 0xce28da09228f47c2
fmv.d.x f14, x8
li x8, 0xae812060dbab7c56
fmv.d.x f15, x8
li x8, 0xe8a368073bff1221
fmv.d.x f16, x8
li x8, 0xe3d654d211778ba7
fmv.d.x f17, x8
li x8, 0x9ee22113f66291d1
fmv.d.x f18, x8
li x8, 0x852a759359606843
fmv.d.x f19, x8
li x8, 0x9e9b0441ceb528ab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf5e16cee45361fbd
sd x10, 0(x9)
li x10, 0x444a62c03e39fcd9
sd x10, 8(x9)
li x10, 0xbc5e9062385604d8
sd x10, 16(x9)
li x10, 0xb69318a15a802fda
sd x10, 24(x9)
li x10, 0x7d50991c2b089101
sd x10, 32(x9)
li x10, 0x2e993e3b64ad6c83
sd x10, 40(x9)
li x10, 0xa4ae50b915c48b49
sd x10, 48(x9)
li x10, 0xe863673039ab8d24
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x2, 2415919035
c.ldsp x19, 16(sp)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x14, x18
fcvt.d.w f20, x13
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x15, f13, f13
csrrs x15, fflags, x0
fleq.s x13, f16, f14
csrrs x18, fflags, x0
fmadd.d f17, f18, f16, f19, rmm
csrrs x13, fflags, x0
fltq.d x17, f16, f20
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1858662436 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3763221820 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f14, f13, f20, f19, rmm
csrrs x19, fflags, x0
divu x17, x13, x20
mulhu x19, x17, x20
fleq.s x13, f16, f13
csrrs x14, fflags, x0
fsub.s f14, f16, f15, rtz
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x17, x16, -92
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x20, 2417412071831003644
csrrs x15, dpc, x20
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 13(x11)
csrrs x17, fflags, x0
mulhu x17, x14, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x19, f20, rup
csrrs x18, fflags, x0
fminm.d f15, f17, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919047
ld x17, 3(x9)
fence.i
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 23
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x15, x20, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 10(x8)
c.subw x15, x15
fence.i
li x14, -8053895101022939377
csrrs x13, instret, x14
c.addw x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x10)
fmax.d f19, f17, f20
csrrs x19, fflags, x0
li x19, -5331363068217723881
csrrc x20, time, x19
fnmsub.s f17, f14, f20, f20, rne
csrrs x18, fflags, x0
csrrwi x20, mcause, 22
fsub.d f14, f16, f14, dyn
csrrs x16, fflags, x0
fltq.d x20, f16, f20
csrrs x20, fflags, x0
c.sub x15, x14
c.lui x19, 0xfffe3
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fcvt.s.lu f20, x14, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
add x17, x14, x16
mulw x18, x19, x18
fsqrt.d f19, f19, dyn
csrrs x17, fflags, x0
fmsub.s f16, f13, f20, f17, rdn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x19, x18, x13
lui x19, 929792
fadd.s f20, f19, f15, rmm
csrrs x15, fflags, x0
fence.i
fence.i
fltq.s x18, f18, f19
csrrs x13, fflags, x0
c.li x13, -11
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x20, x17
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 12(x10)
c.addw x15, x15
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2674506943122223338 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -2051958005257311772 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f19, f14, f16
csrrs x16, fflags, x0
fence.i
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 1(x10)
li x2, 2415919070
c.sdsp x19, 0(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x17
fnmsub.s f17, f20, f13, f20, rmm
csrrs x20, fflags, x0
fadd.s f16, f20, f20, rdn
csrrs x19, fflags, x0
sraw x17, x13, x18
c.lui x14, 0xffffb
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rtz
csrrs x20, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 2(x11)
fli.d f20, 2.0
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f15, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0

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