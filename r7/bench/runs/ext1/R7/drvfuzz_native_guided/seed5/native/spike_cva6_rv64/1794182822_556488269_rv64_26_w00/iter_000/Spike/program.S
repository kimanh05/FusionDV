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
li x13, 0x6cb3923a465a91e
li x14, 0x38461121cc485dee
li x15, 0xdd7249ca03e3f0a9
li x16, 0x923c506120dd0889
li x17, 0xec52f7321c3b0633
li x18, 0xcf6acdada0286229
li x19, 0x5ce7bc739880cc5c
li x20, 0xea4d0212f5cd6882
li x8, 0xb3d5235d439d9bad
fmv.d.x f13, x8
li x8, 0x300ba77bf7e5cf6d
fmv.d.x f14, x8
li x8, 0xbfc41cf29015b00e
fmv.d.x f15, x8
li x8, 0x5e77c12a089e8737
fmv.d.x f16, x8
li x8, 0xdd79e2392fc2a60d
fmv.d.x f17, x8
li x8, 0xa4ee9eb8cca9fc83
fmv.d.x f18, x8
li x8, 0x1ca31fef50533096
fmv.d.x f19, x8
li x8, 0x39beb9320003546
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x663854b0803a8504
sd x10, 0(x9)
li x10, 0x9367dd755ce63c0c
sd x10, 8(x9)
li x10, 0x2272796d338fb53e
sd x10, 16(x9)
li x10, 0x9e9ab5cc90a4191d
sd x10, 24(x9)
li x10, 0xf519edb8fb3652ff
sd x10, 32(x9)
li x10, 0x96f3f4095b8799c0
sd x10, 40(x9)
li x10, 0xe621ca3cf1b5cd6b
sd x10, 48(x9)
li x10, 0x403d7842230bfef2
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
fcvt.l.d x19, f17, rup
csrrs x18, fflags, x0
fence.i
c.ebreak
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x19, x18, x15
fround.s f19, f13, rup
csrrs x14, fflags, x0
fminm.s f20, f18, f16
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x14
froundnx.s f16, f17, rup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x18
c.ebreak
fcvt.lu.s x20, f14, rdn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x20, dpc, 31
li x8, 2415919050
sd x15, 6(x8)
fmsub.d f20, f13, f19, f18, rne
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, -11
fmaxm.d f15, f19, f18
csrrs x15, fflags, x0
flt.d x20, f17, f17
csrrs x18, fflags, x0
fmaxm.d f17, f13, f18
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x13
c.li x18, 12
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x20, -1439
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f18, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1924957649879959039
csrrs x17, instret, x18
fltq.d x14, f14, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1526912847720018466 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x16, fflags, x0
lui x15, 790528
fmsub.d f16, f13, f18, f18, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x18, fflags, x0
fcvt.lu.d x18, f14, dyn
csrrs x15, fflags, x0
fnmadd.s f18, f20, f20, f13, rdn
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x19, x14
li x2, 2415919057
c.lwsp x13, 0(sp)
li x10, 2415919062
fsd f15, 2(x10)
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x14, dyn
csrrs x20, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 3(x10)
fence.i
fmv.x.w x13, f17
csrrs x19, fflags, x0
fnmadd.s f17, f13, f16, f20, dyn
csrrs x15, fflags, x0
fsub.d f16, f15, f17, dyn
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, rdn
csrrs x16, fflags, x0
li x17, 8
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x15, mcause, x17
fcvt.s.w f20, x16, rtz
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x15, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x17, x16
fleq.d x18, f18, f14
csrrs x19, fflags, x0
fcvt.s.w f19, x14, dyn
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x16, x20, 14
li x12, 2415919058
c.sw x13, 8(x12)
fminm.d f15, f16, f19
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x19, x18
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x15, x14
c.slli x15, 9
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x20, 1488
slli x16, x20, 15
li x8, 2415919063
c.lw x14, 16(x8)
li x16, 10
csrrc x19, fflags, x16
c.add x16, x14
div x16, x15, x18
li x10, 2415919052
c.sd x15, 16(x10)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 4(x9)
fminm.s f19, f13, f18
csrrs x13, fflags, x0
li x8, 2415919070
fsd f13, 7(x8)
csrrs x15, fflags, x0
c.srli x13, 7
fence.i
mulhu x15, x13, x17
fmsub.d f14, f19, f20, f19, rmm
csrrs x19, fflags, x0
fsgnj.s f13, f20, f17
csrrs x15, fflags, x0
fence.i
li x12, 2415919049
c.sw x13, 4(x12)
fminm.s f14, f19, f17
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x20, x18, 840
fence.i
divuw x17, x20, x14
fence.i
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 1(x8)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x9)
c.addiw x15, 28
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x16
c.andi x15, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand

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