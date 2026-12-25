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
li x13, 0x912299e1fc10809b
li x14, 0x928dfadbe4f2a9c0
li x15, 0xa91f3576bb05994d
li x16, 0x4a698286fb055cd6
li x17, 0x9bb6bffae7841009
li x18, 0x96df92e523016fac
li x19, 0x488df058dd04fb18
li x20, 0x31eb15ea85ce3d57
li x8, 0x2e67178a9587cf0d
fmv.d.x f13, x8
li x8, 0xbf6236e47e5f8e92
fmv.d.x f14, x8
li x8, 0xe4e852695b21868f
fmv.d.x f15, x8
li x8, 0x5bb1ff850bd4e635
fmv.d.x f16, x8
li x8, 0x3f796554bab2d9ce
fmv.d.x f17, x8
li x8, 0xb8c07c5605edea88
fmv.d.x f18, x8
li x8, 0x8c78967ecfc5b951
fmv.d.x f19, x8
li x8, 0xec104d0298e76733
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf81c6135c0b5280d
sd x10, 0(x9)
li x10, 0x74194490efb68c73
sd x10, 8(x9)
li x10, 0x5013a619659b75a3
sd x10, 16(x9)
li x10, 0x2960eaebe343cea1
sd x10, 24(x9)
li x10, 0x1cca86db0ad85b69
sd x10, 32(x9)
li x10, 0xcefe39c58ad6ac2a
sd x10, 40(x9)
li x10, 0x9d395196ba3f89fa
sd x10, 48(x9)
li x10, 0xae240d279a00060f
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
fltq.d x13, f17, f18
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
c.li x20, 12
fltq.s x17, f16, f20
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1076037449088611715 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1474710835303032966 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x17, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x13
flt.s x19, f17, f20
csrrs x15, fflags, x0
c.add x17, x17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
fadd.d f19, f16, f16, dyn
csrrs x14, fflags, x0
li x2, 2415919037
c.lwsp x17, 8(sp)
fcvt.s.d f16, f15, rne
csrrs x15, fflags, x0
li x11, 2415919064
lhu x13, 1(x11)
fmax.s f16, f14, f14
csrrs x15, fflags, x0
fnmadd.s f13, f17, f19, f15, rtz
csrrs x16, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 13(x10)
mulhu x14, x16, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x15, x19
li x9, 2415919072
sb x19, 16(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x16, f20, f18
csrrs x19, fflags, x0
fcvt.l.d x17, f17, rup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x20, x15
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 57
fsub.s f17, f17, f14, dyn
csrrs x18, fflags, x0
fmaxm.d f15, f15, f17
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x13
divu x17, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fleq.d x18, f17, f20
csrrs x14, fflags, x0
fmaxm.d f20, f16, f18
csrrs x14, fflags, x0
divw x15, x13, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x19
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x18
c.slli x14, 61
srli x13, x18, 14
fsgnj.s f20, f20, f20
csrrs x17, fflags, x0
andi x13, x13, -1247
fcvt.lu.s x20, f14, rmm
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
andi x17, x15, -201
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
fmax.d f15, f15, f17
csrrs x15, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f14, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.sub x15, x14
c.srli x13, 27
csrrwi x20, mtval2, 31
fence.i
fcvt.wu.d x19, f19, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f17, x15
csrrs x13, fflags, x0
csrrwi x13, mcause, 29
remuw x18, x13, x13
fmsub.d f18, f19, f20, f17, dyn
csrrs x18, fflags, x0
li x9, 2415919050
c.ld x13, 16(x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x19
fleq.d x16, f17, f13
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x13
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 2(x11)
srli x16, x16, 46
fence.i
fcvt.wu.s x20, f20, rtz
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x13
mulhsu x16, x15, x16
c.srai x14, 61
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x18
fltq.d x15, f16, f17
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 45
li x18, -3231223939409569416
csrrs x16, mtval, x18
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x17, x16, x14
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x16, x14
fmax.s f17, f16, f16
csrrs x16, fflags, x0
fmaxm.d f19, f17, f20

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