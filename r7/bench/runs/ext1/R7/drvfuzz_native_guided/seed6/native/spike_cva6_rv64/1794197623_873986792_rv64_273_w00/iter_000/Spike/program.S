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
li x13, 0x9a929cd38c1f460
li x14, 0xdf753dc09a36d593
li x15, 0x69cbc2e38427881b
li x16, 0x39f192909006ee6e
li x17, 0x8cb8220e45aa6b53
li x18, 0xe2b1eafb0cf5678d
li x19, 0x5e3fabaab4279a8c
li x20, 0xe87ea331123d70b6
li x8, 0xedebc11f484c2f33
fmv.d.x f13, x8
li x8, 0x1a5ab9c532fdd0f3
fmv.d.x f14, x8
li x8, 0x2d88444734d503e0
fmv.d.x f15, x8
li x8, 0x9073490caaff4b17
fmv.d.x f16, x8
li x8, 0x4c04d8a4effae237
fmv.d.x f17, x8
li x8, 0xc1d60875972c177a
fmv.d.x f18, x8
li x8, 0x7fdb4a6c2f0bbe5a
fmv.d.x f19, x8
li x8, 0xfe78fd2843fd9213
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9be05eefc284e074
sd x10, 0(x9)
li x10, 0x1c9fab9135dd1872
sd x10, 8(x9)
li x10, 0x50181fb74c2f8194
sd x10, 16(x9)
li x10, 0xbb491e4cca89f9c8
sd x10, 24(x9)
li x10, 0x352372cf989d1481
sd x10, 32(x9)
li x10, 0x44ce33949dbc2f03
sd x10, 40(x9)
li x10, 0x65674de29d7426e8
sd x10, 48(x9)
li x10, 0xb4103150ba7625f4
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
mulw x16, x19, x15
fmaxm.s f13, f17, f18
csrrs x19, fflags, x0
fminm.s f15, f19, f20
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -4248767523243956224 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1666204164037621823 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi x18, -17
c.lui x20, 0xf
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x13, f15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x11)
csrrwi x20, mscratch, 2
rem x16, x20, x19
sub x17, x18, x13
fence.i
c.addiw x20, 21
mulw x20, x19, x20
c.addi x13, -5
srai x18, x15, 2
fleq.d x20, f17, f19
csrrs x13, fflags, x0
fence.i
fclass.d x18, f17
csrrs x14, fflags, x0
mulhu x13, x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f19, f15
csrrs x19, fflags, x0
fleq.d x19, f18, f19
csrrs x19, fflags, x0
li x9, 2415919049
c.sw x14, 12(x9)
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x20, 1942
fnmsub.d f13, f19, f16, f16, rdn
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 44
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.add x19, x20
c.addiw x20, -25
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x20, x15
divw x19, x13, x20
fmax.s f19, f14, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x20, -10
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 43
div x15, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f17, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 8
or x14, x20, x15
li x8, 2415919059
sd x18, 13(x8)
fcvt.w.d x13, f16, rmm
csrrs x13, fflags, x0
fcvt.s.lu f17, x15, dyn
csrrs x20, fflags, x0
fsgnjx.s f15, f19, f18
csrrs x16, fflags, x0
xori x15, x19, -812
fence.i
fmadd.d f13, f14, f19, f15, rmm
csrrs x18, fflags, x0
fence.i
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x13
srliw x15, x15, 31
c.or x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f18, f19, f19, rmm
csrrs x15, fflags, x0
ori x15, x18, -319
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x15, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x15, f16
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f17, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x13, -9
remw x19, x20, x15
divu x14, x16, x18
fsgnjx.s f18, f17, f14
csrrs x14, fflags, x0
fmul.s f13, f20, f17, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.w x17, f16
csrrs x16, fflags, x0
fdiv.d f16, f20, f19, dyn
csrrs x13, fflags, x0
fcvt.w.s x19, f13, rdn
csrrs x20, fflags, x0
fence.i
fence.i
fmv.x.d x15, f15
csrrs x17, fflags, x0
fence.i
fadd.d f13, f16, f17, rup
csrrs x17, fflags, x0
fsgnj.s f13, f19, f18
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x17, x19
mulhu x18, x19, x16
li x11, 2415919060
c.lw x15, 12(x11)
li x2, 2415919056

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