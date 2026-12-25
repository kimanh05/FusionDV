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
li x13, 0x150b95fb5907571b
li x14, 0x30087a3720aca2a
li x15, 0x819249f0bdd41043
li x16, 0x64e4983dd554fe5b
li x17, 0x5756764c0db6a648
li x18, 0xda00a10ff283e438
li x19, 0xdd761b965025544e
li x20, 0xee48dacea64087d5
li x8, 0x75857215e0bda1fb
fmv.d.x f13, x8
li x8, 0x25b3729f7ce249ee
fmv.d.x f14, x8
li x8, 0x1917ede248b7ed05
fmv.d.x f15, x8
li x8, 0x63064f9a93080c73
fmv.d.x f16, x8
li x8, 0xd83e885be9d5c29b
fmv.d.x f17, x8
li x8, 0xe048763587dd3141
fmv.d.x f18, x8
li x8, 0x6117f65382525fe5
fmv.d.x f19, x8
li x8, 0x311f5c5a34912b8d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe66c062dea216175
sd x10, 0(x9)
li x10, 0xc3e5982154d408ba
sd x10, 8(x9)
li x10, 0xfb815ed58939d8ee
sd x10, 16(x9)
li x10, 0xdab4a2a3f3512dff
sd x10, 24(x9)
li x10, 0xb31454ada8d45c91
sd x10, 32(x9)
li x10, 0x7bc33c9d46aa3062
sd x10, 40(x9)
li x10, 0xee787c4f8a480a5b
sd x10, 48(x9)
li x10, 0xf5f2159377bce463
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
fleq.s x17, f15, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x15, x20, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x16, x13, x20
sll x20, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x14, x13, x19
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x8)
fltq.s x16, f20, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.wu f16, x20, rtz
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
fcvt.w.s x18, f13, rne
csrrs x13, fflags, x0
fence.i
fmadd.d f19, f14, f15, f15, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.d f15, f16, f14, rdn
csrrs x19, fflags, x0
addw x19, x20, x13
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rdn
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x14, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x20
c.add x18, x17
fcvt.lu.d x15, f17, dyn
csrrs x14, fflags, x0
fadd.s f15, f16, f18, rdn
csrrs x16, fflags, x0
fence or, w
li x19, -1 # SDModel boundary_value: integer boundary operand
andi x16, x19, 1994
fence.i
fence.i
divuw x18, x16, x16
fminm.d f13, f18, f14
csrrs x13, fflags, x0
fmsub.s f19, f20, f16, f13, rtz
csrrs x15, fflags, x0
fsgnjx.s f13, f18, f16
csrrs x16, fflags, x0
fence.i
slti x19, x19, -1293
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 33
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x18, x20
ori x14, x13, 1643
fleq.d x17, f19, f14
csrrs x16, fflags, x0
srli x13, x13, 36
li x2, 2415919055
c.ldsp x13, 0(sp)
or x18, x16, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x15
li x9, 2415919038
c.sd x14, 0(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2879699803891888331
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch1, x19
fence.i
li x8, 2415919040
c.sd x15, 0(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -623
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 1
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x16
fcvt.wu.d x14, f17, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x15, f15, f17
csrrs x19, fflags, x0
divw x13, x17, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fcvt.w.s x15, f20, rtz
csrrs x15, fflags, x0
fsqrt.s f19, f16, dyn
csrrs x14, fflags, x0
remw x16, x20, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
c.srli x15, 14
fdiv.s f15, f19, f19, rtz
csrrs x16, fflags, x0
c.srai x14, 51
li x2, 2415919056
c.sdsp x17, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rdn
csrrs x18, fflags, x0
fcvt.s.w f17, x13, dyn
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 12(x11)
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
fcvt.d.w f14, x17
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
and x13, x20, x17
fmaxm.s f14, f13, f13
csrrs x13, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 15(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x13, x13, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13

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