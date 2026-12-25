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
li x13, 0xd93e5027cd1ae92b
li x14, 0xdbb05bcd511d5b2c
li x15, 0xff66202b9893cf1d
li x16, 0x19252f6b730c112
li x17, 0xe84ce87113fd6f60
li x18, 0xadb5c2d3ea0c33a0
li x19, 0x7b7cbadb67737878
li x20, 0x213bf49c9977161a
li x8, 0x967072429301c697
fmv.d.x f13, x8
li x8, 0x3abdab8f4209371f
fmv.d.x f14, x8
li x8, 0x92260df27d3781a9
fmv.d.x f15, x8
li x8, 0x4728c62881f23311
fmv.d.x f16, x8
li x8, 0x1f5337848e80889a
fmv.d.x f17, x8
li x8, 0x12c8132e6e7db7c2
fmv.d.x f18, x8
li x8, 0x6b6abc0e94c17854
fmv.d.x f19, x8
li x8, 0x91cef69d58b5ae39
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xac519d416555047a
sd x10, 0(x9)
li x10, 0x8113532581a20ca8
sd x10, 8(x9)
li x10, 0x757a7f631884f120
sd x10, 16(x9)
li x10, 0x1b20a2d1239de684
sd x10, 24(x9)
li x10, 0xb63f023ebd3b71d
sd x10, 32(x9)
li x10, 0x5db250f7c438aff5
sd x10, 40(x9)
li x10, 0x8487d29f46d8406c
sd x10, 48(x9)
li x10, 0xa2b839a1b92e16ad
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
ori x17, x15, -537
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x9, 2415919037
sw x17, 7(x9)
mul x20, x15, x16
fence.i
fltq.d x18, f14, f15
csrrs x19, fflags, x0
fcvt.s.w f17, x15, rdn
csrrs x20, fflags, x0
c.subw x15, x14
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
sltu x18, x14, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x15, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, rdn
csrrs x19, fflags, x0
c.srli x13, 11
fcvt.wu.d x18, f20, rne
csrrs x20, fflags, x0
fminm.d f13, f19, f16
csrrs x18, fflags, x0
fmul.d f17, f19, f17, rne
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
fadd.s f13, f19, f16, rup
csrrs x17, fflags, x0
fsgnj.s f15, f14, f18
csrrs x16, fflags, x0
fmsub.s f14, f19, f13, f13, rtz
csrrs x20, fflags, x0
fmadd.d f13, f18, f17, f16, rup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x16, x18, x19
li x10, 2415919070
c.lw x14, 4(x10)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x14
fcvt.s.wu f14, x13, rdn
csrrs x19, fflags, x0
c.li x15, -19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -18
sraiw x14, x19, 7
fminm.s f18, f14, f17
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x20, x15, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x19, fflags, x0
fminm.s f18, f20, f13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x15, 0xfffee
fence.i
fence.i
fcvt.d.lu f20, x17, rdn
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x18
slli x14, x16, 47
rem x17, x20, x13
csrrsi x20, mtval2, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x14, f20, dyn
csrrs x17, fflags, x0
fence.i
c.addw x13, x13
froundnx.d f17, f13, rmm
csrrs x16, fflags, x0
fence.i
remw x17, x18, x18
fleq.d x16, f15, f14
csrrs x14, fflags, x0
fsub.d f20, f16, f17, dyn
csrrs x15, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 2(x9)
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x14, x13
csrrsi x19, instret, 1
fcvt.d.s f15, f17
csrrs x20, fflags, x0
fsgnj.d f13, f17, f18
csrrs x17, fflags, x0
divw x13, x16, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x16, x19
mulhu x14, x14, x18
fmadd.d f20, f18, f19, f16, rtz
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x13
c.addi16sp sp, 16
or x20, x14, x18
fnmsub.d f16, f13, f14, f19, dyn
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
fcvt.d.lu f17, x17, rup
csrrs x18, fflags, x0
fence.i
fmaxm.s f15, f18, f13
csrrs x15, fflags, x0
li x10, 2415919040
lh x19, 11(x10)
csrrci x20, mtval, 8
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x18
fmin.s f14, f18, f15
csrrs x20, fflags, x0
li x11, 2415919041
fsw f17, 14(x11)
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 1(x9)
csrrs x17, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x19, fflags, x0
li x2, 2415919058
c.sdsp x17, 0(sp)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 7(x9)
add x20, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2966447032049418678
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, mscratch, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
addw x14, x17, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, -1936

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