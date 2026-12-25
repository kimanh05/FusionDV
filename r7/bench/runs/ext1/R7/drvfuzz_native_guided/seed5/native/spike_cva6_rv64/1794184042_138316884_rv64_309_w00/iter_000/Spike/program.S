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
li x13, 0x74bfe96b3f952215
li x14, 0x32f3c8469325a19a
li x15, 0xeabe7e17dad2c5ab
li x16, 0x67639b9d5986695e
li x17, 0x72ed0c4ea3c5ce97
li x18, 0x1c7a9110dac24d7f
li x19, 0xe6363e278e228c77
li x20, 0x216d68efca265ea0
li x8, 0x164d74e9b48a0c36
fmv.d.x f13, x8
li x8, 0xd110664c12b7c18a
fmv.d.x f14, x8
li x8, 0x2a28b04b31d9f4a1
fmv.d.x f15, x8
li x8, 0xdda7fbcc1fca2886
fmv.d.x f16, x8
li x8, 0x7b769583057fc135
fmv.d.x f17, x8
li x8, 0x56d90d5249aedc43
fmv.d.x f18, x8
li x8, 0xcd39721dbd7bb997
fmv.d.x f19, x8
li x8, 0xbdc235c9eae00927
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf78e02a0a7fc827a
sd x10, 0(x9)
li x10, 0x7dc613487ae0ba31
sd x10, 8(x9)
li x10, 0xa366d42c5a06bdaa
sd x10, 16(x9)
li x10, 0x2a31fb2ae04a272e
sd x10, 24(x9)
li x10, 0x9e1d5db3b07b7ba1
sd x10, 32(x9)
li x10, 0x5e4a8e172dc8d50c
sd x10, 40(x9)
li x10, 0x482b8e6634c2844b
sd x10, 48(x9)
li x10, 0xcbfe4cbd2804eaa6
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
fcvt.l.d x14, f18, rdn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x15, x18, x15
sraw x13, x19, x16
fence.i
fcvt.lu.d x13, f17, rne
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x20, fflags, x0
fli.d f19, 0x1.0p-15
csrrs x18, fflags, x0
c.srai x15, 58
fcvt.l.s x13, f19, rup
csrrs x18, fflags, x0
fmaxm.s f15, f17, f17
csrrs x14, fflags, x0
csrrsi x15, instret, 7
mul x14, x16, x17
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 8(x12)
fmaxm.s f15, f15, f18
csrrs x16, fflags, x0
froundnx.d f16, f15, dyn
csrrs x18, fflags, x0
fence.i
fmin.s f17, f13, f13
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x15, x17
li x11, 2415919066
lw x17, 16(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
remuw x15, x19, x14
fence.i
div x16, x15, x13
fsgnj.d f19, f16, f19
csrrs x18, fflags, x0
fcvt.d.lu f17, x19, dyn
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x13, x16, x17
c.srai x15, 19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 53
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rmm
csrrs x17, fflags, x0
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x16, x16
fence.i
c.srli x14, 38
fmv.d.x f17, x20
csrrs x14, fflags, x0
c.subw x15, x13
fmv.w.x f20, x20
csrrs x16, fflags, x0
fence.tso
fli.s f19, 2.5
csrrs x19, fflags, x0
fence.i
feq.s x17, f18, f19
csrrs x13, fflags, x0
fence.i
flt.d x14, f18, f17
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fsub.s f16, f13, f13, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7121315719970238450 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -656381880058977562 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x14
fli.d f13, 0x1.0p-15
csrrs x17, fflags, x0
fclass.d x16, f15
csrrs x20, fflags, x0
fcvt.s.w f17, x13, rmm
csrrs x17, fflags, x0
remu x19, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x14
fmul.d f19, f20, f20, rmm
csrrs x13, fflags, x0
fnmsub.s f15, f15, f16, f20, rtz
csrrs x14, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x15, x13, x17
mulhu x19, x14, x17
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 11(x9)
fdiv.d f14, f18, f18, rne
csrrs x14, fflags, x0
fleq.s x18, f16, f16
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f19, 0x1.0p-15
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 1665
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 7856314518544198007 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
subw x18, x19, x13
fcvt.d.s f15, f19
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 1(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 1
fsub.d f16, f16, f16, dyn
csrrs x20, fflags, x0
li x9, 2415919054
sw x17, 10(x9)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 4(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 10
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand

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