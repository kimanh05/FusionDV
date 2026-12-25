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
li x13, 0x2039b0a069fba739
li x14, 0xf314fbe2801f9aab
li x15, 0x535997ec27433c98
li x16, 0x6c9b1be9a7812e3f
li x17, 0xc99e3d7fc83c2c4a
li x18, 0x2b61a55111463182
li x19, 0x48d1327044a8c105
li x20, 0xfb252d267f22518d
li x8, 0x8eef5036eb4b4e4b
fmv.d.x f13, x8
li x8, 0x4abb9bad523f8d65
fmv.d.x f14, x8
li x8, 0x43d65606c9cb73aa
fmv.d.x f15, x8
li x8, 0x2898eae12ecb1b79
fmv.d.x f16, x8
li x8, 0x1baa64980cd24a57
fmv.d.x f17, x8
li x8, 0x6db6e25203a1f47a
fmv.d.x f18, x8
li x8, 0x3f23289acf5b12e7
fmv.d.x f19, x8
li x8, 0x1e8b479290a0d7a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa76593718fa44d31
sd x10, 0(x9)
li x10, 0xe9a87c916414cecf
sd x10, 8(x9)
li x10, 0xca9d6989d75b4ef5
sd x10, 16(x9)
li x10, 0x1c57e3d17d3a08f2
sd x10, 24(x9)
li x10, 0x7d26a0204e341994
sd x10, 32(x9)
li x10, 0x3819402c55e2799d
sd x10, 40(x9)
li x10, 0xd4b174b0376cc626
sd x10, 48(x9)
li x10, 0x40cbc2c2a5f19a6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fadd.s f16, f15, f16, rmm
csrrs x14, fflags, x0
fsgnj.s f17, f15, f20
csrrs x14, fflags, x0
c.and x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x13
remw x13, x16, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, dyn
csrrs x14, fflags, x0
mulw x13, x16, x13
fle.s x16, f19, f16
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f15, f18, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.s f16, f17, f20, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x13, x19, x13
fsgnj.s f18, f14, f13
csrrs x15, fflags, x0
flt.s x15, f13, f15
csrrs x18, fflags, x0
divu x20, x13, x19
c.nop
fence.i
csrrwi x19, mtval, 8
fmv.x.d x15, f13
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, -6
li x19, 1 # SDModel boundary_value: integer boundary operand
or x16, x19, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 24
fsqrt.s f17, f20, rdn
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 1216
li x2, 2415919039
c.sdsp x15, 0(sp)
fcvt.w.d x16, f14, dyn
csrrs x17, fflags, x0
mulh x15, x16, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, dyn
csrrs x13, fflags, x0
fence.i
andi x13, x20, -1908
fcvt.l.s x16, f18, rmm
csrrs x16, fflags, x0
fcvt.lu.d x16, f18, rne
csrrs x17, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 5(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x18
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x19, x17
fmv.d.x f14, x20
csrrs x13, fflags, x0
fminm.s f13, f14, f17
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x18, x20
fsgnj.d f13, f13, f13
csrrs x17, fflags, x0
fclass.s x14, f16
csrrs x13, fflags, x0
sraiw x15, x15, 9
fadd.s f17, f18, f18, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fdiv.s f15, f15, f17, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f14, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f14, f13, f17, f14, rup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919039
c.ldsp x20, 8(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x13, x20
mul x18, x17, x16
fence.i
fltq.d x14, f15, f17
csrrs x14, fflags, x0
fcvt.wu.d x16, f14, rne
csrrs x15, fflags, x0
fence.i
li x10, 2415919044
sw x20, 7(x10)
mul x19, x20, x19
mulhsu x18, x17, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x17, x14
li x12, 2415919032
sd x13, 15(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919036
c.ldsp x14, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 0(x12)
c.srli x13, 29
fsgnj.d f15, f14, f15
csrrs x18, fflags, x0
fsgnjn.d f17, f18, f16
csrrs x16, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 6(x12)
c.srli x14, 63
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x16, x16, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, dyn
csrrs x17, fflags, x0
c.nop
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x14, x17
li x2, 2415919063
c.sdsp x14, 8(sp)
c.subw x13, x14
li x12, 2415919063
sh x19, 6(x12)
mulhu x13, x15, x20
fence.i
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 1(x9)
csrrs x16, fflags, x0
fence.i
fmsub.d f19, f20, f19, f15, dyn
csrrs x13, fflags, x0
c.xor x15, x14
fli.s f18, 0.625
csrrs x16, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -922
fminm.s f13, f20, f15
csrrs x18, fflags, x0
fnmsub.d f17, f14, f13, f18, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919053
c.sd x14, 16(x12)
li x18, 3
csrrc x13, frm, x18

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