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
li x13, 0xebae961e2cacc69c
li x14, 0x50dc86c13a95b11
li x15, 0xd6e0470b79de9fbc
li x16, 0xc96f8d3372b9b800
li x17, 0x41eb9ec2d4361ad5
li x18, 0xce7f51bd6a6cf6c7
li x19, 0xc861b0a00669d012
li x20, 0xdf5261b8a2999bfd
li x8, 0x5a6c642c84015ac3
fmv.d.x f13, x8
li x8, 0x745493d15bad9ab1
fmv.d.x f14, x8
li x8, 0x12f43d30032da1f8
fmv.d.x f15, x8
li x8, 0xdcc35daa44f8541d
fmv.d.x f16, x8
li x8, 0x89b13f3b4fa43937
fmv.d.x f17, x8
li x8, 0xf62bf4df19042fd8
fmv.d.x f18, x8
li x8, 0x8bfa694c825bbb0e
fmv.d.x f19, x8
li x8, 0x1dd96941968986d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x327487063938909f
sd x10, 0(x9)
li x10, 0x6499aa1712c36150
sd x10, 8(x9)
li x10, 0x612e7378cea3a809
sd x10, 16(x9)
li x10, 0x14b4b7c1abeaf1f
sd x10, 24(x9)
li x10, 0x4f5e852bf9d111bb
sd x10, 32(x9)
li x10, 0x3383d01786edbe8
sd x10, 40(x9)
li x10, 0xade0da5b17188773
sd x10, 48(x9)
li x10, 0x39a7efc09790a1d5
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
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x16, time, 6
srlw x18, x18, x14
fmaxm.s f16, f17, f18
csrrs x19, fflags, x0
mul x13, x16, x19
fence.i
flt.s x14, f13, f16
csrrs x18, fflags, x0
fmv.d.x f13, x20
csrrs x14, fflags, x0
fsub.s f13, f16, f19, rtz
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x13
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x16
fence.i
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 11(x8)
csrrs x14, fflags, x0
mulhu x18, x13, x18
divw x13, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f16, 16.0
csrrs x20, fflags, x0
fcvtmod.w.d x17, f18, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x16, f19, f19
csrrs x15, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x15, x18
li x11, 2415919071
sd x20, 3(x11)
c.and x13, x14
fmv.w.x f16, x17
csrrs x19, fflags, x0
remuw x18, x17, x14
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 10(x8)
fmv.d.x f14, x14
csrrs x15, fflags, x0
c.li x14, -30
c.addi16sp sp, 16
li x18, -2269264433748944496
csrrc x14, time, x18
li x8, 2415919058
sw x14, 2(x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x14, x20
fence.i
flt.d x17, f19, f19
csrrs x15, fflags, x0
csrrci x20, instret, 25
fcvt.l.s x14, f18, rmm
csrrs x13, fflags, x0
fle.s x18, f13, f13
csrrs x20, fflags, x0
fmin.d f18, f14, f17
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x19, x19, 28
c.and x14, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x16
c.mv x18, x14
fmsub.s f14, f18, f18, f17, rne
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919043
fld f15, 12(x12)
csrrs x16, fflags, x0
c.sub x13, x14
li x2, 2415919052
c.sdsp x13, 0(sp)
feq.s x16, f17, f16
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x16
fence.i
c.and x13, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x18, -232
fmaxm.s f17, f18, f18
csrrs x16, fflags, x0
fmadd.d f19, f18, f18, f17, rdn
csrrs x20, fflags, x0
li x13, 2297062187050798864
csrrs x18, dpc, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919069
lbu x17, 7(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x13
fcvt.lu.s x19, f15, dyn
csrrs x20, fflags, x0
fmv.w.x f16, x16
csrrs x20, fflags, x0
li x8, 2415919069
sb x14, 0(x8)
li x10, 2415919054
c.sw x13, 8(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919032
lw x20, 3(x10)
fcvt.wu.d x13, f20, dyn
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x20, 63
divuw x19, x16, x19
fminm.s f15, f15, f16
csrrs x17, fflags, x0
c.lui x19, 0xfffef
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f15, f19, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x20, x16, x19
fsgnjx.d f15, f14, f14
csrrs x16, fflags, x0
c.subw x13, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
fli.d f16, 0.875
csrrs x14, fflags, x0
fcvt.w.s x13, f19, dyn
csrrs x18, fflags, x0
fence.i
fcvt.l.s x14, f16, dyn
csrrs x17, fflags, x0
c.ebreak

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