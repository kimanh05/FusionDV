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
li x13, 0xe10dc5a9620da3ac
li x14, 0x4d05a34bb7c73121
li x15, 0x51737546bcf6eeb6
li x16, 0xab418c7070317c61
li x17, 0x70077876db57befc
li x18, 0xf2d9a764256ec2e7
li x19, 0x5fb8914109c5f099
li x20, 0x3f0b42d914c48c61
li x8, 0x8847e35d77b7913e
fmv.d.x f13, x8
li x8, 0x404ceadf22927290
fmv.d.x f14, x8
li x8, 0x6c5bc941f15fb4c4
fmv.d.x f15, x8
li x8, 0xb7375bbdb6dbbf7c
fmv.d.x f16, x8
li x8, 0xae1d9c865bd728cc
fmv.d.x f17, x8
li x8, 0x7db6432acb8f9307
fmv.d.x f18, x8
li x8, 0x673efbf6e34e1a85
fmv.d.x f19, x8
li x8, 0x666792e1be4a05ce
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd794934ea18bf8bf
sd x10, 0(x9)
li x10, 0x15944c463b2b1a75
sd x10, 8(x9)
li x10, 0xb42ab9723dff10be
sd x10, 16(x9)
li x10, 0xb03d8fb287dfb0aa
sd x10, 24(x9)
li x10, 0xb0c6e15658cc00af
sd x10, 32(x9)
li x10, 0x6596b10f358d56bb
sd x10, 40(x9)
li x10, 0xcc73b50ce8a0c523
sd x10, 48(x9)
li x10, 0xf6551283dac1b46c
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
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
divu x13, x15, x20
c.lui x18, 0xfffe0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x20, x20, x20
remw x14, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1
csrrw x14, frm, x19
mulhu x16, x16, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x19
fence.i
xori x16, x16, -1851
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f14, f20, f20
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x20, x14, x19
c.andi x15, 5
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rne
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -1
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 1503
xor x19, x19, x16
fcvt.wu.s x19, f13, rmm
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 3
fence.i
fsgnjn.d f20, f13, f14
csrrs x16, fflags, x0
li x11, 2415919062
sb x16, 7(x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, rmm
csrrs x17, fflags, x0
fence.i
fmin.d f20, f15, f13
csrrs x14, fflags, x0
c.addiw x15, -2
fmv.x.w x18, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -24
fence.i
fence.i
fmaxm.d f17, f18, f20
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x17, x19, x14
fcvt.d.w f20, x16
csrrs x17, fflags, x0
fltq.s x19, f20, f17
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 11
fmv.x.d x17, f13
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, 8
c.addi x17, 26
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 47
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x14, x18
fsgnj.s f19, f13, f13
csrrs x17, fflags, x0
li x9, 2415919050
c.sd x14, 16(x9)
srliw x20, x18, 20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
fclass.d x17, f16
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x14, x15, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x18, fflags, x0
fence.i
fsub.d f18, f15, f15, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5094835932368055489 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 600912048965701287 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f17, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f15, f19, rdn
csrrs x17, fflags, x0
flt.d x20, f16, f19
csrrs x18, fflags, x0
fclass.d x13, f15
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x19, f14
csrrs x13, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 2(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x20, x19, x18
fnmsub.d f17, f15, f13, f16, rup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
fence.i
fmv.w.x f14, x13
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x15, x14, x20
fcvt.d.lu f19, x13, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x15, x17
fle.d x13, f17, f15
csrrs x15, fflags, x0
div x18, x16, x18
fence.i
c.andi x13, 29
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)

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