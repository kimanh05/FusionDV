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
li x13, 0xa3f9f8e51389836c
li x14, 0x7ff5ef17e40d368c
li x15, 0x18d8fdaf4ad27dd7
li x16, 0x355341d6c60f6b0
li x17, 0x713954f1aa3b7717
li x18, 0xf7047a962e3adc6f
li x19, 0xf7be85dfb9ba5916
li x20, 0xafd7028836a1ed6e
li x8, 0x4928b6c51ae936e2
fmv.d.x f13, x8
li x8, 0x6b55189b0c68e753
fmv.d.x f14, x8
li x8, 0x1d1ede8645798b3f
fmv.d.x f15, x8
li x8, 0x18c10e31154370a3
fmv.d.x f16, x8
li x8, 0xcc469941b7d4c4a1
fmv.d.x f17, x8
li x8, 0x54817381b44a8d3f
fmv.d.x f18, x8
li x8, 0xac88d82df852af19
fmv.d.x f19, x8
li x8, 0x342af7d70ad284ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa19b9dadc8147bee
sd x10, 0(x9)
li x10, 0xd7bdc58739b0ab67
sd x10, 8(x9)
li x10, 0x92dae70a04908ca8
sd x10, 16(x9)
li x10, 0xdbfcc854a54cbba0
sd x10, 24(x9)
li x10, 0x2424c6be08343234
sd x10, 32(x9)
li x10, 0xe84e08adfc17a6e5
sd x10, 40(x9)
li x10, 0x57e34b98b925ced0
sd x10, 48(x9)
li x10, 0xb31e1db75c7833a2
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
fence.i
fmax.s f19, f20, f19
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x19
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x14
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x16
fcvt.s.d f19, f17, rdn
csrrs x20, fflags, x0
fnmsub.s f13, f19, f15, f20, rtz
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x17, f20, f16
csrrs x14, fflags, x0
fli.s f13, 0x1.0p-7
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f18, f17, f17
csrrs x16, fflags, x0
fdiv.d f18, f14, f19, rdn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x13, x13, 255
fnmsub.d f19, f18, f17, f13, rdn
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x16
fnmadd.s f19, f15, f13, f13, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvtmod.w.d x20, f15, rtz
csrrs x16, fflags, x0
li x2, 2415919044
c.sdsp x14, 8(sp)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 12(x10)
fence.i
fnmsub.d f13, f16, f16, f18, rdn
csrrs x20, fflags, x0
fmadd.d f15, f14, f14, f20, dyn
csrrs x17, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x13, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x19
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
fence.tso
fcvt.lu.d x17, f20, dyn
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x18, x15
fmsub.d f18, f14, f14, f19, rne
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 125
csrrs x19, fcsr, x17
c.subw x15, x13
fcvtmod.w.d x19, f14, rtz
csrrs x16, fflags, x0
c.nop
c.addi x18, -17
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x13
c.addiw x17, 6
fsgnjx.s f20, f18, f15
csrrs x17, fflags, x0
mulh x19, x15, x17
divw x15, x18, x13
fminm.s f16, f19, f19
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x17, f20, f15
csrrs x16, fflags, x0
add x20, x17, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x20
feq.s x20, f19, f19
csrrs x17, fflags, x0
fmax.s f18, f16, f16
csrrs x17, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 221655558 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2039933686 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
srli x13, x16, 42
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f20, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x15
feq.s x17, f16, f15
csrrs x16, fflags, x0
mulw x18, x13, x17
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
fence.i
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 15(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x16, 3
c.xor x13, x13
fcvt.d.s f18, f17
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x14, x13
fence.i
csrrwi x18, frm, 18
fminm.d f13, f19, f16
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand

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