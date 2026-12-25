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
li x13, 0x17155e483532755e
li x14, 0xc25f7540f80e7ef1
li x15, 0xa7fda43e49b3303a
li x16, 0x99b59160852048ee
li x17, 0x33fb86532094cc72
li x18, 0xb7e913462d0da20b
li x19, 0x7d68d05ab21ec75a
li x20, 0x288603e7b862a59f
li x8, 0xa66f013c2f069604
fmv.d.x f13, x8
li x8, 0x8c5609446e9f7111
fmv.d.x f14, x8
li x8, 0x386f6a77a067d93f
fmv.d.x f15, x8
li x8, 0x7b459150691fd05f
fmv.d.x f16, x8
li x8, 0x38ff5ffd2941c676
fmv.d.x f17, x8
li x8, 0x7fcf14774e10f1e6
fmv.d.x f18, x8
li x8, 0x5a3bca69050f5848
fmv.d.x f19, x8
li x8, 0xa834eedcf0542958
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4b9c8c9f6751db38
sd x10, 0(x9)
li x10, 0x7c0d01582a896f7b
sd x10, 8(x9)
li x10, 0x908c57eebb6737e6
sd x10, 16(x9)
li x10, 0x2d604eef7df7a066
sd x10, 24(x9)
li x10, 0xdb7a772ad851cea2
sd x10, 32(x9)
li x10, 0x59cc3511c3d6416c
sd x10, 40(x9)
li x10, 0x95be509f39fab48d
sd x10, 48(x9)
li x10, 0xe14230d23b77205c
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
c.li x16, -26
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 3(x8)
fcvt.s.l f15, x18, rup
csrrs x18, fflags, x0
slti x17, x20, 720
divw x16, x20, x15
li x9, 2415919034
c.ld x14, 16(x9)
fcvt.s.lu f18, x19, rdn
csrrs x17, fflags, x0
fli.d f19, 0x1.0p-15
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2224929683225228635 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4877433008747158510 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 14(x12)
csrrs x20, fflags, x0
li x18, -4166927429402326223
csrrs x16, dscratch0, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x13, f18, f15
csrrs x15, fflags, x0
fdiv.d f18, f18, f18, rtz
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x16, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x18, x19
c.or x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 53
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x19, x15, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x17, f18, rmm
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvtmod.w.d x20, f17, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f19, f18, f14, f17, rne
csrrs x15, fflags, x0
fcvt.d.w f16, x16
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x13, 29
fence.i
fmadd.s f13, f15, f15, f17, dyn
csrrs x20, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f13, f18, f19
csrrs x18, fflags, x0
fence.i
mulhu x15, x15, x17
mulw x15, x19, x13
li x17, 4722286108712691652
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, dpc, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraiw x13, x20, 27
mulh x19, x17, x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 16(x8)
slliw x15, x14, 15
li x2, 2415919042
c.sdsp x16, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x17, x15, x20
fence.i
divuw x19, x17, x15
fmaxm.d f16, f14, f13
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
divu x19, x19, x20
li x19, 8822909843003623088
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrw x14, dpc, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fdiv.s f18, f13, f13, dyn
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x20
fence.i
srliw x14, x16, 16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -7
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x19
fdiv.s f17, f19, f15, rtz
csrrs x19, fflags, x0
fence.i
fle.s x17, f17, f19
csrrs x19, fflags, x0
fmul.d f15, f17, f18, dyn
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rne
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fence.i
li x2, 2415919036
c.ldsp x17, 16(sp)
li x11, 2415919044
sd x13, 16(x11)
c.mv x14, x17
fence.i
fmv.x.w x13, f14
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x15
fence.i
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x16
li x12, 2415919066
lw x20, 13(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0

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