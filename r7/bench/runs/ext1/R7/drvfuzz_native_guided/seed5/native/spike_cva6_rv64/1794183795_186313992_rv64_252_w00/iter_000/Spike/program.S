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
li x13, 0x970e1bdcae39af3b
li x14, 0x801846ccac7eaf77
li x15, 0xfbd8e11346136430
li x16, 0xc357c4a6d8c918d8
li x17, 0xbba674c39f3026fb
li x18, 0x47aa912013ab09be
li x19, 0x5b9d15d8cc9480c4
li x20, 0xfda47181b7358042
li x8, 0x24deb20547a7f122
fmv.d.x f13, x8
li x8, 0x79d8efa175d17c2e
fmv.d.x f14, x8
li x8, 0x506527e0b6f1333b
fmv.d.x f15, x8
li x8, 0xac94ff7c6db16c7e
fmv.d.x f16, x8
li x8, 0xcd93287204e43ab4
fmv.d.x f17, x8
li x8, 0x509a44531087f0e8
fmv.d.x f18, x8
li x8, 0xca6ef153d25714eb
fmv.d.x f19, x8
li x8, 0xa4270c22eef2c6d3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xac0b9bd6f59218a8
sd x10, 0(x9)
li x10, 0x430dded3d2b13639
sd x10, 8(x9)
li x10, 0xcc0d0c8a43f9e870
sd x10, 16(x9)
li x10, 0xcf8c55347c177ae0
sd x10, 24(x9)
li x10, 0x94861e60bac65963
sd x10, 32(x9)
li x10, 0xec580bc4221b9800
sd x10, 40(x9)
li x10, 0x1f65f4619d281264
sd x10, 48(x9)
li x10, 0x599294e7ce847c3e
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
divu x20, x15, x16
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x20
fcvt.wu.s x13, f18, dyn
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3233400298 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1812989367 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
rem x16, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 778364415 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3419385778 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mul x16, x17, x18
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x19
c.ebreak
fence.i
fence.i
or x16, x18, x19
li x19, 1455411058850899819
csrrs x16, dscratch1, x19
fmv.x.d x16, f20
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6068523654543060490 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvtmod.w.d x14, f18, rtz
csrrs x13, fflags, x0
fmv.w.x f16, x14
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -16
fence.i
fmadd.s f16, f20, f16, f16, rne
csrrs x14, fflags, x0
slliw x20, x13, 0
andi x18, x15, 623
fleq.s x20, f16, f19
csrrs x15, fflags, x0
divu x19, x20, x15
fence.i
c.lui x19, 0x2
c.addw x14, x13
fsgnjx.d f13, f19, f19
csrrs x18, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 8(x12)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x17, x19, x16
fminm.s f14, f17, f16
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, 13
fcvt.lu.s x18, f15, rmm
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x11, 2415919070
sb x19, 12(x11)
remu x18, x13, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x19, x13
fcvt.d.s f16, f18
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x14, x14
fsub.d f18, f18, f13, dyn
csrrs x15, fflags, x0
flt.d x19, f20, f13
csrrs x14, fflags, x0
fcvt.s.w f19, x14, dyn
csrrs x17, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 9(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x18, 692
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x15, fflags, x0
fmadd.d f13, f20, f16, f15, dyn
csrrs x15, fflags, x0
fence.i
fcvt.wu.s x14, f13, rtz
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
div x17, x19, x18
remuw x16, x18, x13
fadd.s f18, f15, f15, dyn
csrrs x19, fflags, x0
fence r, ior
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x18, x15, 1647
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8587020860224275900 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5727856426677752876 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -3500704692711071990
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval, x13
sltiu x19, x14, 1686
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x16
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
fmaxm.s f16, f20, f15
csrrs x20, fflags, x0
fleq.s x17, f15, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x18, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 8(x9)
csrrs x13, fflags, x0
fnmadd.d f18, f14, f17, f19, rup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
fnmadd.d f16, f19, f15, f20, rmm
csrrs x14, fflags, x0
li x12, 2415919060
c.sw x15, 4(x12)
li x10, 2415919063
fld f17, 13(x10)
csrrs x18, fflags, x0
li x9, 2415919070
c.ld x15, 16(x9)
fminm.s f17, f16, f20
csrrs x20, fflags, x0
fmul.d f19, f17, f15, rdn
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