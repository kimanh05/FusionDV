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
li x13, 0x557ef8677e7fae32
li x14, 0x3fbb067e8575b824
li x15, 0x15910539889cccd7
li x16, 0x1e32136fcc45888b
li x17, 0x546a3fd9e0cebc17
li x18, 0x2dfb8c79074c85ad
li x19, 0xc0b15ef096d5246f
li x20, 0xf0ef306152299d6d
li x8, 0x289b500250233412
fmv.d.x f13, x8
li x8, 0xfe63c4ee1a53a433
fmv.d.x f14, x8
li x8, 0x3edc70b14873f62a
fmv.d.x f15, x8
li x8, 0xa01e35c64e21530a
fmv.d.x f16, x8
li x8, 0x8cf971096ae39ed9
fmv.d.x f17, x8
li x8, 0x8609a8b7bb383272
fmv.d.x f18, x8
li x8, 0xf90ad5e487833084
fmv.d.x f19, x8
li x8, 0xbe17a5a805e64d9e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe85589d6dbb3c83
sd x10, 0(x9)
li x10, 0x43ccfad615767ad5
sd x10, 8(x9)
li x10, 0xa9a8b163a176ec61
sd x10, 16(x9)
li x10, 0x122013c0deca9deb
sd x10, 24(x9)
li x10, 0x3a75a35f81da239f
sd x10, 32(x9)
li x10, 0xa205fa01c76fab42
sd x10, 40(x9)
li x10, 0x816619192be89459
sd x10, 48(x9)
li x10, 0x5125ce99ca243775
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
c.and x14, x13
addiw x14, x19, -1501
divuw x19, x17, x20
c.ebreak
li x9, 2415919070
fld f16, 6(x9)
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rup
csrrs x18, fflags, x0
mulhsu x18, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x16, x14, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
fcvt.d.lu f15, x19, rtz
csrrs x13, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f14, f14, f15
csrrs x14, fflags, x0
sltiu x19, x15, 2016
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919036
lwu x20, 7(x11)
fcvt.l.s x17, f16, rne
csrrs x19, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 59
mulw x15, x15, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x16, x19
li x15, 1267215725463591844
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, instret, x15
fence.i
fsgnjn.d f19, f15, f14
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rup
csrrs x13, fflags, x0
or x17, x14, x15
fence.i
or x16, x16, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.l.s x20, f20, rtz
csrrs x17, fflags, x0
remw x20, x15, x17
fsub.d f19, f13, f16, rup
csrrs x14, fflags, x0
fcvt.d.lu f15, x13, rup
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 16(x12)
csrrs x15, fflags, x0
sltu x16, x13, x19
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, 1
csrrs x20, fflags, x15
c.add x14, x17
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, dyn
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 23
divu x19, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 429122244976495437 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1529934411816510657 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x15, 26
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x13, f14, f14
csrrs x20, fflags, x0
fmaxm.d f16, f19, f20
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rmm
csrrs x20, fflags, x0
mulhu x19, x17, x15
addi x15, x16, 55
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x20
li x8, 2415919068
lhu x17, 7(x8)
fsqrt.s f19, f20, rdn
csrrs x17, fflags, x0
fsgnjn.d f15, f16, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 14(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x18, 53
divuw x14, x13, x17
li x13, 1140957964
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x17, dcsr, x13
fcvt.lu.s x16, f19, dyn
csrrs x14, fflags, x0
fltq.s x20, f16, f14
csrrs x19, fflags, x0
fmin.d f20, f17, f17
csrrs x13, fflags, x0
divw x15, x15, x20
fnmsub.d f20, f15, f18, f18, dyn
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x17
c.nop
li x12, 2415919064
lbu x16, 8(x12)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srlw x18, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
xor x14, x20, x20
c.lui x19, 0x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x17, x13
rem x18, x20, x18
fminm.s f15, f13, f13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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