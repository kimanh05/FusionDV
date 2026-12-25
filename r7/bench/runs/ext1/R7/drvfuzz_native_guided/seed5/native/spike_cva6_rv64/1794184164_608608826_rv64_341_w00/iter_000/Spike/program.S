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
li x13, 0x470076678e78e63d
li x14, 0x3b7c36a54cbfa37e
li x15, 0xbf4c162b4483fe33
li x16, 0xe87453d7a6583ea4
li x17, 0xeb8358031abd35c4
li x18, 0xd02765669ca3c759
li x19, 0x8ea0e689819dde80
li x20, 0x43e406f09dbd57a2
li x8, 0xc842a2939ed0d806
fmv.d.x f13, x8
li x8, 0xbfef14f695d0c8dd
fmv.d.x f14, x8
li x8, 0xf5c9ceb4f85bec5a
fmv.d.x f15, x8
li x8, 0xac4218f9c13c77ed
fmv.d.x f16, x8
li x8, 0x91c18f152717490f
fmv.d.x f17, x8
li x8, 0x5bb4bea9c4f3ef5d
fmv.d.x f18, x8
li x8, 0xfa38dd8b2f645f70
fmv.d.x f19, x8
li x8, 0x61c7c1893bdd43c9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ce6d8aa76d7786b
sd x10, 0(x9)
li x10, 0xb32d4aaca28d732a
sd x10, 8(x9)
li x10, 0xf945b0b3ef6042e7
sd x10, 16(x9)
li x10, 0x1c6dfd6b04a26aa7
sd x10, 24(x9)
li x10, 0x938ff15984f326ef
sd x10, 32(x9)
li x10, 0xad7fdb732b2a82df
sd x10, 40(x9)
li x10, 0xbd32c1e22880260
sd x10, 48(x9)
li x10, 0x770f6fe0d839159b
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
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x16
fsub.s f15, f19, f17, dyn
csrrs x15, fflags, x0
mulhu x16, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x14
li x12, 2415919055
sb x18, 9(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x19, x20
fle.s x18, f13, f13
csrrs x17, fflags, x0
li x10, 2415919063
lb x17, 14(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sll x19, x14, x19
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f20, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x17, f18
csrrs x14, fflags, x0
fence irw, iorw
c.add x13, x15
fence.i
fmadd.s f15, f14, f14, f20, dyn
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fclass.s x15, f18
csrrs x18, fflags, x0
fmin.d f18, f14, f15
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -1919
mulh x16, x16, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3175547204690742858 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5720001601742170435 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f20, f13, f14, f20, rtz
csrrs x14, fflags, x0
mulw x17, x18, x14
fround.d f20, f16, rup
csrrs x17, fflags, x0
li x10, 2415919071
fld f19, 14(x10)
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 3(x11)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x14, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, -1969
c.sub x14, x15
fence.i
fleq.d x18, f17, f17
csrrs x13, fflags, x0
fmaxm.d f17, f16, f18
csrrs x14, fflags, x0
fence.i
c.li x18, 30
fmadd.d f19, f17, f20, f17, rtz
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x14
fle.d x16, f18, f14
csrrs x17, fflags, x0
addi x20, x15, 14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, dyn
csrrs x19, fflags, x0
xor x13, x14, x18
li x12, 2415919053
c.lw x14, 0(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x20, x18
li x11, 2415919051
c.lw x15, 4(x11)
fadd.s f17, f18, f17, dyn
csrrs x18, fflags, x0
ori x16, x14, -1053
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x19, -2036
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x15, x13, x19
c.addiw x14, 12
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 12(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence rw, or
flt.s x15, f19, f15
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 2415919046
c.lw x13, 16(x8)
fence.i
div x17, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f18, f20, f15, f15, dyn
csrrs x19, fflags, x0
fltq.s x20, f18, f19
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f15, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x11)
csrrs x15, fflags, x0
c.andi x14, 17
c.sub x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f14, f17, f16
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x15, x14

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