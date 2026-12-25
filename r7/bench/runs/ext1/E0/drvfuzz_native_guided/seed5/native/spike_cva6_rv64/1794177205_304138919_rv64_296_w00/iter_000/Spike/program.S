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
li x13, 0x72846404df548b7d
li x14, 0x4e380f3f781e8255
li x15, 0x2fdb4bd5f8decd90
li x16, 0xfa447b556fb89357
li x17, 0xc97af7965bc5e6eb
li x18, 0x3a17106af562e0a
li x19, 0x72e409982e297851
li x20, 0x34ae4f58a905388c
li x8, 0x1ac4a69b749ec1be
fmv.d.x f13, x8
li x8, 0xfa4716758151150
fmv.d.x f14, x8
li x8, 0x3bca8cdd870fa6a4
fmv.d.x f15, x8
li x8, 0x4a11ba00b315e803
fmv.d.x f16, x8
li x8, 0x8a243eb0e03f7e4c
fmv.d.x f17, x8
li x8, 0x489dfeba05d9db94
fmv.d.x f18, x8
li x8, 0xd1e4d08f35797fe
fmv.d.x f19, x8
li x8, 0xa14fb271edf54d82
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfe736de40218b437
sd x10, 0(x9)
li x10, 0x6ab6e590a9501746
sd x10, 8(x9)
li x10, 0xd38223f6e94a33d5
sd x10, 16(x9)
li x10, 0xe4272ea79d20c271
sd x10, 24(x9)
li x10, 0x7ad12bb9c044d304
sd x10, 32(x9)
li x10, 0x4c990a8df811bdbc
sd x10, 40(x9)
li x10, 0x180829f0a2c7ddab
sd x10, 48(x9)
li x10, 0xdd85b81b1b229c7d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x14, f16, f20
csrrs x14, fflags, x0
c.addw x15, x14
fence.i
c.li x16, -16
mul x17, x13, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
c.and x14, x13
fcvt.wu.s x14, f15, dyn
csrrs x14, fflags, x0
li x17, 555882932771700481
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x13, cycle, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x17
fcvt.l.d x17, f13, rne
csrrs x14, fflags, x0
fminm.d f16, f19, f19
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
addiw x15, x14, 237
feq.d x18, f16, f19
csrrs x16, fflags, x0
fmaxm.d f16, f20, f14
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
addiw x19, x16, -393
divw x15, x19, x16
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 15(x9)
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 758355471 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x15
c.add x19, x13
fmv.x.w x18, f18
csrrs x19, fflags, x0
fmaxm.s f19, f20, f17
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x15, x13
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 14(x8)
fence.i
froundnx.s f20, f17, dyn
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 4(x8)
li x12, 2415919050
c.sw x13, 0(x12)
slli x17, x13, 20
fminm.d f16, f17, f16
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x13, fflags, x0
li x2, 2415919034
c.sdsp x13, 0(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 47
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 25
fadd.s f13, f19, f19, rne
csrrs x17, fflags, x0
divw x18, x18, x14
fcvt.s.lu f16, x20, rdn
csrrs x17, fflags, x0
srai x16, x17, 44
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x15, x17, 52
fence.i
fence.i
remuw x17, x15, x19
c.srli x14, 63
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3422602806 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3413603927 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f17, f17, f15, rmm
csrrs x14, fflags, x0
li x14, -9210790972219264336
csrrc x16, mtval, x14
fmadd.d f18, f19, f18, f19, rtz
csrrs x13, fflags, x0
divuw x16, x19, x16
froundnx.d f13, f14, rdn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
divuw x14, x18, x13
li x2, 2415919050
c.swsp x19, 12(sp)
fcvt.lu.s x20, f18, rne
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x15
li x10, 2415919035
lh x14, 9(x10)
c.srli x15, 13
mulhsu x15, x19, x14
fence.i
fsub.d f15, f19, f19, rmm
csrrs x20, fflags, x0
fence.i
fence.i
divuw x13, x19, x18
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x13
fcvt.d.w f15, x16
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x9)
fadd.s f20, f19, f17, dyn
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f14, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x18, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 7(x8)
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x20
remuw x18, x18, x14
xori x16, x16, -1634
fmul.d f15, f13, f14, dyn
csrrs x19, fflags, x0
fcvt.l.d x15, f14, rup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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