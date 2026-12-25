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
li x13, 0x737da87e9a9d6994
li x14, 0x5f80702bf28c0d24
li x15, 0x6917e2dfd11b339b
li x16, 0x171445430dc27531
li x17, 0x2b6c8ee2c9faed65
li x18, 0xe092a7c46577a8ea
li x19, 0x96aa8b2923b55f30
li x20, 0xd9cd8c1b7cb95387
li x8, 0x8cd4b8885a79c9c5
fmv.d.x f13, x8
li x8, 0x9df6d6a7c34280e7
fmv.d.x f14, x8
li x8, 0x63571ad9cfdde87a
fmv.d.x f15, x8
li x8, 0x9d5e12edce0c8861
fmv.d.x f16, x8
li x8, 0xbef12b300585eb89
fmv.d.x f17, x8
li x8, 0x90ca6a05f9d28896
fmv.d.x f18, x8
li x8, 0x5c6e6e77453e4970
fmv.d.x f19, x8
li x8, 0xcf04d563b3915e6f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3b42ef8f3f18dae
sd x10, 0(x9)
li x10, 0xa19e646d4d4373dc
sd x10, 8(x9)
li x10, 0x67ebcb7240d09744
sd x10, 16(x9)
li x10, 0xc1bc343e6cc711d8
sd x10, 24(x9)
li x10, 0xcfc268193053255f
sd x10, 32(x9)
li x10, 0x813839ffdaea20f2
sd x10, 40(x9)
li x10, 0x41034611694f17ce
sd x10, 48(x9)
li x10, 0x1a1d05b213bfacc4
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
fmv.d.x f13, x13
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmv.w.x f19, x16
csrrs x18, fflags, x0
fcvt.s.wu f19, x16, dyn
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 10
li x12, 2415919056
lb x13, 10(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x17, x17
fround.s f14, f16, rtz
csrrs x18, fflags, x0
add x16, x19, x18
fle.d x15, f13, f17
csrrs x19, fflags, x0
lui x20, 282624
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 31
froundnx.s f17, f19, dyn
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 60
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x20
c.subw x13, x13
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 29
c.slli x16, 20
fcvt.d.w f13, x15
csrrs x20, fflags, x0
li x11, 2415919049
c.lw x15, 0(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 12(x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -23
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x15, x19
fadd.s f16, f19, f13, rtz
csrrs x17, fflags, x0
fminm.s f20, f16, f16
csrrs x20, fflags, x0
fleq.s x17, f18, f19
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f20, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
xor x16, x17, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x19, x20, -1897
fleq.d x14, f17, f14
csrrs x13, fflags, x0
subw x14, x15, x14
slli x13, x14, 13
fli.d f14, 0.75
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.d x14, f16, rne
csrrs x13, fflags, x0
fmadd.d f16, f14, f17, f16, rup
csrrs x14, fflags, x0
fround.d f19, f14, rtz
csrrs x15, fflags, x0
sllw x14, x14, x18
fcvt.s.d f17, f15, rne
csrrs x16, fflags, x0
fence.i
fcvt.wu.s x14, f14, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvtmod.w.d x17, f20, rtz
csrrs x15, fflags, x0
li x10, 2415919058
lhu x16, 3(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x15, x16, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x19, x14, -1214
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
remu x14, x19, x17
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 9(x9)
csrrs x17, fflags, x0
fence.i
divuw x18, x19, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x18
sltiu x19, x19, -718
slli x13, x17, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x18, x14, x16
fsgnjn.d f19, f19, f19
csrrs x15, fflags, x0
fsgnjn.d f14, f17, f17
csrrs x17, fflags, x0
fence.i
li x2, 2415919038
c.ldsp x20, 16(sp)
fleq.d x19, f14, f13
csrrs x18, fflags, x0
fltq.d x18, f19, f19
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x13
divu x19, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli x16, x19, 26
fmin.d f13, f13, f15
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f19, f18, dyn
csrrs x20, fflags, x0
c.nop
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3462681922719213391 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1338486229938894484 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand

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