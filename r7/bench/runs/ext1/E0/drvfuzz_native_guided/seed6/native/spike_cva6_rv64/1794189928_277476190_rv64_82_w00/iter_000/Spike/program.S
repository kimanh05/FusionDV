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
li x13, 0x504fa9f491084b80
li x14, 0xfcb701c6f3ea50a8
li x15, 0x8fb41f35c9e31aff
li x16, 0xb1624591197d687f
li x17, 0xe3bff9d2c410b525
li x18, 0xc07061a7fa0ea877
li x19, 0x22c02b93463e47ce
li x20, 0xd4d241775ce30d83
li x8, 0x79e7d85adb900c54
fmv.d.x f13, x8
li x8, 0x110c731622eb347c
fmv.d.x f14, x8
li x8, 0x21dad9a33691af7a
fmv.d.x f15, x8
li x8, 0xc415b9b7d0e11cf9
fmv.d.x f16, x8
li x8, 0x6ee9fd33dbe62d76
fmv.d.x f17, x8
li x8, 0xb093be181c230b74
fmv.d.x f18, x8
li x8, 0xb2c1f7c7fdaf2d12
fmv.d.x f19, x8
li x8, 0x2b8443f32069a4a1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa7b368a357d11ed1
sd x10, 0(x9)
li x10, 0xec26ac06014920cf
sd x10, 8(x9)
li x10, 0x2c3119937b0becbf
sd x10, 16(x9)
li x10, 0x5adc05dacf5cf77b
sd x10, 24(x9)
li x10, 0x39bc83b14c95228f
sd x10, 32(x9)
li x10, 0xa4d3b12079066398
sd x10, 40(x9)
li x10, 0x15e5b6c010b5147d
sd x10, 48(x9)
li x10, 0x179ec6f9364653f8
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
fdiv.s f16, f17, f18, dyn
csrrs x19, fflags, x0
c.slli x18, 53
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3746334365 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 784131220 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x16, -2
li x10, 2415919058
c.ld x15, 0(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x14
remw x20, x14, x16
addi x17, x14, -686
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x15
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 15(x8)
c.addi16sp sp, 16
fmaxm.d f19, f13, f19
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x15, fcsr, 18
fsub.d f20, f16, f15, rup
csrrs x15, fflags, x0
csrrwi x14, fcsr, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x13, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f20, 2.0
csrrs x13, fflags, x0
fmax.d f14, f13, f19
csrrs x15, fflags, x0
li x8, 2415919063
c.sw x13, 12(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f19, f16, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x14, x17, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, 26
fence.i
fltq.d x13, f13, f15
csrrs x18, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x13, x19, x16
fle.d x13, f15, f18
csrrs x16, fflags, x0
froundnx.s f17, f13, rtz
csrrs x18, fflags, x0
fltq.s x16, f19, f19
csrrs x18, fflags, x0
fence.i
fadd.s f13, f17, f13, rne
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x19
fsqrt.s f18, f20, dyn
csrrs x17, fflags, x0
c.sub x14, x15
fsqrt.s f20, f17, dyn
csrrs x15, fflags, x0
c.slli x17, 40
fmaxm.s f19, f18, f19
csrrs x13, fflags, x0
remuw x15, x17, x17
fence.i
li x2, 2415919070
c.ldsp x16, 0(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x19
fmadd.d f15, f18, f15, f19, rmm
csrrs x13, fflags, x0
fnmadd.d f17, f15, f14, f13, rmm
csrrs x17, fflags, x0
li x2, 2415919033
c.swsp x18, 8(sp)
fcvt.s.l f13, x18, rtz
csrrs x14, fflags, x0
fsgnjx.s f17, f16, f16
csrrs x17, fflags, x0
srliw x20, x14, 20
li x12, 2415919057
lh x19, 1(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x14, 47
fcvt.s.lu f13, x18, dyn
csrrs x14, fflags, x0
li x9, 2415919053
fsw f19, 5(x9)
csrrs x14, fflags, x0
fmaxm.s f18, f16, f20
csrrs x20, fflags, x0
fence.i
c.addw x14, x13
c.srai x14, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x20, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f14, f17, f20
csrrs x16, fflags, x0
remu x14, x19, x18
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x15, 48
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x13, x13, x17
fcvt.d.l f18, x20, dyn
csrrs x19, fflags, x0
fleq.s x18, f17, f19
csrrs x20, fflags, x0
remw x16, x14, x17
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x14, x17, 1983
xor x13, x17, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x15, x17, x17
rem x16, x14, x19
fleq.d x20, f20, f17
csrrs x16, fflags, x0
fence.i
fli.s f16, 0.875
csrrs x14, fflags, x0
fmin.s f20, f18, f17
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x14, x14, -1542
flt.d x16, f15, f13
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slli x17, x16, 9
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 9(x10)
c.slli x15, 7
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