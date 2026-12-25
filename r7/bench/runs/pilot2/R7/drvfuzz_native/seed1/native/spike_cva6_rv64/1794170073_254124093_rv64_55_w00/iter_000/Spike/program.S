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
li x13, 0x840e5f2e9732d6b5
li x14, 0x96f2772b8353f0c7
li x15, 0x43f747cf9f0c05b
li x16, 0xf6f928019752fd51
li x17, 0x6bde249ba0a365ba
li x18, 0x6c59fcab95e20884
li x19, 0xe9fe3d42b3c19110
li x20, 0xf13ad5d14808bd07
li x8, 0x4476f4374e10368e
fmv.d.x f13, x8
li x8, 0x4c6491246819cb67
fmv.d.x f14, x8
li x8, 0xb39cd983cebe5246
fmv.d.x f15, x8
li x8, 0xa2863702c671de00
fmv.d.x f16, x8
li x8, 0xa7510d6fe31fa6c2
fmv.d.x f17, x8
li x8, 0x3aa35c66d35bd087
fmv.d.x f18, x8
li x8, 0xf8986b8a1036c3bd
fmv.d.x f19, x8
li x8, 0xf414a83e75ae1fd7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb676f4352c2df428
sd x10, 0(x9)
li x10, 0x997c1ed75fc2bb99
sd x10, 8(x9)
li x10, 0x5395bc063dd5c8ec
sd x10, 16(x9)
li x10, 0xea66d55e8e4dd420
sd x10, 24(x9)
li x10, 0x6f35aa54c339c857
sd x10, 32(x9)
li x10, 0x5cada553abc5d040
sd x10, 40(x9)
li x10, 0xaaf331942ca2cfc8
sd x10, 48(x9)
li x10, 0xdecd8d2f7cfaacfd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x13, 1926
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 8
li x2, 2415919039
c.lwsp x16, 4(sp)
fmv.w.x f15, x14
csrrs x14, fflags, x0
fence.tso
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
fli.s f19, 0.375
csrrs x18, fflags, x0
fence.i
fence.i
remu x16, x16, x19
li x9, 2415919069
c.sw x13, 8(x9)
fcvt.d.wu f19, x19
csrrs x20, fflags, x0
mulw x20, x15, x16
divuw x15, x14, x14
lui x20, 770048
c.and x13, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 14
or x18, x19, x18
fence.i
fnmadd.d f17, f20, f18, f15, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 4(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 437057061 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1043063418 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f16, f16, f13
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x16
fminm.s f15, f19, f17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f16, f18, f14, f15, rdn
csrrs x13, fflags, x0
remu x16, x15, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
fmul.s f13, f19, f17, rtz
csrrs x13, fflags, x0
fsgnj.s f15, f17, f19
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8074574454442648170 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5190070854556513170 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x20, x15, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x13
fcvt.d.l f16, x16, rne
csrrs x13, fflags, x0
li x10, 2415919033
sw x16, 4(x10)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x19, f20, f15
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x17, -745
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f13, x17
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x18
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -905
and x13, x15, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919070
c.swsp x18, 12(sp)
mulh x14, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f15, f20, f20, dyn
csrrs x20, fflags, x0
c.li x18, -19
remuw x16, x13, x20
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x19
fence r, rw
li x11, 2415919032
c.sw x13, 4(x11)
fmax.d f19, f13, f20
csrrs x14, fflags, x0
fcvt.d.wu f15, x17
csrrs x18, fflags, x0
li x12, 2415919048
c.lw x15, 12(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rup
csrrs x15, fflags, x0
slt x14, x13, x17
c.mv x15, x19
fltq.s x19, f15, f17
csrrs x18, fflags, x0
sra x19, x14, x14
fence.i
fcvt.lu.d x13, f19, rne
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x13, f17, f20
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.or x15, x15
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x17, -25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f14, f19, f16
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x18
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x11, 2415919064
lbu x18, 14(x11)
froundnx.s f14, f13, rup
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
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