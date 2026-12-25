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
li x13, 0x9ffc18762139cae5
li x14, 0xda61d539889080c9
li x15, 0xfe214567e0d7137d
li x16, 0xb47d2abb1a40db74
li x17, 0xb9fdd69813871c6b
li x18, 0x100db777af319eca
li x19, 0xa4b8faa49363f732
li x20, 0x97469dbe5acfd27c
li x8, 0xe91632ea2951945d
fmv.d.x f13, x8
li x8, 0x3e36f631a9416d98
fmv.d.x f14, x8
li x8, 0x4c4098300df01fb5
fmv.d.x f15, x8
li x8, 0x7145e17681b7ed6c
fmv.d.x f16, x8
li x8, 0x86df17d443078363
fmv.d.x f17, x8
li x8, 0x851461b26569b7c3
fmv.d.x f18, x8
li x8, 0xd227cc8dc49f0711
fmv.d.x f19, x8
li x8, 0xa5628a58a33266ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeba98931c5d82d0
sd x10, 0(x9)
li x10, 0x7e2b9204e4e39ea
sd x10, 8(x9)
li x10, 0x538aabbdfc2ea3f3
sd x10, 16(x9)
li x10, 0xc85e959ab12df4c9
sd x10, 24(x9)
li x10, 0x74ed0a06d4d66f07
sd x10, 32(x9)
li x10, 0xc7c328c982fb71d2
sd x10, 40(x9)
li x10, 0xc40fc8e8a1fd5621
sd x10, 48(x9)
li x10, 0x6cffe4a3ecd7dde6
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
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f17, f20, f19
csrrs x15, fflags, x0
fence.i
c.lui x15, 0xffff3
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x15, x14
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x13, x19
c.subw x14, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, dyn
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x18
feq.s x18, f15, f16
csrrs x19, fflags, x0
fadd.s f15, f13, f15, rtz
csrrs x20, fflags, x0
fsgnjn.d f15, f18, f17
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x15, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f18, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x15, x19, x15
fence.i
fcvt.d.s f17, f16
csrrs x15, fflags, x0
sraiw x19, x15, 24
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 20
feq.s x14, f17, f20
csrrs x18, fflags, x0
c.ebreak
fcvt.s.l f16, x19, rtz
csrrs x14, fflags, x0
fsgnjx.s f19, f20, f13
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, rmm
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x16, fflags, x0
srliw x20, x16, 25
fli.d f13, 0.3125
csrrs x14, fflags, x0
li x12, 2415919067
flw f13, 5(x12)
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x20, x17, x20
fsub.s f18, f18, f18, rne
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 0(x10)
csrrs x15, fflags, x0
fcvt.l.d x19, f14, dyn
csrrs x15, fflags, x0
fmsub.d f17, f20, f18, f18, rdn
csrrs x19, fflags, x0
sraw x20, x17, x14
div x16, x19, x16
slt x16, x14, x14
fleq.d x13, f15, f13
csrrs x14, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x16, x16
c.add x17, x17
fltq.s x15, f18, f13
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 12
c.sub x15, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x19, x20
c.srli x15, 41
li x10, 2415919061
flw f17, 12(x10)
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 26
fltq.s x15, f15, f13
csrrs x13, fflags, x0
li x10, 2415919064
c.ld x14, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
fence.i
li x2, 2415919047
c.swsp x20, 8(sp)
fminm.d f19, f14, f19
csrrs x19, fflags, x0
fmv.d.x f16, x13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f15, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.d f18, f15, f16, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addiw x14, -5
fence rw, ir
fcvt.s.w f14, x15, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x14
fsub.d f19, f14, f14, dyn
csrrs x16, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 3
fence.i
add x18, x18, x20
csrrwi x14, fflags, 22
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x9, 2415919045
c.sd x15, 8(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x14, x16
andi x18, x20, 212
mulhu x18, x13, x19
fsub.d f20, f13, f19, dyn
csrrs x19, fflags, x0
fence.i
csrrwi x18, mcause, 18
fcvt.l.s x13, f17, rdn
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x18
fence.i
fminm.s f19, f18, f15
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x19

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