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
li x13, 0x57c3350a28e3888b
li x14, 0xb58adee36e5f0985
li x15, 0x294e14be58ab5b84
li x16, 0xbb82ed4871f2036a
li x17, 0xdacf5ca9eee68ba0
li x18, 0xa4c8366b5a1dd3de
li x19, 0xb67229f55c26252c
li x20, 0xf7d5a781e66b5f36
li x8, 0xfbdb7c0fc79ee5cb
fmv.d.x f13, x8
li x8, 0x5598da87491b45ee
fmv.d.x f14, x8
li x8, 0x2695e555947cf636
fmv.d.x f15, x8
li x8, 0x87b2c3b3258e17b4
fmv.d.x f16, x8
li x8, 0xabe6091fb05c9058
fmv.d.x f17, x8
li x8, 0x1fd846e350145a3e
fmv.d.x f18, x8
li x8, 0xee07adca5656db26
fmv.d.x f19, x8
li x8, 0x8da1d661e58b4c9b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3addd3ea1e7fbabb
sd x10, 0(x9)
li x10, 0x55ee37e55e3bda6c
sd x10, 8(x9)
li x10, 0x5c1b74437a19b98f
sd x10, 16(x9)
li x10, 0xad9b12f5729678c4
sd x10, 24(x9)
li x10, 0xa719699b75eb8623
sd x10, 32(x9)
li x10, 0x4b63015f9ff00074
sd x10, 40(x9)
li x10, 0xd5577e3207e880b2
sd x10, 48(x9)
li x10, 0xedf899dc2593dde6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 28
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrs x15, mcause, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
slti x16, x20, 1532
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919042
c.sd x13, 0(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 57
mulhu x20, x18, x17
li x15, -1680832210839904935
csrrc x19, time, x15
fcvt.w.s x17, f17, rne
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x16, x14, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x19, f20, f17
csrrs x13, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, rmm
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 1(x11)
li x18, -7858037861194851620
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, instret, x18
fmax.d f20, f18, f14
csrrs x17, fflags, x0
fltq.d x15, f19, f16
csrrs x13, fflags, x0
fmadd.s f15, f16, f18, f19, rne
csrrs x14, fflags, x0
xor x20, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x17, x18
mulhu x13, x20, x17
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x15, x17
fence.i
slli x19, x20, 51
fence.i
li x2, 2415919044
c.lwsp x13, 4(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 4
fence.i
fcvt.w.d x18, f15, dyn
csrrs x15, fflags, x0
fmul.d f13, f13, f14, dyn
csrrs x17, fflags, x0
add x14, x20, x14
li x9, 2415919054
lh x18, 14(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x20
c.srli x13, 28
fsgnjn.s f14, f18, f19
csrrs x14, fflags, x0
fsgnjn.d f20, f15, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 53
c.mv x18, x14
li x10, 2415919050
lbu x18, 1(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
mulh x20, x13, x16
mul x15, x20, x17
fltq.s x16, f13, f16
csrrs x15, fflags, x0
fence.i
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, dyn
csrrs x20, fflags, x0
mulhu x16, x18, x13
c.ebreak
c.or x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi x15, 13
fsqrt.s f16, f15, dyn
csrrs x19, fflags, x0
fle.s x14, f13, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 391950764 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1798599162 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
fnmsub.s f16, f15, f18, f19, dyn
csrrs x17, fflags, x0
ori x17, x20, 1580
fence.i
fnmsub.d f18, f16, f14, f18, rne
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1301803963415876753 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6169395795178466539 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x18, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f18, f16, f15
csrrs x14, fflags, x0
c.mv x20, x19
c.addi16sp sp, 16
li x11, 2415919072
lh x16, 10(x11)
fcvt.d.l f17, x14, rup
csrrs x14, fflags, x0
fcvt.d.s f16, f19
csrrs x19, fflags, x0
fnmadd.d f14, f17, f16, f14, rne
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919052
lbu x19, 10(x8)
div x15, x17, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rtz
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 16(x11)
remuw x14, x15, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x20, 974848
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x19, x20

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