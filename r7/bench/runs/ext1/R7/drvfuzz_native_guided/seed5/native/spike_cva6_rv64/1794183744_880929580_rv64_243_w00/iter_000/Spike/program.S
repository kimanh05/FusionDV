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
li x13, 0xd894a2c4a7559aef
li x14, 0x6a7ea8daa147efeb
li x15, 0x277b561d805d05b6
li x16, 0x597521ceaa42efc3
li x17, 0x8fa964d832d57f6a
li x18, 0x83584e690de995c3
li x19, 0x130a1345bb72793f
li x20, 0xfa02f657e055207d
li x8, 0xd56891addf54977d
fmv.d.x f13, x8
li x8, 0x33d4ae08d12df824
fmv.d.x f14, x8
li x8, 0x1c41545d425c583
fmv.d.x f15, x8
li x8, 0x53dff48040a005eb
fmv.d.x f16, x8
li x8, 0x3e443f57aed930b7
fmv.d.x f17, x8
li x8, 0x382d9351072a8adf
fmv.d.x f18, x8
li x8, 0xfd18c0e79939f9fe
fmv.d.x f19, x8
li x8, 0xcdb5c54d6486c2eb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7d39e95a5361d4da
sd x10, 0(x9)
li x10, 0x5c9c27f7b5572e
sd x10, 8(x9)
li x10, 0x8b786fa070b3da01
sd x10, 16(x9)
li x10, 0x6f9d9746f5e13312
sd x10, 24(x9)
li x10, 0xb52d5107b0de985f
sd x10, 32(x9)
li x10, 0x9d24f347cc3de89d
sd x10, 40(x9)
li x10, 0x49c11c44122ce9e
sd x10, 48(x9)
li x10, 0x9eda7e55552bb5a8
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
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x14
fltq.d x13, f16, f15
csrrs x18, fflags, x0
fdiv.d f17, f20, f16, rup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x20, x15, x18
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x19
andi x15, x14, 1493
add x13, x15, x17
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 9(x9)
sraw x13, x20, x13
fround.d f20, f18, rmm
csrrs x13, fflags, x0
fcvt.s.wu f15, x19, dyn
csrrs x17, fflags, x0
flt.d x18, f19, f16
csrrs x20, fflags, x0
li x10, 2415919048
c.sw x14, 8(x10)
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 61
c.addiw x19, 6
divuw x13, x20, x19
fmul.d f19, f20, f18, rmm
csrrs x20, fflags, x0
c.andi x15, 17
froundnx.s f15, f17, rmm
csrrs x18, fflags, x0
fcvt.wu.d x19, f18, rne
csrrs x13, fflags, x0
fdiv.d f14, f14, f16, dyn
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x15
fence.i
fmsub.s f20, f14, f16, f17, dyn
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x18, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x18, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x20, x17, x14
fcvt.l.d x19, f18, dyn
csrrs x13, fflags, x0
fminm.s f16, f16, f17
csrrs x13, fflags, x0
fence.i
flt.s x20, f20, f19
csrrs x20, fflags, x0
fsgnjn.d f18, f19, f20
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f16, f19, f14, f15, dyn
csrrs x15, fflags, x0
mul x13, x18, x18
fadd.d f14, f14, f16, rtz
csrrs x13, fflags, x0
sraiw x19, x16, 26
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x18, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x16, f16, f16
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 12
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x14, x14
fmul.s f17, f14, f14, rdn
csrrs x16, fflags, x0
fcvt.s.d f19, f20, dyn
csrrs x14, fflags, x0
c.addw x13, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x20, x20, x18
remw x17, x13, x19
mulhsu x16, x16, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.s x20, f18, f16
csrrs x17, fflags, x0
li x10, 2415919032
c.sw x14, 12(x10)
c.ebreak
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x13, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 10
fsgnj.s f17, f20, f20
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x16, x20, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 38
fnmsub.s f15, f19, f18, f17, rtz
csrrs x14, fflags, x0
fmadd.d f15, f16, f16, f19, rdn
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x14
li x9, 2415919044
sd x19, 1(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x14, x14, x14
li x10, 2415919061
c.ld x14, 16(x10)
fence.i
csrrci x19, mcause, 8
c.li x16, -25
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x12)
fence.i
fltq.d x13, f17, f20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x14, f20, f16
csrrs x18, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x18, x16, x17
fsgnjn.s f14, f16, f17
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x13, frm, 1
li x17, 2147483647 # SDModel boundary_value: integer boundary operand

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