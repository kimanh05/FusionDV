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
li x13, 0x3c546e16144ad14c
li x14, 0x5180c74218a6f4bc
li x15, 0xc43266bdecb2ed8a
li x16, 0xd4acfd5a5f9a6cdc
li x17, 0x3921868defc157c1
li x18, 0x8aa126cc42856a38
li x19, 0x47e24a7fa287698f
li x20, 0x49ed14b30cc1189e
li x8, 0xf9e57da1c445718f
fmv.d.x f13, x8
li x8, 0x83c24e0bcfe830b7
fmv.d.x f14, x8
li x8, 0x8cc2a9756feb83e2
fmv.d.x f15, x8
li x8, 0x6af125ce62248823
fmv.d.x f16, x8
li x8, 0x41d0b8c43e24520
fmv.d.x f17, x8
li x8, 0x9a2b79426e3277a9
fmv.d.x f18, x8
li x8, 0xf29d27f1872014bd
fmv.d.x f19, x8
li x8, 0x46d407b445db13f8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd71ca6923e26aa55
sd x10, 0(x9)
li x10, 0x5ec187481453b526
sd x10, 8(x9)
li x10, 0xad539d29e81f7276
sd x10, 16(x9)
li x10, 0xd9976d3e363e75a4
sd x10, 24(x9)
li x10, 0xe9b086759b2a51ed
sd x10, 32(x9)
li x10, 0x5739a9963b062efc
sd x10, 40(x9)
li x10, 0xf73b538db6bd1b4a
sd x10, 48(x9)
li x10, 0x18e1c72b3ae0a1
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
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 31
fli.d f13, 0.5
csrrs x20, fflags, x0
csrrci x15, frm, 1
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
srliw x15, x20, 16
fmv.d.x f15, x17
csrrs x18, fflags, x0
fence.i
fence.i
fsqrt.d f16, f16, rup
csrrs x13, fflags, x0
mulhsu x17, x15, x15
li x9, 2415919072
c.lw x15, 8(x9)
fence.i
li x12, 2415919042
fsw f17, 10(x12)
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rdn
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919058
sh x17, 1(x11)
rem x15, x17, x18
csrrwi x13, dscratch1, 21
li x10, 2415919049
lw x14, 4(x10)
fnmadd.s f20, f14, f14, f20, rup
csrrs x20, fflags, x0
fadd.s f15, f20, f13, rmm
csrrs x13, fflags, x0
fence.i
fmaxm.s f18, f14, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraiw x17, x18, 25
fcvt.d.w f18, x17
csrrs x19, fflags, x0
mulw x16, x16, x19
fmax.s f19, f15, f15
csrrs x20, fflags, x0
fsgnj.d f20, f18, f13
csrrs x17, fflags, x0
fdiv.s f16, f15, f16, dyn
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
fence.i
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 16(x11)
remuw x15, x19, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x20, f16
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f13, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 33
divuw x17, x18, x16
c.mv x16, x15
sraiw x18, x17, 10
c.nop
slli x16, x14, 53
divu x15, x14, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x13, 1559
fence.i
fence.i
c.or x13, x13
fcvt.d.lu f19, x14, dyn
csrrs x14, fflags, x0
fmv.d.x f15, x19
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x20, x20
fence.i
feq.d x18, f14, f15
csrrs x13, fflags, x0
li x12, 2415919064
sh x16, 7(x12)
andi x19, x15, -2037
fsgnjx.s f17, f16, f16
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
addiw x16, x18, 856
mulh x19, x14, x13
c.add x16, x17
fmaxm.d f17, f13, f19
csrrs x14, fflags, x0
fmaxm.s f19, f20, f15
csrrs x18, fflags, x0
and x18, x17, x14
slti x14, x13, -1825
fsub.s f16, f14, f19, rmm
csrrs x20, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnjn.s f16, f19, f13
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2391910902 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2140465518 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
flt.d x17, f20, f17
csrrs x20, fflags, x0
fnmsub.d f15, f20, f16, f18, dyn
csrrs x18, fflags, x0
fsub.d f15, f15, f19, rne
csrrs x20, fflags, x0
addw x18, x13, x18
fclass.s x17, f17
csrrs x15, fflags, x0
fadd.d f20, f17, f15, rne
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x16
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x14, -15
fcvt.wu.s x19, f15, dyn
csrrs x15, fflags, x0
fcvt.s.wu f19, x19, rne
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x14
mulhu x19, x16, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand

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