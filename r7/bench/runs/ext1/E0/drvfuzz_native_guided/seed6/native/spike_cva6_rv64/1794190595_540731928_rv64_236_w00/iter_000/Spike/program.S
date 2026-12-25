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
li x13, 0xbd1c966bc25812ad
li x14, 0xd04f19ac4ef04a64
li x15, 0x2adb7ba465d9f0f9
li x16, 0xd6f680dc82afb508
li x17, 0x4072659ccde425a1
li x18, 0xb6757157b60e8953
li x19, 0x577b07c8ed3ee0fa
li x20, 0x80bb7970025cc39d
li x8, 0xa83648376dfb22cc
fmv.d.x f13, x8
li x8, 0xb9a44b3cbbbb58f4
fmv.d.x f14, x8
li x8, 0xf355e7ce75dadf92
fmv.d.x f15, x8
li x8, 0x853dba4746048bb
fmv.d.x f16, x8
li x8, 0xbec6e27d448ca4ed
fmv.d.x f17, x8
li x8, 0x8f434324f4d52467
fmv.d.x f18, x8
li x8, 0xb81f4c1e23800c
fmv.d.x f19, x8
li x8, 0xe2648d7594116d74
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6d9810b3b8c46af2
sd x10, 0(x9)
li x10, 0xff524d0b721ae8c1
sd x10, 8(x9)
li x10, 0x8f24c7f5027de08d
sd x10, 16(x9)
li x10, 0x111121fb30d29565
sd x10, 24(x9)
li x10, 0x5cc19dc45278723c
sd x10, 32(x9)
li x10, 0x1e8e9eeeb5473d29
sd x10, 40(x9)
li x10, 0xccf035fa506fec25
sd x10, 48(x9)
li x10, 0xe3e132515158f519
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
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x15, x20, -291
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x19
li x9, 2415919033
lbu x20, 1(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x20, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, dyn
csrrs x13, fflags, x0
div x18, x14, x13
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x14, x17
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, 13
fence.i
flt.d x18, f20, f17
csrrs x17, fflags, x0
fmv.x.w x17, f17
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x14, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x20, x16, x20
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 12(x12)
csrrs x13, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 2(x11)
csrrs x13, fflags, x0
c.and x15, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x13, 52
fsub.d f19, f17, f16, rdn
csrrs x18, fflags, x0
fltq.d x13, f20, f19
csrrs x15, fflags, x0
fcvt.d.s f20, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919064
sh x15, 15(x12)
c.srli x13, 11
c.addiw x15, -10
li x2, 2415919053
c.sdsp x14, 0(sp)
c.and x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x20
li x19, 1140854088
csrrc x18, dcsr, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fmadd.s f16, f17, f17, f15, rmm
csrrs x20, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 10(x8)
csrrs x18, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x17, -6110961412918461889
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x17, mtval2, x17
fsqrt.d f17, f18, dyn
csrrs x17, fflags, x0
mul x16, x17, x19
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
fence.i
fli.d f18, 8.0
csrrs x19, fflags, x0
fence.i
sraw x15, x16, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 3
fmul.s f16, f13, f13, rmm
csrrs x15, fflags, x0
fadd.d f15, f16, f19, dyn
csrrs x15, fflags, x0
fence.i
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x13
fleq.d x19, f13, f17
csrrs x19, fflags, x0
remu x15, x17, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
feq.s x14, f14, f15
csrrs x19, fflags, x0
sltu x14, x15, x16
rem x15, x15, x13
li x19, 8017508388526952935
csrrw x15, dscratch0, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x14
fmadd.s f20, f19, f16, f20, rup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 9(x10)
csrrs x17, fflags, x0
li x17, 2
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, frm, x17
li x8, 2415919038
fsw f14, 9(x8)
csrrs x19, fflags, x0
li x12, 2415919065
ld x13, 4(x12)
c.subw x15, x13
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x11)
fence.i
fsgnjn.d f13, f15, f14
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x14
li x11, 2415919067
c.sw x15, 16(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x18, x18, 40
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f15, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x15, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f13, f20, f19, f18, rup
csrrs x13, fflags, x0
sra x16, x19, x14
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x14, x20
fleq.s x14, f13, f16
csrrs x16, fflags, x0
fcvt.w.d x17, f19, dyn
csrrs x18, fflags, x0
fltq.s x20, f19, f17
csrrs x18, fflags, x0
sra x15, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x19, f20, f18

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