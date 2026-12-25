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
li x13, 0x73fe7de2311faa1d
li x14, 0x6c60ee143f9e0058
li x15, 0x42ea0a76c3df31e9
li x16, 0x730dcc5e44908e8
li x17, 0x879bf2a313104b99
li x18, 0x35f44ab2fbdade50
li x19, 0x3fd47b24f9c106d0
li x20, 0xb4a19a167228f677
li x8, 0x21d968e644838189
fmv.d.x f13, x8
li x8, 0x769f5592cabc0c8e
fmv.d.x f14, x8
li x8, 0x9132794c56841aa9
fmv.d.x f15, x8
li x8, 0xcf817fbc0d358f51
fmv.d.x f16, x8
li x8, 0x8e29303ff4e170b8
fmv.d.x f17, x8
li x8, 0xb6c30410d4f6e407
fmv.d.x f18, x8
li x8, 0x55682b8a5876885d
fmv.d.x f19, x8
li x8, 0xaf2ba2b7bc730c4d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x77ba9173bd014dc5
sd x10, 0(x9)
li x10, 0xa5d618c2a1da3bf0
sd x10, 8(x9)
li x10, 0x7fce5f29577ef0ba
sd x10, 16(x9)
li x10, 0x9c7f875516a570c5
sd x10, 24(x9)
li x10, 0x86b4a7da09851ffb
sd x10, 32(x9)
li x10, 0x22002a4b119dae16
sd x10, 40(x9)
li x10, 0x8d2bdfeb52f56f92
sd x10, 48(x9)
li x10, 0x62bd73c50c2f8de5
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
c.addiw x18, 10
fleq.d x19, f18, f19
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, rmm
csrrs x14, fflags, x0
c.subw x14, x13
li x16, -9223372036854775801
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, mcause, x16
sub x14, x17, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x13, fflags, x0
flt.d x20, f15, f17
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f18, x15, rtz
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x17, x16
ori x18, x13, -1206
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
c.li x19, 2
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 5(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x17
fsqrt.s f20, f17, rmm
csrrs x15, fflags, x0
li x2, 2415919034
c.ldsp x14, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f16, f17, f17, dyn
csrrs x17, fflags, x0
fence.i
fence.i
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x19
fminm.d f19, f16, f16
csrrs x15, fflags, x0
fence orw, r
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f16, f17, f19
csrrs x14, fflags, x0
fli.s f15, min
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fsgnjx.s f17, f20, f13
csrrs x19, fflags, x0
li x15, -3119703083490701902
csrrw x16, time, x15
fmv.x.d x16, f15
csrrs x14, fflags, x0
fcvt.d.l f16, x14, rdn
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 8(x10)
c.li x18, 9
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x14
froundnx.s f13, f13, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fsqrt.d f16, f17, rtz
csrrs x14, fflags, x0
fence.i
sraiw x13, x15, 25
c.slli x18, 35
fcvt.d.wu f19, x19
csrrs x20, fflags, x0
fmax.d f14, f16, f13
csrrs x14, fflags, x0
ori x18, x16, 1467
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fminm.s f17, f16, f13
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, dyn
csrrs x19, fflags, x0
fcvtmod.w.d x15, f15, rtz
csrrs x15, fflags, x0
srlw x20, x15, x14
c.mv x19, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x19
froundnx.s f17, f16, rmm
csrrs x14, fflags, x0
or x13, x18, x14
remw x20, x15, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x15, x14, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
fdiv.d f14, f14, f14, rtz
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x19
divuw x17, x18, x13
c.add x13, x16
mul x13, x14, x20
c.li x13, -32
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x18, 778
addiw x18, x13, -282
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 299773851 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 272981794 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
add x15, x16, x18
fmadd.d f16, f18, f15, f16, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3522001734 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 17437342 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srli x15, x19, 25
divw x17, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f17, f19, f13
csrrs x15, fflags, x0
slti x16, x16, -1321
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x18
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 2(x11)
csrrs x16, fflags, x0
fminm.d f19, f18, f13
csrrs x14, fflags, x0
fence.i
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x16
fcvt.w.s x16, f15, dyn
csrrs x16, fflags, x0
fence.i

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