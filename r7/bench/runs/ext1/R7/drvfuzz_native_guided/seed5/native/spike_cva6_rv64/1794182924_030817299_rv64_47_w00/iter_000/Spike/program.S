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
li x13, 0xad0b9bf80e4f680
li x14, 0x921023042d2cdc8a
li x15, 0x71ab3a9843a7f7cf
li x16, 0xdc2ab7fd248afb61
li x17, 0xef6f61009292947
li x18, 0xa2083ad93e31ed75
li x19, 0x8264c88d5cca33c4
li x20, 0x8794d6d67746f5d1
li x8, 0x86ad87a76f14a1ca
fmv.d.x f13, x8
li x8, 0xc410900d94567bc7
fmv.d.x f14, x8
li x8, 0x84049826b9296883
fmv.d.x f15, x8
li x8, 0xc088ef12a4fe9da0
fmv.d.x f16, x8
li x8, 0x61b5994d1b9c4ee
fmv.d.x f17, x8
li x8, 0xef8b3a867544b1be
fmv.d.x f18, x8
li x8, 0x7dd1af45d1a5c97c
fmv.d.x f19, x8
li x8, 0x10889da795c8747b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8fc19fae079c8463
sd x10, 0(x9)
li x10, 0x7dbf4a63921c8358
sd x10, 8(x9)
li x10, 0x4b2a751406554a23
sd x10, 16(x9)
li x10, 0xae6fbee0b5a51f20
sd x10, 24(x9)
li x10, 0xacda4f5269a36ab
sd x10, 32(x9)
li x10, 0xa32bf7ad2fe32abc
sd x10, 40(x9)
li x10, 0x5b5dc81b0af81c5a
sd x10, 48(x9)
li x10, 0xc2eb92a9c1701737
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
fsub.d f14, f19, f19, dyn
csrrs x20, fflags, x0
mulw x16, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, rmm
csrrs x15, fflags, x0
li x8, 2415919047
lbu x15, 2(x8)
fsub.d f18, f13, f20, dyn
csrrs x16, fflags, x0
add x19, x14, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x19, x20, x20
fltq.d x14, f16, f18
csrrs x20, fflags, x0
fence.i
fence.i
fmv.d.x f20, x13
csrrs x20, fflags, x0
fleq.s x20, f14, f13
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2359629925 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 497370820 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 0(x10)
fadd.s f18, f14, f17, rne
csrrs x20, fflags, x0
fence.i
fround.s f13, f17, rmm
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
remuw x17, x19, x16
fmadd.d f14, f13, f19, f16, rtz
csrrs x14, fflags, x0
fsgnjn.s f19, f19, f19
csrrs x13, fflags, x0
fence.i
fcvt.d.w f13, x19
csrrs x15, fflags, x0
li x10, 2415919069
lb x15, 6(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x20, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
divuw x13, x20, x19
li x12, 2415919048
lwu x16, 4(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x15, 0x6
fmaxm.d f15, f19, f13
csrrs x17, fflags, x0
c.lui x16, 0xfffe6
fmin.d f13, f14, f13
csrrs x20, fflags, x0
c.andi x13, -23
fsub.d f13, f13, f14, dyn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x19, fflags, x0
c.addiw x19, 29
csrrci x17, fflags, 19
fsgnjx.s f15, f20, f19
csrrs x17, fflags, x0
mulw x14, x20, x15
c.mv x19, x19
li x14, 3
csrrc x20, frm, x14
fcvt.s.lu f15, x14, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f14, f15, f15, f15, dyn
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rne
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 5(x12)
addiw x17, x15, 833
fence.i
flt.s x17, f14, f15
csrrs x14, fflags, x0
c.add x15, x18
fcvt.wu.d x16, f20, dyn
csrrs x18, fflags, x0
li x16, 14
csrrc x18, mcause, x16
fence.i
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, -31
fence iw, w
li x10, 2415919065
lb x19, 14(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x20
slti x13, x19, 381
div x18, x16, x19
li x8, 2415919058
c.lw x14, 12(x8)
sltu x18, x14, x14
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x17, x17
fence.i
mulh x16, x17, x20
sub x20, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x20, -10
fence orw, r
fnmsub.s f15, f15, f18, f20, rdn
csrrs x16, fflags, x0
c.sub x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x19, x15
csrrci x20, mscratch, 23
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x13, 1767
div x15, x15, x13
fli.d f19, 256.0
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f17, f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 6(x8)
csrrs x13, fflags, x0
fcvt.d.w f17, x17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup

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