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
li x13, 0xd8d3a6840aa0323f
li x14, 0xe6d1eb59bf85d842
li x15, 0x7030befcfabe3a8f
li x16, 0x358181f048f6b285
li x17, 0xf11fa92acd5b5132
li x18, 0xf0c632edacc463e5
li x19, 0xbcd05b6663e6eb60
li x20, 0xa34204ba1fc0e732
li x8, 0xee04a71adb1b8d0b
fmv.d.x f13, x8
li x8, 0xbbc451bc485fa835
fmv.d.x f14, x8
li x8, 0xfd3b268e4b4220de
fmv.d.x f15, x8
li x8, 0xf79795e9fff25b04
fmv.d.x f16, x8
li x8, 0x1e392222f8c772ab
fmv.d.x f17, x8
li x8, 0xbadff92335ed33c0
fmv.d.x f18, x8
li x8, 0x2e8317a7b74dabe4
fmv.d.x f19, x8
li x8, 0x76466f08177772c0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd4d9578de6575263
sd x10, 0(x9)
li x10, 0xfc611a8225d88572
sd x10, 8(x9)
li x10, 0xdb148eacbd9e6803
sd x10, 16(x9)
li x10, 0xe342c0fa03f45808
sd x10, 24(x9)
li x10, 0x44a1403087487431
sd x10, 32(x9)
li x10, 0x99fe5ab469adbd64
sd x10, 40(x9)
li x10, 0x73d67a306dcb2f54
sd x10, 48(x9)
li x10, 0x8443b36e02639d50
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
feq.s x18, f16, f17
csrrs x17, fflags, x0
fmul.d f19, f17, f13, rmm
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
c.xor x14, x14
fmin.s f16, f13, f15
csrrs x18, fflags, x0
divuw x20, x18, x20
fence.i
c.lui x14, 0x18
csrrwi x20, time, 17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x14, x18
fltq.d x13, f16, f17
csrrs x16, fflags, x0
fence.i
fmaxm.d f17, f17, f14
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x18, 471
li x8, 2415919047
sw x15, 15(x8)
add x13, x14, x20
fli.d f17, 2.0
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x13
csrrwi x19, mtval2, 15
sraiw x15, x15, 11
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x17
fcvt.s.d f13, f16, rdn
csrrs x15, fflags, x0
slli x19, x18, 14
fminm.s f18, f13, f13
csrrs x18, fflags, x0
fcvt.d.lu f19, x14, rdn
csrrs x15, fflags, x0
mulhu x14, x13, x18
remuw x19, x18, x19
fsgnjn.s f20, f14, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f15, x17, dyn
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -11
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, rmm
csrrs x17, fflags, x0
fmax.s f17, f18, f17
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 6(x12)
fence.i
remw x17, x17, x20
c.srli x13, 32
c.slli x20, 61
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x18, x18, x20
c.ebreak
li x9, 2415919058
c.lw x13, 12(x9)
fence.i
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 7(x10)
csrrs x19, fflags, x0
fence.i
fence.i
addiw x20, x19, 1721
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x14, fflags, x0
fmv.d.x f16, x15
csrrs x17, fflags, x0
c.add x14, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2913802852 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 296508865 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x13, x17
fcvt.s.lu f17, x14, dyn
csrrs x18, fflags, x0
li x9, 2415919057
lb x14, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 818829055 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x16, x16, x16
froundnx.d f13, f16, dyn
csrrs x17, fflags, x0
fcvt.s.d f19, f16, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
fcvt.lu.s x17, f16, rdn
csrrs x14, fflags, x0
andi x13, x15, -138
fmv.x.d x15, f16
csrrs x16, fflags, x0
divuw x19, x17, x20
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919043
lh x18, 12(x8)
fsgnjx.d f17, f13, f16
csrrs x13, fflags, x0
fmax.s f20, f16, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f14, f17, f14, f14, rmm
csrrs x15, fflags, x0
c.sub x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 12(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fli.s f15, 0x1.0p-4
csrrs x19, fflags, x0
c.lui x18, 0x4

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