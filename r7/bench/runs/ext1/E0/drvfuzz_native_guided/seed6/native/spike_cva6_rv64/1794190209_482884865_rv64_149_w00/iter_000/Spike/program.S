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
li x13, 0x53eba46fa9e0e2a3
li x14, 0xe1f7b590416486e4
li x15, 0xdb32aac1a8cc441f
li x16, 0xd62c52b5810aa996
li x17, 0xcae89a083292fd8a
li x18, 0xee4d8459bb3b0060
li x19, 0xcae621a628c818e1
li x20, 0xafe00443b0371831
li x8, 0xff9333c7d0da831d
fmv.d.x f13, x8
li x8, 0xdcf32474039ba5b9
fmv.d.x f14, x8
li x8, 0x2c831ddfc3d13c28
fmv.d.x f15, x8
li x8, 0x2948828621bf521f
fmv.d.x f16, x8
li x8, 0x151550aab9ae70a1
fmv.d.x f17, x8
li x8, 0xee84d2547043df28
fmv.d.x f18, x8
li x8, 0xb82c4709bd3dfc5
fmv.d.x f19, x8
li x8, 0x4a1709a1a865e5f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5b2ddac90533233
sd x10, 0(x9)
li x10, 0x27fc326bfdf60818
sd x10, 8(x9)
li x10, 0x4b4717af29ddc45
sd x10, 16(x9)
li x10, 0x63b32eb9ad491d14
sd x10, 24(x9)
li x10, 0x9da71ba46f26b26
sd x10, 32(x9)
li x10, 0xb1d2021cb9dbd6be
sd x10, 40(x9)
li x10, 0x429f53f7f713e388
sd x10, 48(x9)
li x10, 0xa296f483f73d6116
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2368833341 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x15, 56
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -196659820300289049 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7663336031553866233 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x14, dscratch0, 9
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -12
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1272965622 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 359338346 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.d f15, f20, f18
csrrs x18, fflags, x0
fmaxm.s f16, f18, f15
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x14
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
remuw x13, x13, x16
sub x20, x18, x19
srai x18, x16, 46
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
addw x19, x15, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 1
remu x16, x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x13, x18
fence.i
froundnx.s f16, f19, rup
csrrs x13, fflags, x0
sllw x19, x13, x18
fence.i
fence.i
fnmsub.s f16, f17, f16, f20, rmm
csrrs x15, fflags, x0
mulhu x19, x16, x20
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 9(x9)
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f17, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence orw, or
fltq.d x17, f13, f16
csrrs x16, fflags, x0
fmin.d f14, f17, f20
csrrs x17, fflags, x0
fsqrt.s f16, f13, rne
csrrs x20, fflags, x0
fcvtmod.w.d x17, f20, rtz
csrrs x15, fflags, x0
fcvtmod.w.d x18, f13, rtz
csrrs x18, fflags, x0
divuw x15, x17, x17
li x2, 2415919070
c.lwsp x13, 12(sp)
fcvt.d.l f18, x18, dyn
csrrs x19, fflags, x0
fcvt.d.w f16, x13
csrrs x13, fflags, x0
fence.i
fmsub.d f20, f20, f13, f16, rtz
csrrs x14, fflags, x0
c.nop
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, -32
fcvt.wu.s x14, f20, rdn
csrrs x20, fflags, x0
fsgnj.s f18, f13, f17
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x15, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, -20
remu x19, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x16, x14, x20
subw x14, x14, x19
divuw x14, x18, x15
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 15(x8)
csrrs x18, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 2(x10)
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f16, f16, f17, f16, dyn
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 7(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x19, 359
div x13, x19, x17
andi x16, x13, 662
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f13, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.s f17, f19
csrrs x17, fflags, x0
feq.d x16, f15, f19
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 3(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 31
c.li x16, 15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
rem x14, x15, x19
csrrwi x20, frm, 15
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
feq.s x20, f15, f17
csrrs x18, fflags, x0
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1537930133 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3639324197 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x13, x14, x20
fmv.x.w x16, f16
csrrs x18, fflags, x0
c.ebreak
fcvtmod.w.d x15, f18, rtz
csrrs x15, fflags, x0
fmin.s f13, f13, f17
csrrs x16, fflags, x0
fence.i
slli x14, x17, 4
fround.s f16, f15, rup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15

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