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
li x13, 0x4a6c411e1cc6dcb7
li x14, 0x106c454cb13ba748
li x15, 0x8abb31124975b201
li x16, 0xa2f17d1c1efa3b57
li x17, 0xd82cc82c00ca0cf5
li x18, 0x3a81ba0105fd641c
li x19, 0x75a8c82792e0bcc3
li x20, 0x732a751b768a17f2
li x8, 0x40c30f7701a36e38
fmv.d.x f13, x8
li x8, 0x2588785a6455f605
fmv.d.x f14, x8
li x8, 0x86990991d964e44e
fmv.d.x f15, x8
li x8, 0xb3dc23699175cc44
fmv.d.x f16, x8
li x8, 0xac1ea5f6697fd6b2
fmv.d.x f17, x8
li x8, 0x31535df4f030b501
fmv.d.x f18, x8
li x8, 0x1164e90cab75ac0d
fmv.d.x f19, x8
li x8, 0x867e9defb11a8f87
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x979aa62fe5f7cc48
sd x10, 0(x9)
li x10, 0x38c675dee08bbf56
sd x10, 8(x9)
li x10, 0xf4dd18ebdbe82037
sd x10, 16(x9)
li x10, 0x82a9975387f0a11b
sd x10, 24(x9)
li x10, 0xb15a66e31cb4f6ae
sd x10, 32(x9)
li x10, 0x9a381bafa46b0367
sd x10, 40(x9)
li x10, 0xc38aefa68e4181f
sd x10, 48(x9)
li x10, 0x433b0b0e6334cce8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
feq.s x18, f18, f16
csrrs x19, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.s f13, f17, dyn
csrrs x19, fflags, x0
li x20, -7958676126580186960
csrrw x15, mtval2, x20
mulhu x13, x15, x14
fcvt.s.w f20, x20, dyn
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f17, f13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x18, f15, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f16, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.s f14, f16, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 3
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 3(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x15
addi x18, x13, 2004
fleq.d x15, f14, f15
csrrs x15, fflags, x0
c.lui x19, 0xffff7
fcvt.s.w f17, x19, rne
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, dyn
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x18, 16
li x2, 2415919067
c.lwsp x16, 0(sp)
fmaxm.s f19, f14, f18
csrrs x19, fflags, x0
c.ebreak
remw x18, x19, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x17, fflags, x0
fsgnjn.s f15, f19, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x19, 61
li x2, 2415919058
c.lwsp x19, 0(sp)
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x15, f13, f20
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
c.addiw x13, 15
fnmsub.s f20, f20, f14, f13, rtz
csrrs x15, fflags, x0
feq.s x14, f13, f19
csrrs x18, fflags, x0
fclass.d x20, f19
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srli x20, x17, 59
c.subw x13, x15
csrrsi x17, dcsr, 9
li x13, 5336731850188734847
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x20, dscratch1, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 12(x10)
csrrs x19, fflags, x0
fround.d f18, f18, dyn
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x20, 1908
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x16, fflags, x0
fmv.d.x f14, x15
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -470
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x20, x13
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7362156267464127274 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4136848272676299671 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919036
lhu x19, 6(x9)
fsub.d f19, f13, f20, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x16, x18, x19
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 5(x10)
csrrs x17, fflags, x0
c.ebreak
fsgnjn.s f17, f16, f20
csrrs x19, fflags, x0
fence.i
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 2(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 11
srliw x19, x13, 20
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 7(x10)
csrrs x13, fflags, x0
fnmsub.s f18, f15, f17, f13, rmm
csrrs x20, fflags, x0
xori x17, x16, -723
li x18, -7810586601478679104
csrrw x16, instret, x18
div x14, x18, x13
mulw x16, x13, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x15
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fcvt.wu.s x13, f17, dyn
csrrs x18, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 16
rem x19, x19, x19
li x2, 2415919033
c.swsp x14, 0(sp)
fence.i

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