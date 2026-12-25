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
li x13, 0x21e64c636da33943
li x14, 0xca5e4b608056e66c
li x15, 0x47d643ea3a25165c
li x16, 0xee67efef3658c465
li x17, 0xd2fc0728bd31f05
li x18, 0x7a698736eff6bb24
li x19, 0xf46219884501ae67
li x20, 0x6883b9f2a010f6e0
li x8, 0x513895923bf3aa62
fmv.d.x f13, x8
li x8, 0x15f7070c70d84b3d
fmv.d.x f14, x8
li x8, 0x7159240edd73c8f5
fmv.d.x f15, x8
li x8, 0x82ffa1f1242e7414
fmv.d.x f16, x8
li x8, 0xc36ad14a9c91baae
fmv.d.x f17, x8
li x8, 0x12c49f3e6230194a
fmv.d.x f18, x8
li x8, 0xf4c730e04dff0961
fmv.d.x f19, x8
li x8, 0x8880ff62ae01b4bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd4c4539fba6be04
sd x10, 0(x9)
li x10, 0xe31df05d051c8fa4
sd x10, 8(x9)
li x10, 0xe8f6ead27dd9a6a2
sd x10, 16(x9)
li x10, 0xde21e9fe43bfa5e4
sd x10, 24(x9)
li x10, 0x467963d2d615eb76
sd x10, 32(x9)
li x10, 0x580965cc2da873df
sd x10, 40(x9)
li x10, 0xdc9a7b0f17d87a73
sd x10, 48(x9)
li x10, 0x3aafc25754ab9c2a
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6022561519683807718 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6381145887606261346 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2138337828644580896
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, instret, x15
csrrwi x16, dscratch1, 2
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2175370009 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 766480084 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x15, x13, 14
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x18
div x14, x18, x18
fence.i
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 1(x9)
fence.i
c.add x16, x20
fsgnj.s f14, f14, f17
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x16, x14, x16
c.or x15, x15
fence.i
fnmsub.s f19, f16, f16, f14, rmm
csrrs x20, fflags, x0
li x18, 824300445790202671
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch0, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x17, x18, x13
fclass.d x19, f16
csrrs x18, fflags, x0
c.ebreak
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sllw x17, x13, x17
li x2, 2415919065
c.ldsp x14, 0(sp)
fmadd.d f15, f14, f15, f19, dyn
csrrs x20, fflags, x0
fcvt.d.lu f20, x18, rmm
csrrs x16, fflags, x0
fcvt.s.lu f14, x17, rne
csrrs x20, fflags, x0
fltq.s x19, f16, f18
csrrs x15, fflags, x0
fli.s f13, 0x1.0p-15
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
divw x15, x18, x18
fminm.d f15, f16, f20
csrrs x19, fflags, x0
remu x18, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, dyn
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fminm.s f19, f19, f14
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x13
fence.i
fsqrt.d f20, f20, rdn
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x9, 2415919035
sb x13, 15(x9)
c.nop
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fround.d f14, f20, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 17
fcvt.wu.s x13, f13, rdn
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
fmv.w.x f17, x19
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f17, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x15, 18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f20, x20, rtz
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x15, 1887
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x18, x18
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 4(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919067
c.sdsp x15, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x19, f14, f16
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x16
li x9, 2415919067
c.sw x15, 12(x9)
fminm.d f17, f16, f13
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x17
srli x19, x19, 37
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
slt x20, x17, x20
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 8(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x14
fsgnjx.s f13, f19, f17
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x17, x17, -1589
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srliw x17, x15, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1614113562 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x19
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner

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