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
li x13, 0x6b871e729ce4619c
li x14, 0xf2dca5bbea856591
li x15, 0x287fcb474bd76e7
li x16, 0x2072fb0ec641a45
li x17, 0x868e25984edff05a
li x18, 0x6909375744a4c067
li x19, 0xc1d09a07c14b08b9
li x20, 0x1a51dec188b24aae
li x8, 0xe7d3e9be2d52d7a5
fmv.d.x f13, x8
li x8, 0xa676312bb51bd999
fmv.d.x f14, x8
li x8, 0xad633122bab447fb
fmv.d.x f15, x8
li x8, 0xef229373205a4458
fmv.d.x f16, x8
li x8, 0x4684a48383701f0c
fmv.d.x f17, x8
li x8, 0x4fc9582606f7e8f5
fmv.d.x f18, x8
li x8, 0xaa51ca521be8e443
fmv.d.x f19, x8
li x8, 0x32ba0efc1e8341e8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6db4f286ca365108
sd x10, 0(x9)
li x10, 0x92cc41c090eb6fae
sd x10, 8(x9)
li x10, 0x48db401143dc0cc
sd x10, 16(x9)
li x10, 0x37cd660bcd735961
sd x10, 24(x9)
li x10, 0xff5bef5b25e477cd
sd x10, 32(x9)
li x10, 0xf234d1287f303cde
sd x10, 40(x9)
li x10, 0xce853626a3cf3479
sd x10, 48(x9)
li x10, 0x40166045d157318e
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
fminm.d f15, f20, f19
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 6
fmadd.d f16, f18, f20, f17, rne
csrrs x14, fflags, x0
c.lui x14, 0xfffe7
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x16
divw x14, x20, x13
fsgnjx.s f15, f14, f13
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 3(x12)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x16, 1546
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x17
mulhsu x19, x19, x15
fcvtmod.w.d x17, f18, rtz
csrrs x14, fflags, x0
li x8, 2415919072
c.sw x14, 0(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f17, f13, f20
csrrs x20, fflags, x0
li x11, 2415919065
c.lw x14, 0(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x17
fmul.s f17, f19, f17, rdn
csrrs x17, fflags, x0
c.lui x16, 0xfffec
fence.i
c.and x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x20
fmul.s f13, f20, f20, dyn
csrrs x18, fflags, x0
fsqrt.s f17, f20, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1863513179 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.d x20, f20, f17
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x17, x17
xor x15, x16, x13
fmaxm.d f18, f13, f15
csrrs x18, fflags, x0
li x14, 3
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x16, frm, x14
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 23
srliw x15, x20, 3
sll x17, x14, x13
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x18
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 7(x9)
csrrs x15, fflags, x0
fence.i
flt.s x13, f15, f13
csrrs x18, fflags, x0
li x15, 1404988995732046734
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval, x15
fence.i
fence.i
fsgnjx.d f13, f17, f13
csrrs x18, fflags, x0
li x2, 2415919039
c.lwsp x16, 12(sp)
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x20, x19, x20
c.or x15, x14
fminm.d f15, f15, f19
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 943694305 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 151478006 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x17, x15, x14
li x2, 2415919052
c.lwsp x20, 4(sp)
csrrwi x13, fflags, 26
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x14, 1720
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x18, 2
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, frm, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 22
fence.i
slt x14, x13, x19
c.andi x13, -16
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x13, x20, x17
fsgnjn.s f13, f19, f16
csrrs x16, fflags, x0
fcvt.lu.s x15, f20, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x13, 1408
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x19
fsub.s f17, f16, f16, rne
csrrs x14, fflags, x0
fleq.d x20, f19, f15
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x15, x17, x20
fminm.d f13, f17, f13
csrrs x15, fflags, x0
fmax.s f18, f17, f20
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x18, x18, x16
froundnx.s f13, f17, rtz
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f18, f14, f18, rtz
csrrs x17, fflags, x0
fmin.d f13, f14, f19
csrrs x20, fflags, x0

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