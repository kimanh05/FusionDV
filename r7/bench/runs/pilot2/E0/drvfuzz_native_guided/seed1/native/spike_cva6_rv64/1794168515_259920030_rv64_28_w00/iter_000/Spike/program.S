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
li x13, 0xc55818d15e9614c3
li x14, 0x544b4d9f1f0cd22
li x15, 0x460e73164c0a804c
li x16, 0x1842089798188d11
li x17, 0xc5b55e24ce9615d0
li x18, 0x18cb7582ea065d40
li x19, 0x28103eb1ce12066c
li x20, 0xcaaa3fccc16687cc
li x8, 0x9b9be9bbd381813
fmv.d.x f13, x8
li x8, 0x9ef200a2ae96d676
fmv.d.x f14, x8
li x8, 0xad14e3e995615842
fmv.d.x f15, x8
li x8, 0x595c437db563acb7
fmv.d.x f16, x8
li x8, 0x825786b864af6ca3
fmv.d.x f17, x8
li x8, 0x849b45183da4ea10
fmv.d.x f18, x8
li x8, 0xa1ad74b4562c271d
fmv.d.x f19, x8
li x8, 0xdb57e37456dae188
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x72f202c307643c4e
sd x10, 0(x9)
li x10, 0xc17eb61292405f5f
sd x10, 8(x9)
li x10, 0x521fd5d6f2effc02
sd x10, 16(x9)
li x10, 0xed052c7502fb8fac
sd x10, 24(x9)
li x10, 0x5f261f51463614a8
sd x10, 32(x9)
li x10, 0x141a987801d74c8
sd x10, 40(x9)
li x10, 0x26bb934f0b0ea246
sd x10, 48(x9)
li x10, 0x2dd2be40dffcf34d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
c.add x18, x14
fence.i
fli.s f13, 0.25
csrrs x20, fflags, x0
fence.i
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, dyn
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x15, x14, 933
fltq.d x19, f15, f20
csrrs x16, fflags, x0
c.andi x15, -17
fsgnj.d f19, f17, f18
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f20, f17, dyn
csrrs x20, fflags, x0
slti x14, x15, -801
fsgnjn.d f16, f17, f14
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x14, 15
remu x20, x14, x19
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x17, f20, f20
csrrs x20, fflags, x0
froundnx.d f15, f15, rdn
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 34
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rdn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x20, mcause, 27
csrrwi x14, cycle, 0
fnmadd.d f14, f14, f20, f13, rdn
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x20, x19, x13
fleq.s x14, f17, f13
csrrs x15, fflags, x0
fcvt.d.wu f14, x15
csrrs x18, fflags, x0
fli.d f15, 0.75
csrrs x13, fflags, x0
c.mv x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f20, f19, f13, rdn
csrrs x14, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x19
fadd.s f16, f18, f18, dyn
csrrs x13, fflags, x0
fmax.s f16, f19, f20
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f17, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x16
fcvt.l.s x15, f20, dyn
csrrs x16, fflags, x0
fcvt.d.l f18, x15, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnjn.d f20, f19, f19
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x11)
csrrsi x19, fflags, 9
subw x17, x20, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
mulh x17, x20, x14
li x8, 2415919033
sd x14, 11(x8)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x18
fadd.s f17, f18, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 2(x11)
fence.i
li x13, 25
csrrs x19, fflags, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fsub.d f15, f15, f15, dyn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, dyn
csrrs x20, fflags, x0
addi x15, x14, -2018
fleq.d x19, f18, f13
csrrs x14, fflags, x0
fcvt.s.d f16, f14, rdn
csrrs x17, fflags, x0
li x15, 1073840924
csrrw x18, dcsr, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, -17
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 15(x10)
c.li x14, 8
c.srai x13, 12
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x13, x17, x18
li x15, -1 # SDModel boundary_value: integer boundary operand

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