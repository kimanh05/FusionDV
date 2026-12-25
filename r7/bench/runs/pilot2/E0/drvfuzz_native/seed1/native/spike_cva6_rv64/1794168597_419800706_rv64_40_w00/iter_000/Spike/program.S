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
li x13, 0x3362abeba1ae2ab0
li x14, 0xe213afb099736070
li x15, 0x5bb4b2b76bac1bf3
li x16, 0xcc9acd202b5d098a
li x17, 0xb58abd46cc44c799
li x18, 0x3839d8c9962d1c75
li x19, 0xa9bd0b2955c68fae
li x20, 0x9c6b72e66244bffd
li x8, 0x7a080e1a7c8946f
fmv.d.x f13, x8
li x8, 0xd33d26c5d5f188d
fmv.d.x f14, x8
li x8, 0x230b92b97cbbd9e4
fmv.d.x f15, x8
li x8, 0xf4477319fdebbaed
fmv.d.x f16, x8
li x8, 0xceb065018746ce38
fmv.d.x f17, x8
li x8, 0x60791f22ff710b1e
fmv.d.x f18, x8
li x8, 0x96ab8ec539354744
fmv.d.x f19, x8
li x8, 0xb8f041febe803f65
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4dfa0bf5361dc169
sd x10, 0(x9)
li x10, 0xee12b1260b2fae00
sd x10, 8(x9)
li x10, 0xf1304438b2e5934
sd x10, 16(x9)
li x10, 0x7284b79787f81edd
sd x10, 24(x9)
li x10, 0x617b290becf0c3ab
sd x10, 32(x9)
li x10, 0xe613e9f2673e75ac
sd x10, 40(x9)
li x10, 0x17a71c02edfc2c6d
sd x10, 48(x9)
li x10, 0x390cbe6ea509aaa2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.lu.d x18, f19, rne
csrrs x15, fflags, x0
li x15, 1073813952
csrrw x15, dcsr, x15
xori x14, x17, -525
fence.i
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x19
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 16(x8)
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x13, fflags, x0
li x9, 2415919072
sh x18, 7(x9)
fmadd.s f15, f16, f19, f15, dyn
csrrs x15, fflags, x0
fence.i
c.li x20, 26
c.mv x15, x16
li x11, 2415919049
c.sd x15, 8(x11)
li x9, 2415919036
fsw f13, 8(x9)
csrrs x16, fflags, x0
div x17, x16, x19
li x9, 2415919058
c.ld x14, 8(x9)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 7(x9)
fminm.s f15, f15, f14
csrrs x17, fflags, x0
fence.i
fle.s x19, f15, f16
csrrs x19, fflags, x0
c.srli x15, 25
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fmaxm.s f16, f15, f18
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x19
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4011160296 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 217741903 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f14, 0x1.0p-7
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x18
fnmsub.s f13, f20, f16, f15, dyn
csrrs x20, fflags, x0
fnmadd.s f13, f13, f13, f17, rdn
csrrs x19, fflags, x0
c.and x13, x15
li x14, -2919103171685057675
csrrw x17, mscratch, x14
addw x16, x16, x16
fmax.d f16, f19, f19
csrrs x15, fflags, x0
fence.i
fence.i
fcvt.lu.s x20, f13, rmm
csrrs x18, fflags, x0
c.lui x16, 0xffff3
fnmadd.s f13, f16, f17, f19, rtz
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 20
mulhsu x15, x18, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
fminm.s f17, f14, f16
csrrs x16, fflags, x0
fli.d f13, 0.25
csrrs x19, fflags, x0
fltq.d x15, f14, f14
csrrs x15, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
remw x18, x15, x19
fence.i
c.and x13, x13
fle.d x20, f13, f18
csrrs x16, fflags, x0
div x19, x16, x18
flt.s x14, f15, f14
csrrs x17, fflags, x0
fclass.s x20, f20
csrrs x16, fflags, x0
li x15, 8618321109093089237
csrrw x17, dscratch1, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x14, mcause, 28
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x18
fmv.x.w x17, f19
csrrs x19, fflags, x0
c.xor x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x17, x18, x14
li x8, 2415919072
lh x17, 11(x8)
fsgnj.s f16, f20, f17
csrrs x13, fflags, x0
fsgnjx.d f15, f15, f15
csrrs x15, fflags, x0
li x12, 2415919033
lb x15, 0(x12)
fence.tso
fcvt.l.s x17, f13, dyn
csrrs x18, fflags, x0
fmv.d.x f13, x20
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x10)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x20, x18
fence iorw, orw
fmul.d f14, f15, f19, rmm
csrrs x14, fflags, x0
fsqrt.d f14, f15, rtz
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
c.slli x18, 32
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fsgnjn.d f17, f15, f13
csrrs x14, fflags, x0
fli.d f18, nan
csrrs x14, fflags, x0
fence.i
xor x20, x14, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x14
c.li x18, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x14, -556
fence.i
fcvt.s.l f19, x18, dyn
csrrs x19, fflags, x0
fsqrt.d f16, f18, dyn
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 23
div x19, x16, x16
fdiv.d f18, f15, f17, dyn
csrrs x14, fflags, x0
fmv.x.d x20, f18
csrrs x14, fflags, x0
fmsub.s f13, f18, f19, f19, rne
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x15, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x13, x14, x17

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