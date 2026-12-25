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
li x13, 0xba002414bc3c7986
li x14, 0x55d2c76c4450dce1
li x15, 0x7d7ca5894348e5ff
li x16, 0xcac0e00f7562ce65
li x17, 0xd71f56ac028d5fb7
li x18, 0xcc1df10b783a5854
li x19, 0x3dd61bb98122adb5
li x20, 0x19f77bfd5b8a188a
li x8, 0xe5c66d8474119b37
fmv.d.x f13, x8
li x8, 0x76fa1c99d2a4b7ff
fmv.d.x f14, x8
li x8, 0x19652b49784fe33b
fmv.d.x f15, x8
li x8, 0xb04e31473d28f6e8
fmv.d.x f16, x8
li x8, 0x26467c747f75043c
fmv.d.x f17, x8
li x8, 0xd6d11d6e5f443997
fmv.d.x f18, x8
li x8, 0x94f9a0b5d75162da
fmv.d.x f19, x8
li x8, 0xbdc94c821e989f89
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x65942454d8a5ae92
sd x10, 0(x9)
li x10, 0x3218c485a2d7852
sd x10, 8(x9)
li x10, 0x7b6ce780f7ca9127
sd x10, 16(x9)
li x10, 0x3501431834ccda84
sd x10, 24(x9)
li x10, 0x35057962c87fa20a
sd x10, 32(x9)
li x10, 0xc9c262d7351b7f3d
sd x10, 40(x9)
li x10, 0xc6eac3285c3d5f2
sd x10, 48(x9)
li x10, 0x37b45cf3d3d88db9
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
fsgnjn.s f15, f13, f14
csrrs x20, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x14
fence.i
fleq.d x15, f17, f13
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fminm.s f14, f18, f16
csrrs x20, fflags, x0
c.subw x15, x14
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 14(x11)
c.mv x20, x16
srli x13, x16, 39
csrrci x13, frm, 13
fence.i
srliw x18, x20, 11
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 3(x9)
li x2, 2415919050
c.sdsp x18, 16(sp)
fltq.s x20, f20, f14
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x15
sllw x18, x13, x14
c.nop
c.subw x13, x13
c.addiw x13, -24
li x8, 2415919057
lwu x13, 16(x8)
csrrwi x20, mtval, 11
c.nop
fcvt.s.w f13, x15, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x19, f16, f14
csrrs x18, fflags, x0
sll x14, x13, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x15
fmv.d.x f15, x18
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, 21
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 6(x11)
c.subw x13, x13
li x17, -1226025808295309768
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x17, mscratch, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x17
feq.d x17, f17, f20
csrrs x17, fflags, x0
fmin.s f14, f19, f15
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fsgnjx.d f15, f17, f20
csrrs x16, fflags, x0
divuw x14, x20, x18
li x2, 2415919054
c.swsp x18, 0(sp)
li x2, 2415919055
c.lwsp x18, 16(sp)
fadd.s f18, f16, f16, rup
csrrs x14, fflags, x0
slt x14, x20, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x11, 2415919058
fld f14, 12(x11)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5744503884515600513 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f15, f20, f15
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1315608820781783314 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8602242876041383622 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x15, x19
divw x20, x19, x13
fsub.s f14, f14, f14, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9089698516021167975
csrrs x13, mscratch, x17
divw x14, x13, x18
fence.i
sraiw x17, x14, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x16, x18, -172
fmsub.s f17, f14, f18, f18, dyn
csrrs x18, fflags, x0
flt.s x13, f19, f19
csrrs x18, fflags, x0
csrrci x14, mscratch, 10
li x12, 2415919046
fsw f20, 13(x12)
csrrs x15, fflags, x0
addiw x20, x16, 527
fsgnjx.s f19, f20, f20
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x13, x20, x14
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x15, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919047
c.sdsp x19, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x15
fnmsub.d f15, f14, f14, f20, rmm
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x20, 797
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x13, x17, x13
fcvt.lu.d x18, f19, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4030443369 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 758868315 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup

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