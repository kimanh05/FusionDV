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
li x13, 0x7e6ad1f2cfa829dc
li x14, 0x6eb913eb6ed30300
li x15, 0xe39f4979983e72b8
li x16, 0x24249fc7399e5a85
li x17, 0x932f3dae977db28a
li x18, 0x4ff2267749a50e26
li x19, 0x62eb822dd6e45b9f
li x20, 0x3a8cbb70e839de87
li x8, 0x13e78722cd66976a
fmv.d.x f13, x8
li x8, 0xe81b82ef6a7eacdb
fmv.d.x f14, x8
li x8, 0xd5ea8451a30e6fc5
fmv.d.x f15, x8
li x8, 0x375a3fcf59a5a003
fmv.d.x f16, x8
li x8, 0xf0b125cf2710bffb
fmv.d.x f17, x8
li x8, 0x9108eda661493f6
fmv.d.x f18, x8
li x8, 0x8bb2b61473552016
fmv.d.x f19, x8
li x8, 0x1ed60fd783e85cbc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x70234c293d3c7373
sd x10, 0(x9)
li x10, 0xc63789ac68c28712
sd x10, 8(x9)
li x10, 0xca671962a1ac32bf
sd x10, 16(x9)
li x10, 0xc7a0bb9b4a44c47e
sd x10, 24(x9)
li x10, 0x54df3647063f2abe
sd x10, 32(x9)
li x10, 0x7a1c26687b3fd2af
sd x10, 40(x9)
li x10, 0x9df5cdd057152f5d
sd x10, 48(x9)
li x10, 0x81b7d273e82d08d6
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
c.nop
div x18, x20, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x16
fcvt.s.d f14, f13, dyn
csrrs x15, fflags, x0
divw x17, x14, x19
mulhsu x17, x19, x14
li x10, 2415919036
lbu x14, 11(x10)
fclass.s x14, f19
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
fence.i
fleq.s x20, f18, f16
csrrs x16, fflags, x0
c.li x20, -24
fmaxm.d f15, f17, f17
csrrs x18, fflags, x0
fli.s f19, 0.625
csrrs x14, fflags, x0
fsgnjn.s f16, f17, f19
csrrs x13, fflags, x0
fcvt.s.l f14, x15, dyn
csrrs x15, fflags, x0
fence.i
fence.i
div x19, x20, x20
fsub.s f13, f18, f16, rne
csrrs x16, fflags, x0
fcvt.wu.d x20, f14, dyn
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
froundnx.s f14, f16, rdn
csrrs x16, fflags, x0
divuw x19, x19, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f16, f13, f13, rup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x16
c.lui x19, 0x1
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 5
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x16
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f16, f19, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.d f15, f16, dyn
csrrs x14, fflags, x0
c.slli x20, 28
fadd.d f14, f20, f18, dyn
csrrs x19, fflags, x0
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 0(x11)
fence.i
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmv.d.x f16, x16
csrrs x15, fflags, x0
remuw x15, x13, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, rtz
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 12(x8)
c.andi x14, -26
li x11, 2415919067
fsw f20, 9(x11)
csrrs x19, fflags, x0
fle.d x13, f20, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f13, f14, f16, f17, dyn
csrrs x16, fflags, x0
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 169985406419543289 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4554307675780804206 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919058
c.sdsp x20, 16(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 18
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 13
andi x13, x19, 10
fence.i
csrrci x18, mscratch, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x13, x15
srlw x14, x18, x17
fcvt.lu.s x14, f17, dyn
csrrs x18, fflags, x0
fmaxm.s f16, f18, f19
csrrs x14, fflags, x0
csrrwi x14, instret, 8
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x17, x20
li x2, 2415919038
c.lwsp x13, 8(sp)
fence.i
fcvt.d.wu f17, x13
csrrs x17, fflags, x0
srli x19, x14, 17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.s x20, f16, f14
csrrs x15, fflags, x0
div x16, x19, x20
remw x20, x19, x20
c.andi x14, -6
fadd.d f13, f15, f14, rdn
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 53
lui x20, 143360
fmsub.d f15, f14, f19, f17, rne
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f17 # Post data-sensitive cleanup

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