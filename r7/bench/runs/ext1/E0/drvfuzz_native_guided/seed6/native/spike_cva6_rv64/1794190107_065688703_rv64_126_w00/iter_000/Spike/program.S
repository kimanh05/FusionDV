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
li x13, 0xfba8dd1ea89b8f30
li x14, 0x2bbf362d77cf4540
li x15, 0x156ae818159333d0
li x16, 0x3b972c35a443dc8b
li x17, 0xd385469841de88b4
li x18, 0x4071f1bb4145891e
li x19, 0x7b50c6416e8f6d37
li x20, 0xeb4af5f69beff538
li x8, 0xa4128a757533b312
fmv.d.x f13, x8
li x8, 0xe4973dc190cdff2d
fmv.d.x f14, x8
li x8, 0x57b34ccfd282e155
fmv.d.x f15, x8
li x8, 0x1ca2fea2614a314c
fmv.d.x f16, x8
li x8, 0xfb57c0b5269900aa
fmv.d.x f17, x8
li x8, 0xf6bbca2d03105520
fmv.d.x f18, x8
li x8, 0x6aa6061d3fe60e14
fmv.d.x f19, x8
li x8, 0x1e89b8d272daead6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4ed283dc85cc07f5
sd x10, 0(x9)
li x10, 0x8e96ad3a48f59c7d
sd x10, 8(x9)
li x10, 0x168e82d18bae013e
sd x10, 16(x9)
li x10, 0xd53027b687546656
sd x10, 24(x9)
li x10, 0xd40b54a51a8cd955
sd x10, 32(x9)
li x10, 0x393349b7d77f243d
sd x10, 40(x9)
li x10, 0xa028a1e338d06407
sd x10, 48(x9)
li x10, 0x9ada34da0fd654c6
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
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x14
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x20, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x13, x18
fsub.d f15, f13, f13, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.wu.s x16, f17, dyn
csrrs x20, fflags, x0
mulw x17, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x15, x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, rtz
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 33
fmsub.d f19, f15, f19, f20, rne
csrrs x16, fflags, x0
ori x19, x15, -319
fence.i
fence.i
fence.i
fleq.d x18, f17, f18
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x8)
c.slli x13, 13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x20, x13
li x11, 2415919068
flw f16, 0(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2913684473 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3559966519 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x16, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f19, f16, f17
csrrs x14, fflags, x0
feq.d x20, f20, f20
csrrs x15, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
c.nop
c.mv x17, x13
fmaxm.s f18, f17, f17
csrrs x13, fflags, x0
fnmadd.d f20, f17, f14, f14, dyn
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rdn
csrrs x13, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.add x19, x20
fcvt.s.lu f14, x16, rtz
csrrs x15, fflags, x0
csrrwi x16, time, 15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.d.x f19, x18
csrrs x20, fflags, x0
li x10, 2415919063
lhu x19, 4(x10)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x15
fence.i
c.xor x14, x14
slt x19, x18, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 55
fminm.d f17, f14, f15
csrrs x19, fflags, x0
fence.tso
fminm.s f13, f19, f17
csrrs x13, fflags, x0
c.addiw x18, -23
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x17
fleq.d x17, f16, f18
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x18, x13, x20
fcvtmod.w.d x13, f13, rtz
csrrs x14, fflags, x0
feq.s x17, f19, f16
csrrs x19, fflags, x0
fnmsub.d f17, f20, f16, f15, rdn
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x17, -1953
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fle.s x14, f20, f13
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x20, 12
fli.d f15, 0x1.0p-15
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
mulw x13, x13, x16
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x8)
fmaxm.s f15, f18, f15
csrrs x19, fflags, x0
fcvt.s.l f18, x17, rmm
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x16
fsgnjn.s f17, f13, f17
csrrs x13, fflags, x0
fsgnjn.s f14, f14, f19
csrrs x20, fflags, x0
lui x20, 811008
c.and x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x15, x16, 60
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x2, 2415919065
c.lwsp x18, 8(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup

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