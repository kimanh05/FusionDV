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
li x13, 0x28db7e363d7dd517
li x14, 0xf09e264c431c65aa
li x15, 0xf61f62cba491a2c6
li x16, 0xf6381af77120f96b
li x17, 0x9e4810f967578b1c
li x18, 0xf4c40cdbf2ef8bde
li x19, 0x8cb9e8efb62218a5
li x20, 0x38fab53a144cc5dc
li x8, 0x9b3f14029d7b9331
fmv.d.x f13, x8
li x8, 0x6d4dc043057fb313
fmv.d.x f14, x8
li x8, 0x2679bceeb89ac320
fmv.d.x f15, x8
li x8, 0x3d593007c7c06e9c
fmv.d.x f16, x8
li x8, 0xc8476185a3240ebe
fmv.d.x f17, x8
li x8, 0xfd4887bd657e38c7
fmv.d.x f18, x8
li x8, 0x74e6b60f59a2cc5f
fmv.d.x f19, x8
li x8, 0x59f1c1652988d40e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xba3ab12875345fa2
sd x10, 0(x9)
li x10, 0xc0ef325747f5c86d
sd x10, 8(x9)
li x10, 0xc99d53089fe0e621
sd x10, 16(x9)
li x10, 0x2aeb40acf660557
sd x10, 24(x9)
li x10, 0xdad72a83b19b9c6a
sd x10, 32(x9)
li x10, 0xb7e00121b2064eee
sd x10, 40(x9)
li x10, 0x74012f24e6d83e41
sd x10, 48(x9)
li x10, 0xb6234d303bb8cdab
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
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 41
mulh x20, x14, x15
fence.i
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
andi x13, x17, -247
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f20, x15, rne
csrrs x14, fflags, x0
fence.i
fdiv.d f17, f18, f20, rne
csrrs x14, fflags, x0
c.lui x20, 0xffff1
c.nop
froundnx.s f18, f15, rup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f17, f17, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.d f19, f15, rmm
csrrs x16, fflags, x0
fence.i
sub x20, x20, x14
fminm.s f20, f19, f19
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 8(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x15, 708608
fcvt.lu.d x18, f18, rdn
csrrs x13, fflags, x0
fcvt.lu.s x17, f15, rup
csrrs x15, fflags, x0
feq.s x15, f17, f17
csrrs x13, fflags, x0
fli.s f15, 4.0
csrrs x16, fflags, x0
fminm.s f16, f13, f17
csrrs x17, fflags, x0
li x11, 2415919038
fld f18, 6(x11)
csrrs x18, fflags, x0
c.lui x20, 0xe
fclass.s x13, f14
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x19
csrrci x19, dscratch1, 1
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x20, 631
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 4011057540558893383
csrrw x13, dscratch1, x18
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x13
c.li x14, 24
li x2, 2415919044
c.sdsp x15, 16(sp)
c.andi x14, -5
fcvt.s.lu f19, x20, rmm
csrrs x15, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
fence.i
fsub.s f16, f18, f15, rdn
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 29
fence.i
li x16, 7140589224781431802
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval, x16
li x17, 1140888404
csrrs x15, dcsr, x17
li x10, 2415919067
c.lw x13, 4(x10)
fltq.d x19, f16, f20
csrrs x18, fflags, x0
csrrci x19, fflags, 15
mulh x17, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 7(x10)
fence.i
c.addw x15, x13
fdiv.s f18, f16, f13, dyn
csrrs x13, fflags, x0
fcvt.d.l f19, x17, rtz
csrrs x14, fflags, x0
fle.s x14, f17, f16
csrrs x13, fflags, x0
fleq.s x16, f18, f13
csrrs x14, fflags, x0
c.lui x16, 0xfffe9
c.andi x13, -5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919047
c.sdsp x13, 16(sp)
remu x20, x14, x15
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 2(x11)
li x10, 2415919056
c.sd x13, 0(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x16, x14, x15
slt x20, x20, x13
fmv.x.d x20, f16
csrrs x20, fflags, x0
fli.d f19, 8.0
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f13, f19, f18, rtz
csrrs x13, fflags, x0
c.nop
flt.d x13, f20, f20
csrrs x19, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x17
csrrsi x16, mcause, 5
fnmsub.d f19, f15, f15, f13, dyn
csrrs x16, fflags, x0
rem x20, x14, x17
remu x20, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f14, f20, f17
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x18, x17
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access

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