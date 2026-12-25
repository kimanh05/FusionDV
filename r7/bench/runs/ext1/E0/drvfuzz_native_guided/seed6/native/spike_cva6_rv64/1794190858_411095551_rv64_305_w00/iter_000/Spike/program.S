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
li x13, 0xb8da82f2a3917655
li x14, 0x318359ba6d66c11f
li x15, 0xbfaa6b98997d651b
li x16, 0x9cd3cae465d170b2
li x17, 0x1c22fc6628098bc2
li x18, 0xce3ce59bb8d9f7c9
li x19, 0x3cad6d7c3beeb312
li x20, 0xee4200d041a6bc02
li x8, 0xec9fa8b98c527afc
fmv.d.x f13, x8
li x8, 0xbc8a8be0fc921a06
fmv.d.x f14, x8
li x8, 0x81ba5428830a1bac
fmv.d.x f15, x8
li x8, 0xe750ffa066c3e113
fmv.d.x f16, x8
li x8, 0xc9076172ffdd7d70
fmv.d.x f17, x8
li x8, 0xdadf1b88fb744b6e
fmv.d.x f18, x8
li x8, 0xb36a7b6e4500b9d4
fmv.d.x f19, x8
li x8, 0x10e89eb61b5af359
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68100ec188a2909f
sd x10, 0(x9)
li x10, 0xe2b014da11e4c98a
sd x10, 8(x9)
li x10, 0x3e4aa59359530bcd
sd x10, 16(x9)
li x10, 0x75517cb8b741a2aa
sd x10, 24(x9)
li x10, 0x5a365abedb5559d5
sd x10, 32(x9)
li x10, 0xa0e16d7067ab2491
sd x10, 40(x9)
li x10, 0x554694ceed503d4
sd x10, 48(x9)
li x10, 0xd1979deca8d6ff2f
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
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 13(x11)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 13(x11)
csrrs x14, fflags, x0
fence.i
mul x19, x13, x18
mulh x19, x17, x20
fcvt.s.lu f14, x13, rmm
csrrs x14, fflags, x0
fmadd.d f13, f16, f16, f20, rdn
csrrs x14, fflags, x0
fnmsub.s f14, f19, f19, f20, rdn
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x10, 2415919048
fld f13, 15(x10)
csrrs x20, fflags, x0
fle.d x16, f17, f18
csrrs x16, fflags, x0
sraw x16, x13, x18
li x10, 2415919047
lb x20, 13(x10)
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919060
c.lwsp x17, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 18
fsgnj.s f15, f16, f14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x19, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
divuw x14, x15, x16
fence.i
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x16
fmaxm.d f18, f17, f16
csrrs x15, fflags, x0
li x11, 2415919059
fld f19, 13(x11)
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, dyn
csrrs x14, fflags, x0
fminm.d f19, f16, f19
csrrs x19, fflags, x0
fsgnjn.d f15, f19, f20
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 5(x8)
csrrs x15, fflags, x0
li x2, 2415919051
c.ldsp x15, 0(sp)
li x8, 2415919053
sh x20, 9(x8)
fcvt.s.lu f13, x20, rtz
csrrs x16, fflags, x0
subw x13, x13, x15
li x13, 17
csrrs x20, fflags, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x14, x16
fmaxm.d f19, f16, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x11, 2415919069
sh x13, 13(x11)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 14(x10)
csrrs x14, fflags, x0
fence.i
fmax.s f19, f18, f20
csrrs x16, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 3(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
fleq.s x18, f19, f15
csrrs x14, fflags, x0
sltiu x18, x16, 1634
li x2, 2415919057
c.sdsp x16, 8(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x10, 2415919050
sw x19, 6(x10)
fnmsub.s f15, f18, f13, f19, rdn
csrrs x13, fflags, x0
feq.d x15, f19, f19
csrrs x19, fflags, x0
c.li x16, -26
mulh x18, x18, x13
srlw x14, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x14, f13, f13
csrrs x18, fflags, x0
fmsub.s f13, f20, f19, f15, dyn
csrrs x13, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x15, x18
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 3(x12)
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x13, x14
mul x18, x13, x13
fmadd.d f14, f13, f20, f18, rup
csrrs x14, fflags, x0
li x9, 2415919057
c.sw x15, 16(x9)
fcvt.d.lu f20, x19, rup
csrrs x15, fflags, x0
fsgnj.d f18, f20, f15
csrrs x20, fflags, x0
div x18, x18, x15
srli x16, x13, 9
subw x19, x20, x18
fround.s f13, f18, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
fsgnjn.d f19, f17, f17
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
c.ebreak
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x11, 2415919049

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