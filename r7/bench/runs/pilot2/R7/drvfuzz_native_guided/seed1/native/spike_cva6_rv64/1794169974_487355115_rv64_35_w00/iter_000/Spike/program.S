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
li x13, 0xa12faf89f30f8826
li x14, 0x2140006428757d92
li x15, 0x52beb0d0281193fc
li x16, 0x856fc77e60508f12
li x17, 0xe9e5dce06772f650
li x18, 0xdc9bcb86c6f96b28
li x19, 0xe268e5c1a30fc4a2
li x20, 0x4f53251d71cd1d3d
li x8, 0xf0627dce56d5311b
fmv.d.x f13, x8
li x8, 0xa832ea57ec538998
fmv.d.x f14, x8
li x8, 0xbff05a744a14da9c
fmv.d.x f15, x8
li x8, 0xc841521b0308ceb1
fmv.d.x f16, x8
li x8, 0xb26f3f4f57ef33e1
fmv.d.x f17, x8
li x8, 0x4b90e6287663b172
fmv.d.x f18, x8
li x8, 0x585abcf83a579757
fmv.d.x f19, x8
li x8, 0x9950796893fe2b60
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcd46fbc4e9eb1588
sd x10, 0(x9)
li x10, 0xb5e6efb11a582f02
sd x10, 8(x9)
li x10, 0x9e7a77e620fbef23
sd x10, 16(x9)
li x10, 0x27219c73a798e835
sd x10, 24(x9)
li x10, 0xba3d24e6e62b5eea
sd x10, 32(x9)
li x10, 0xe9fa5d3b3c40268c
sd x10, 40(x9)
li x10, 0x9eb8af12f25ca42f
sd x10, 48(x9)
li x10, 0x2a73f06646c8e19c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fminm.s f19, f18, f17
csrrs x15, fflags, x0
fence.i
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 9(x8)
csrrs x13, fflags, x0
div x18, x19, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
xor x20, x19, x16
xori x19, x17, 1259
fence.i
fcvt.d.w f16, x20
csrrs x20, fflags, x0
fnmadd.d f18, f14, f18, f20, dyn
csrrs x14, fflags, x0
csrrsi x14, frm, 31
fence.i
c.srai x13, 50
fcvt.wu.d x20, f14, rne
csrrs x16, fflags, x0
flt.s x13, f14, f15
csrrs x15, fflags, x0
fnmsub.d f13, f19, f14, f14, dyn
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
fcvt.w.s x17, f13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sltu x18, x13, x19
c.addiw x16, -10
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x11, 2415919045
sd x13, 11(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.s.lu f20, x16, dyn
csrrs x15, fflags, x0
fence.i
li x11, 2415919063
sw x19, 15(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919072
fsd f18, 0(x11)
csrrs x18, fflags, x0
fmaxm.d f13, f14, f13
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x18, x20
c.xor x15, x13
li x18, 0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x20, frm, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x20, 1
fcvt.s.w f15, x14, rmm
csrrs x13, fflags, x0
fnmsub.d f14, f17, f20, f20, rne
csrrs x13, fflags, x0
fmv.x.d x19, f15
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
fcvt.l.s x16, f15, rup
csrrs x18, fflags, x0
mul x19, x20, x18
mulw x17, x15, x13
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x12)
fround.d f13, f17, dyn
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 8(x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rup
csrrs x20, fflags, x0
csrrwi x18, dscratch0, 6
remw x15, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f18, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltiu x15, x16, 1128
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x15, -1195
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x18, 5
fence.tso
mulw x19, x13, x15
c.nop
sra x16, x17, x15
fence.i
fclass.s x20, f13
csrrs x19, fflags, x0
fcvt.d.s f15, f16
csrrs x13, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x8)
fltq.d x16, f16, f15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3529668975656804144 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -5802492795157339373 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x13
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x19, x17
slti x13, x17, -1280
li x2, 2415919037
c.swsp x14, 12(sp)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 4(x9)
li x14, 6537622871257301780
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch0, x14
c.or x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1263302362 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2050294520 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 15(x8)
fmsub.s f13, f18, f18, f20, rup
csrrs x15, fflags, x0
fsgnj.s f16, f18, f20
csrrs x17, fflags, x0
fence.i
fnmsub.s f17, f17, f17, f16, dyn
csrrs x13, fflags, x0
mul x16, x17, x16
mulw x18, x15, x19
addi x15, x14, -1479
fcvt.w.d x19, f18, rmm
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x15, x17
fsgnjn.s f17, f17, f17
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
c.li x13, -4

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