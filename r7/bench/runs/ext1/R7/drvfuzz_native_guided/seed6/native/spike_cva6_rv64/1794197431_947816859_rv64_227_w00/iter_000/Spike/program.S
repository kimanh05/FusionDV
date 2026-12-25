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
li x13, 0x449bc15843d9fe14
li x14, 0x996f03bdeeaffaa9
li x15, 0xdc91794ea7350887
li x16, 0x33844b349b618598
li x17, 0x4c35ffa7519a496a
li x18, 0xf8c57048f7490c46
li x19, 0xe44ec7531682b254
li x20, 0xf318cd5f62e8d104
li x8, 0x878fef571bcbf8a2
fmv.d.x f13, x8
li x8, 0x67756daa109671b0
fmv.d.x f14, x8
li x8, 0x9272738d0e9b3c10
fmv.d.x f15, x8
li x8, 0xf8bf9f8c73501cc
fmv.d.x f16, x8
li x8, 0x74d098ba4316811f
fmv.d.x f17, x8
li x8, 0x67e69479279bd977
fmv.d.x f18, x8
li x8, 0x508f673da15dc555
fmv.d.x f19, x8
li x8, 0xd6b4812a94a160b8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4e6e6122d41aec41
sd x10, 0(x9)
li x10, 0xe5eb9253ef749992
sd x10, 8(x9)
li x10, 0x204107c202f657cd
sd x10, 16(x9)
li x10, 0x4e4345acfa19915b
sd x10, 24(x9)
li x10, 0x6b29397b64e08b59
sd x10, 32(x9)
li x10, 0xd471a3c70722861d
sd x10, 40(x9)
li x10, 0x16e2e2db612bfef5
sd x10, 48(x9)
li x10, 0x5966f23b564b3c79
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
li x8, 2415919034
fld f19, 0(x8)
csrrs x14, fflags, x0
fence.i
c.addi x17, 14
fleq.s x13, f15, f13
csrrs x19, fflags, x0
li x2, 2415919065
c.sdsp x14, 16(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, -1553
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x17
ori x16, x19, -278
divw x20, x13, x20
c.mv x18, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x14
fdiv.s f19, f17, f19, rmm
csrrs x13, fflags, x0
fnmsub.d f16, f13, f16, f16, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
div x15, x18, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x13, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x14, x17, x13
c.slli x17, 37
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x17, -7713754219055604527
csrrc x15, mtval, x17
sra x17, x19, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x19, 1174435186364843299
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x13, dscratch1, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x17, x16
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x13
sltiu x17, x18, 1341
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x14, fflags, x0
add x19, x19, x18
li x2, 2415919069
c.lwsp x13, 16(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x19, x14
fence.i
xor x19, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x15, 6
c.addi16sp sp, 16
c.addw x15, x13
fdiv.d f19, f19, f16, rtz
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x17, fflags, x0
mulhu x20, x14, x13
fence.i
fence.i
fmadd.s f16, f14, f15, f17, rmm
csrrs x13, fflags, x0
fdiv.d f18, f14, f14, rdn
csrrs x17, fflags, x0
fcvt.s.lu f19, x18, dyn
csrrs x16, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 12(x11)
addw x13, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x17, x14, x14
fmsub.d f16, f20, f20, f17, rdn
csrrs x13, fflags, x0
li x9, 2415919033
sw x13, 4(x9)
fnmsub.s f16, f13, f19, f15, rup
csrrs x19, fflags, x0
fminm.d f19, f15, f16
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f13, f17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x14, 1966
fli.d f14, 0.875
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x14
fsgnjn.s f13, f19, f13
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x16, x15, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fsub.d f18, f19, f19, rmm
csrrs x14, fflags, x0
divw x19, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 53
fdiv.s f16, f18, f19, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x17, f14
csrrs x20, fflags, x0
fmsub.d f15, f18, f18, f14, dyn
csrrs x18, fflags, x0
fcvt.l.s x20, f16, rtz
csrrs x18, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 13(x9)
csrrs x18, fflags, x0
froundnx.d f20, f20, rtz
csrrs x16, fflags, x0
csrrsi x16, time, 20
fnmsub.s f17, f20, f16, f17, dyn
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x20, x13
fle.d x18, f18, f17
csrrs x20, fflags, x0
c.srai x14, 48
csrrci x18, cycle, 29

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