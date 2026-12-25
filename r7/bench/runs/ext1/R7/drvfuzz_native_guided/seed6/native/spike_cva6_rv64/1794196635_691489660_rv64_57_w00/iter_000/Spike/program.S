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
li x13, 0x3764fcc7b6a92a31
li x14, 0xee6cb7f4b68c78a5
li x15, 0xa61406cc0e72203b
li x16, 0xbd1d91dcd73ac799
li x17, 0xffe604af968fbed1
li x18, 0xc5c6a3893c932b3
li x19, 0x54e669fee67d964a
li x20, 0xfbde4f4b02887884
li x8, 0x44c3f107af2989d5
fmv.d.x f13, x8
li x8, 0x3883c1aee4ff5d3
fmv.d.x f14, x8
li x8, 0xa29f0bf65589c473
fmv.d.x f15, x8
li x8, 0x269b4a20b9200aec
fmv.d.x f16, x8
li x8, 0xbe46bf84a1a5b59c
fmv.d.x f17, x8
li x8, 0x20aebd2bff7c6a4c
fmv.d.x f18, x8
li x8, 0xacd2b0a7c9b6ff54
fmv.d.x f19, x8
li x8, 0xc8e779a19871600d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb790b418946ff111
sd x10, 0(x9)
li x10, 0x62b831762b951130
sd x10, 8(x9)
li x10, 0x28c8a3ef14a37f5a
sd x10, 16(x9)
li x10, 0x2519ac1dc59db84c
sd x10, 24(x9)
li x10, 0x5c1c1037fc484dfd
sd x10, 32(x9)
li x10, 0xce2760ab84a90d23
sd x10, 40(x9)
li x10, 0x4addbc9e7f52358e
sd x10, 48(x9)
li x10, 0xb5284e4b492483ed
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
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addi x18, 19
fcvt.d.wu f18, x14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x13, x20, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
add x20, x15, x14
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -60
fcvt.wu.s x19, f15, rne
csrrs x17, fflags, x0
fence.i
fmv.x.w x20, f14
csrrs x15, fflags, x0
fcvt.l.s x14, f13, dyn
csrrs x13, fflags, x0
li x12, 2415919059
sw x16, 6(x12)
div x20, x18, x19
c.lui x14, 0xfffe7
fnmsub.d f15, f19, f14, f14, rup
csrrs x20, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fdiv.s f18, f20, f17, rmm
csrrs x13, fflags, x0
fmaxm.s f17, f17, f19
csrrs x14, fflags, x0
fence.tso
c.lui x16, 0x5
flt.s x17, f14, f17
csrrs x18, fflags, x0
csrrwi x17, cycle, 28
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x18
li x20, 1124742796
csrrc x20, dcsr, x20
c.slli x20, 45
li x12, 2415919062
sd x19, 13(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x20, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x16, x15
fmaxm.s f13, f15, f14
csrrs x13, fflags, x0
fcvt.d.w f16, x18
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x15, x18, x15
li x11, 2415919047
c.lw x15, 16(x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3763597403 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 4(x9)
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7372582398701338144 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1721334791410207209 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f19, f17, f15, dyn
csrrs x19, fflags, x0
fli.d f18, 1.0
csrrs x19, fflags, x0
lui x15, 200704
fsqrt.d f17, f14, rup
csrrs x18, fflags, x0
remu x13, x18, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
sllw x16, x20, x14
fmv.x.d x20, f17
csrrs x17, fflags, x0
li x20, 3612072054736771040
csrrw x17, cycle, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x17, 1430
flt.s x14, f19, f18
csrrs x17, fflags, x0
froundnx.s f16, f15, dyn
csrrs x18, fflags, x0
froundnx.d f19, f13, dyn
csrrs x18, fflags, x0
feq.s x17, f17, f16
csrrs x19, fflags, x0
or x14, x16, x16
fcvt.s.lu f14, x14, rmm
csrrs x18, fflags, x0
li x2, 2415919047
c.ldsp x14, 0(sp)
fence.i
fleq.s x14, f15, f20
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x14
li x2, 2415919063
c.sdsp x19, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, dyn
csrrs x16, fflags, x0
remu x15, x16, x17
froundnx.d f13, f19, rtz
csrrs x16, fflags, x0
li x2, 2415919036
c.lwsp x18, 0(sp)
csrrwi x13, fcsr, 25
fcvt.d.w f17, x17
csrrs x17, fflags, x0
fence.i
fnmsub.d f13, f20, f20, f20, rne
csrrs x20, fflags, x0
mulh x17, x16, x20
li x10, 2415919064
lb x13, 8(x10)
fmin.s f13, f20, f15
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 18
fleq.d x19, f15, f15
csrrs x16, fflags, x0
fence.i
fcvt.d.w f15, x17
csrrs x20, fflags, x0
slti x19, x20, 245
fence.i
rem x16, x13, x19
fleq.s x17, f13, f19
csrrs x14, fflags, x0
mulw x18, x17, x17
c.mv x16, x13
c.nop
sltu x15, x15, x19
sraiw x13, x20, 7
csrrwi x17, mtval2, 11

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