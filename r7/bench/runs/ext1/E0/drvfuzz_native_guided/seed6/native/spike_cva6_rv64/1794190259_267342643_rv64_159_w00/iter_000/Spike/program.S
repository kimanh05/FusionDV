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
li x13, 0x95791d4f2b88b6ab
li x14, 0x25df6b736d1b60be
li x15, 0x47ebda2fc7abb9f6
li x16, 0xb366e35ab2545f62
li x17, 0x122d99274f0e4f5c
li x18, 0x3ef3ac7fe02cb5ae
li x19, 0xfa09f428f4aeb91d
li x20, 0x2b5726a06e4eef
li x8, 0x11ee71ec211d62a4
fmv.d.x f13, x8
li x8, 0x3f1b8a5e3eff9e0c
fmv.d.x f14, x8
li x8, 0xc09ecaa67214aa38
fmv.d.x f15, x8
li x8, 0xfe6c3188e1b84ede
fmv.d.x f16, x8
li x8, 0xdbf04d00fb23d482
fmv.d.x f17, x8
li x8, 0x7a90ccfce2aa257d
fmv.d.x f18, x8
li x8, 0x5519865e87d84d44
fmv.d.x f19, x8
li x8, 0xf10ca77f3dc07d3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x975fa6fe7dffb596
sd x10, 0(x9)
li x10, 0x446646ada79a7a6e
sd x10, 8(x9)
li x10, 0xd976cc0394317160
sd x10, 16(x9)
li x10, 0x1ad1828db1fb7d5c
sd x10, 24(x9)
li x10, 0xb5218ebf5b8b9a93
sd x10, 32(x9)
li x10, 0x7fc722820f3ba78f
sd x10, 40(x9)
li x10, 0x947b50d2ac1cb937
sd x10, 48(x9)
li x10, 0x9d6252ba6df22ce9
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
fmsub.s f17, f13, f18, f18, dyn
csrrs x18, fflags, x0
fclass.s x18, f16
csrrs x13, fflags, x0
add x15, x14, x19
fmv.d.x f16, x18
csrrs x14, fflags, x0
mulhu x16, x19, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x13, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fsgnjn.d f20, f17, f17
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x15, x13
fsgnj.d f20, f17, f17
csrrs x17, fflags, x0
divu x15, x13, x19
fleq.d x19, f13, f19
csrrs x14, fflags, x0
xor x14, x17, x15
fmul.d f18, f18, f18, rdn
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x2, 2415919052
c.lwsp x19, 12(sp)
fcvt.d.lu f19, x16, rtz
csrrs x17, fflags, x0
fleq.s x14, f17, f13
csrrs x13, fflags, x0
fmin.d f14, f13, f20
csrrs x20, fflags, x0
li x10, 2415919065
c.lw x14, 8(x10)
remuw x20, x19, x20
c.sub x15, x14
div x16, x15, x20
sraw x13, x16, x18
andi x15, x16, 1869
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x18, x19, x16
flt.s x13, f18, f17
csrrs x16, fflags, x0
fnmsub.d f14, f15, f17, f18, dyn
csrrs x17, fflags, x0
fence.i
csrrwi x19, fcsr, 24
divuw x20, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f13, f14, f13, f13, rdn
csrrs x20, fflags, x0
fle.s x15, f14, f16
csrrs x19, fflags, x0
remw x15, x20, x18
fmin.d f14, f18, f14
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x16, f19
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
sltu x15, x18, x18
li x17, 11
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x20, fflags, x17
fence.i
sra x20, x15, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
fle.d x16, f18, f20
csrrs x15, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 3(x8)
csrrci x19, time, 14
fmsub.d f13, f14, f17, f20, rdn
csrrs x14, fflags, x0
fmadd.s f16, f17, f16, f13, rdn
csrrs x17, fflags, x0
fadd.d f16, f17, f13, rne
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 30
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, -30
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 6(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x14, x13
c.lui x17, 0xffff5
fence.i
fence.i
li x2, 2415919047
c.lwsp x19, 12(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x18, x16, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 0(x9)
csrrwi x16, dcsr, 0
fcvt.s.l f19, x14, dyn
csrrs x13, fflags, x0
fcvt.w.s x15, f15, rmm
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.d f15, f18, f19
csrrs x19, fflags, x0
fminm.s f17, f16, f20
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x13, x15
fcvt.s.w f13, x19, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x16, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15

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