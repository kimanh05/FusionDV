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
li x13, 0x43f2fc1105f870ef
li x14, 0x47603903b437d690
li x15, 0xadf21ea0bbb7967a
li x16, 0x9b6456b437710763
li x17, 0x9e07887b5b7b84fc
li x18, 0xb2386453671904ac
li x19, 0x64fd061e88b8c111
li x20, 0xa80dafeebddca913
li x8, 0x6ca7cdf14e6b81fe
fmv.d.x f13, x8
li x8, 0xbcc7d8c95e23f72
fmv.d.x f14, x8
li x8, 0x4e6431c372ecab70
fmv.d.x f15, x8
li x8, 0xc3e8f23e44d64687
fmv.d.x f16, x8
li x8, 0x4f379b2fa67f26c2
fmv.d.x f17, x8
li x8, 0x4dcf2444e7b94f31
fmv.d.x f18, x8
li x8, 0xfb701c95b7709541
fmv.d.x f19, x8
li x8, 0xa2c40c87119b25b0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2c25e6d07625ad75
sd x10, 0(x9)
li x10, 0xcab7898674d855a4
sd x10, 8(x9)
li x10, 0xf88135c812eb785d
sd x10, 16(x9)
li x10, 0xc0ded5938fd56c7b
sd x10, 24(x9)
li x10, 0x4c22c0a4a0ec4899
sd x10, 32(x9)
li x10, 0x7a881226fa0459f0
sd x10, 40(x9)
li x10, 0x3e886a63783b842b
sd x10, 48(x9)
li x10, 0x888a1bc5a2c07318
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
fround.s f17, f13, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 9(x9)
fcvt.l.d x19, f17, dyn
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x13
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x20, x13, x14
fli.s f13, 2.0
csrrs x16, fflags, x0
fence.i
addiw x17, x19, 1568
fmaxm.s f14, f18, f15
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x18, x19
fsgnj.s f20, f16, f13
csrrs x18, fflags, x0
remw x17, x16, x20
remu x19, x13, x14
fmax.s f13, f16, f15
csrrs x13, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 10(x9)
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f19, x19, dyn
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 10
mulh x15, x15, x17
mulw x20, x20, x15
fence.i
c.lui x17, 0x10
c.srai x14, 5
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 15
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x14, fflags, x0
fmin.d f14, f14, f17
csrrs x15, fflags, x0
li x12, 2415919060
c.sd x15, 16(x12)
fmin.d f20, f16, f15
csrrs x14, fflags, x0
froundnx.s f14, f14, rmm
csrrs x14, fflags, x0
csrrci x15, dscratch0, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
c.and x14, x15
c.sub x15, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x18
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 3(x12)
csrrs x14, fflags, x0
sraiw x20, x15, 23
fcvt.s.d f13, f20, rmm
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x20, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x13
fcvt.d.lu f13, x15, rtz
csrrs x17, fflags, x0
fclass.d x17, f15
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 4(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 3
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x20, x17
sub x19, x20, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x17, 0xfffe1
fsub.s f14, f20, f18, dyn
csrrs x19, fflags, x0
fence.i
fle.s x20, f13, f14
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6169794708168089536 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5037877754746502144 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919066
c.swsp x13, 16(sp)
remw x19, x18, x16
li x9, 2415919064
sh x18, 3(x9)
sll x17, x13, x13
fence.i
fence.i
csrrci x20, mtval2, 2
sraw x17, x15, x14
mulhsu x18, x13, x16
addiw x13, x20, -271
divw x16, x20, x15
fcvt.l.s x19, f16, rne
csrrs x18, fflags, x0
fmaxm.s f20, f15, f15
csrrs x18, fflags, x0
li x19, 9066877330382165708
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x14, instret, x19
li x9, 2415919037
fld f18, 4(x9)
csrrs x13, fflags, x0
fcvt.lu.d x20, f19, dyn
csrrs x13, fflags, x0
flt.s x15, f14, f13
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 12(x11)
fcvt.d.l f18, x15, rup
csrrs x13, fflags, x0
fmv.d.x f15, x16
csrrs x13, fflags, x0
c.nop
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.mv x17, x13
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, 10
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f13, f18, f14
csrrs x13, fflags, x0
fle.d x16, f20, f16
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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