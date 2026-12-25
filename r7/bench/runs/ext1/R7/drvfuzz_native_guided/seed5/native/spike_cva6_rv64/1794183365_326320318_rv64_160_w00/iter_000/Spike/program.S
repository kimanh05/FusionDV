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
li x13, 0x7bd947c78dd75eea
li x14, 0x94b78a4624a5a51f
li x15, 0xed8b4566a0437ba9
li x16, 0x6f429f5dd8d71980
li x17, 0x7dcb303ec1441307
li x18, 0x6c6d2cfb0a030f5a
li x19, 0x72be4f55e2e505ee
li x20, 0x3f6e3e5748510399
li x8, 0x8e72301dd39a23a6
fmv.d.x f13, x8
li x8, 0xb852717b0b9d8cbc
fmv.d.x f14, x8
li x8, 0x4b213bf7f3d2f923
fmv.d.x f15, x8
li x8, 0xa80b4a4d148bd9df
fmv.d.x f16, x8
li x8, 0xdd7986f5093a0949
fmv.d.x f17, x8
li x8, 0x62251a5d153d4571
fmv.d.x f18, x8
li x8, 0x77369aa27b877a90
fmv.d.x f19, x8
li x8, 0x2da33f7f4fe3db0d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1fae2942931f1c9e
sd x10, 0(x9)
li x10, 0x41daa25c97c06704
sd x10, 8(x9)
li x10, 0xf9a5ce0c263bc43a
sd x10, 16(x9)
li x10, 0x737b443e26d126d5
sd x10, 24(x9)
li x10, 0x62f360c0ced73e48
sd x10, 32(x9)
li x10, 0x846e97ea59593fe7
sd x10, 40(x9)
li x10, 0x3a7f0c682912b242
sd x10, 48(x9)
li x10, 0x1a7d23de203ebe82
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
csrrsi x18, cycle, 23
fadd.s f16, f18, f18, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x15, fflags, x0
fence.i
sraiw x13, x13, 30
subw x14, x17, x19
fence.i
fence.i
fcvt.lu.d x16, f17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 749609341 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2316237280 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.wu f20, x16, dyn
csrrs x13, fflags, x0
fcvt.s.w f14, x17, dyn
csrrs x16, fflags, x0
fence.i
fsqrt.d f20, f18, rup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x15
fence.i
srai x13, x13, 4
divu x17, x16, x17
fence w, w
divw x18, x18, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
c.srli x14, 32
lui x15, 364544
c.li x19, 10
c.srli x14, 15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.s f16, f15
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x14
c.and x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, dyn
csrrs x19, fflags, x0
flt.s x17, f16, f20
csrrs x15, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 1251
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x10)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f14, f15, f18, f17, dyn
csrrs x20, fflags, x0
remu x14, x15, x20
fmsub.d f18, f16, f17, f15, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x16, x17, x13
divu x16, x15, x16
ori x20, x15, 1064
froundnx.s f13, f13, rne
csrrs x15, fflags, x0
c.or x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x20
fence.tso
csrrci x18, dscratch0, 17
fnmsub.d f20, f20, f20, f17, rne
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f13, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x20, x19, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 27
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919046
lbu x19, 9(x10)
fmadd.d f13, f13, f20, f18, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919045
c.swsp x18, 16(sp)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 3(x8)
csrrs x15, fflags, x0
c.addw x13, x15
fdiv.s f18, f17, f18, rdn
csrrs x17, fflags, x0
fence.i
fnmadd.s f13, f14, f14, f15, rtz
csrrs x17, fflags, x0
feq.d x16, f17, f17
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x20, x14
fltq.d x19, f18, f14
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x14, x18, -793
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4460115256852630393 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 7273465656683625264 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence irw, iow
c.addw x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 3
divu x16, x19, x15
sra x17, x16, x18
fence.i
li x11, 2415919038
lh x14, 5(x11)
froundnx.s f16, f13, dyn
csrrs x13, fflags, x0
fli.s f15, 0x1.0p-7
csrrs x15, fflags, x0
csrrci x14, mscratch, 15
fmaxm.d f20, f16, f20
csrrs x16, fflags, x0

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