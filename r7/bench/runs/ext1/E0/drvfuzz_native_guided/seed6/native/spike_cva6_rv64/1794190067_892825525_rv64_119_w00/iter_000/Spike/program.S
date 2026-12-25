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
li x13, 0x66b567302ae18a23
li x14, 0xe597039f3ed6b49f
li x15, 0xaa4fcc338c0ed225
li x16, 0xfe2285e881dbea93
li x17, 0x86755baf6a43dfc0
li x18, 0xf09e06939b770b9f
li x19, 0x73d9592f892247e2
li x20, 0x995f42809579e9a
li x8, 0x2532b5d8ab6be9b4
fmv.d.x f13, x8
li x8, 0x8882376c68c89a37
fmv.d.x f14, x8
li x8, 0x99dae81818b2fcba
fmv.d.x f15, x8
li x8, 0xdc2fb6e1ca9c8a09
fmv.d.x f16, x8
li x8, 0x6a9f8ac5e286d531
fmv.d.x f17, x8
li x8, 0x804161ef066a9c8b
fmv.d.x f18, x8
li x8, 0x2c8e8d0d34f3aa12
fmv.d.x f19, x8
li x8, 0x6a3b1c09ee13fa6b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9714511c3ca72142
sd x10, 0(x9)
li x10, 0x9fb529fd11ba4263
sd x10, 8(x9)
li x10, 0x8dd6567aa4a217f0
sd x10, 16(x9)
li x10, 0x3574cb34ddb8b5d7
sd x10, 24(x9)
li x10, 0x1cfe9ff798a35372
sd x10, 32(x9)
li x10, 0x8327c58b92d3ef17
sd x10, 40(x9)
li x10, 0xdc2ae6fc2c2f1874
sd x10, 48(x9)
li x10, 0xd5cb992c13dba07e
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x16
fle.d x17, f14, f14
csrrs x17, fflags, x0
slli x19, x13, 28
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
divu x19, x15, x17
divuw x13, x17, x18
fence.i
fence.i
fmv.x.d x17, f13
csrrs x19, fflags, x0
lui x20, 724992
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 3(x12)
c.ebreak
fsgnjn.d f18, f14, f13
csrrs x19, fflags, x0
mulhu x16, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x13
fsqrt.s f19, f16, dyn
csrrs x17, fflags, x0
rem x15, x17, x20
li x10, 2415919033
fld f20, 10(x10)
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x14
csrrwi x19, cycle, 27
fmv.d.x f19, x13
csrrs x16, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rne
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f18, f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x20
fltq.s x18, f17, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x15, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8941329880025706687 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -7614285367765641364 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, -11
and x13, x20, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x13, x20, x13
fmaxm.d f14, f13, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
and x16, x18, x19
mulw x14, x20, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x14
fsgnj.d f19, f16, f16
csrrs x19, fflags, x0
fli.s f13, 1.5
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x15
fence.i
fmul.d f18, f19, f19, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f17, f19, f20
csrrs x20, fflags, x0
fltq.d x17, f13, f15
csrrs x17, fflags, x0
sub x13, x13, x20
fence.i
fence.i
feq.d x13, f14, f15
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, dyn
csrrs x19, fflags, x0
fence.i
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x18, x16, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 13
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x20
c.subw x15, x15
srliw x19, x16, 3
csrrsi x19, fflags, 8
andi x19, x17, 210
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x18, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f18, f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919071
lwu x19, 11(x8)
slli x15, x19, 13
mulhsu x15, x20, x15
fle.s x13, f18, f17
csrrs x13, fflags, x0
fminm.s f17, f17, f14
csrrs x18, fflags, x0
fmv.w.x f18, x20
csrrs x20, fflags, x0
fleq.d x18, f16, f15
csrrs x18, fflags, x0
fmin.s f20, f16, f16
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f18, rmm # Post data-sensitive cleanup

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