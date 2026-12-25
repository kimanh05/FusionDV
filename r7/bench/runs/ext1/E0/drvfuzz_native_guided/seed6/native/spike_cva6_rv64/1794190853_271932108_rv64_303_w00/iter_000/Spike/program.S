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
li x13, 0xb9666c6869e762ab
li x14, 0x59a4131a6168860
li x15, 0xc2476a3a283850cb
li x16, 0x4438313e56ca1d0b
li x17, 0x5bebfd8ba650bded
li x18, 0xe008c276f0a79639
li x19, 0x277e3a92eae18172
li x20, 0x2052e21ad9d7de16
li x8, 0xb2d4e3407b454722
fmv.d.x f13, x8
li x8, 0xe57c97582ce03210
fmv.d.x f14, x8
li x8, 0xbbd3d9cd981df783
fmv.d.x f15, x8
li x8, 0x1de4b1e9bbc2f8c
fmv.d.x f16, x8
li x8, 0xdb774e5b4988b7fd
fmv.d.x f17, x8
li x8, 0xa794cf5e465e38a5
fmv.d.x f18, x8
li x8, 0x29d53c3f85b829f5
fmv.d.x f19, x8
li x8, 0x2d8a4489b9418ac8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf73e9b4d26fedb9b
sd x10, 0(x9)
li x10, 0xecca7d24b7efabc9
sd x10, 8(x9)
li x10, 0x836863df9ebcfcec
sd x10, 16(x9)
li x10, 0x2e408ef767076956
sd x10, 24(x9)
li x10, 0x3cfda5a8b3b06834
sd x10, 32(x9)
li x10, 0x33f2a9382ce4e974
sd x10, 40(x9)
li x10, 0x222e23c83d91f885
sd x10, 48(x9)
li x10, 0x6e4617dec7e1f9fe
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
fnmsub.d f14, f14, f20, f16, dyn
csrrs x14, fflags, x0
li x9, 2415919056
sb x18, 1(x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x16
div x14, x15, x15
fence.i
li x9, 2415919043
c.sw x13, 0(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rmm
csrrs x15, fflags, x0
srlw x16, x18, x17
fminm.d f15, f13, f19
csrrs x13, fflags, x0
fence.i
fle.s x18, f18, f13
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x18
mulh x14, x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 157212112 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3271373704 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -5712999944372752028
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x13, dpc, x19
fmv.w.x f16, x16
csrrs x19, fflags, x0
fcvt.l.s x14, f13, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f14, f17, rdn
csrrs x16, fflags, x0
flt.s x14, f20, f20
csrrs x20, fflags, x0
xori x19, x17, 400
fence.i
fence w, io
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x19
csrrci x14, dcsr, 26
mulhu x15, x18, x18
subw x15, x20, x18
mulhsu x17, x14, x19
or x20, x13, x19
fnmsub.d f20, f14, f15, f16, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x13, x13
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.lu f17, x13, rtz
csrrs x15, fflags, x0
slliw x14, x18, 15
fleq.d x13, f16, f13
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x16, -467
c.or x14, x13
fmaxm.d f13, f17, f19
csrrs x20, fflags, x0
li x12, 2415919044
c.ld x15, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.addw x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x17, x18, x13
fence.i
fli.s f18, 16.0
csrrs x16, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 0(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x14, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x13, 22
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x18, x14, x13
fmv.x.d x17, f19
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x17, x17
fle.d x15, f17, f16
csrrs x16, fflags, x0
fence.i
li x12, 2415919064
c.sd x15, 8(x12)
fmin.d f20, f19, f20
csrrs x16, fflags, x0
fmsub.d f16, f19, f19, f13, rne
csrrs x18, fflags, x0
fsgnjx.s f18, f15, f15
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x17
fcvt.s.w f19, x15, rdn
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
and x15, x18, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 0(x11)
csrrs x18, fflags, x0
fmul.d f15, f16, f14, rtz
csrrs x18, fflags, x0
fadd.s f20, f17, f17, rdn
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x17
c.lui x17, 0xffff7
remu x20, x14, x14
fence.i
fmv.x.w x18, f17
csrrs x17, fflags, x0
fnmsub.s f18, f16, f15, f15, dyn
csrrs x15, fflags, x0
li x2, 2415919045
c.ldsp x19, 0(sp)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x16, x14
fmv.x.d x17, f16
csrrs x14, fflags, x0
fsqrt.d f20, f16, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slliw x20, x15, 1
fnmadd.s f19, f15, f16, f14, rne
csrrs x13, fflags, x0
fence.i
c.or x14, x15
li x8, 2415919065
c.ld x14, 8(x8)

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