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
li x13, 0x17d1d60fef532d14
li x14, 0x8d4ba3defcff1166
li x15, 0x9341122c75d198ea
li x16, 0x73076a946604a9a5
li x17, 0x9a1c8cce9d2e2e0c
li x18, 0xfc2e24829488134c
li x19, 0x4af49ea357e3a26e
li x20, 0x38258723458cd7f3
li x8, 0xdf43132f68b464be
fmv.d.x f13, x8
li x8, 0xb993270d49479285
fmv.d.x f14, x8
li x8, 0x445a444298490030
fmv.d.x f15, x8
li x8, 0x9ed56008232120a7
fmv.d.x f16, x8
li x8, 0x813f968c9054c313
fmv.d.x f17, x8
li x8, 0xb97be89b04406930
fmv.d.x f18, x8
li x8, 0xf946180b37a0766b
fmv.d.x f19, x8
li x8, 0x2ed9e7a51341f15c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xff63276c68062351
sd x10, 0(x9)
li x10, 0xc93858c944ca081c
sd x10, 8(x9)
li x10, 0xf274aa33eed9539
sd x10, 16(x9)
li x10, 0x31d7b1424cbeca3
sd x10, 24(x9)
li x10, 0x8b71b322b55b25ef
sd x10, 32(x9)
li x10, 0x2db0725df1f30b4f
sd x10, 40(x9)
li x10, 0x6636acef598448bb
sd x10, 48(x9)
li x10, 0xb62ac95603b1c1a8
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
li x13, 6831101258040127396
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x16, time, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 47
fence.i
sll x15, x15, x20
fcvt.s.wu f17, x14, dyn
csrrs x18, fflags, x0
c.add x20, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x20, -1740
fclass.d x14, f20
csrrs x16, fflags, x0
flt.s x13, f16, f17
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x16
li x2, 2415919052
c.swsp x20, 0(sp)
csrrci x19, frm, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rtz
csrrs x19, fflags, x0
fleq.d x16, f17, f15
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919063
c.sdsp x15, 0(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 2
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
fmv.x.d x18, f14
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 307745360196709944 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 321678631304494649 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919058
sh x15, 2(x8)
fnmsub.s f16, f16, f14, f17, dyn
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x14
li x10, 2415919069
flw f20, 1(x10)
csrrs x14, fflags, x0
srai x16, x19, 46
divw x18, x14, x14
fmadd.s f19, f17, f14, f15, dyn
csrrs x16, fflags, x0
fence.i
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 5(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2178244946 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1489324266 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x14, x13
fcvtmod.w.d x18, f13, rtz
csrrs x13, fflags, x0
froundnx.d f20, f17, rup
csrrs x18, fflags, x0
fnmadd.s f16, f14, f19, f17, dyn
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x18, x14, x16
fence.i
fence rw, ow
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 16(x9)
csrrs x17, fflags, x0
c.srai x15, 47
srli x13, x16, 57
li x20, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulh x14, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x15, x18
c.andi x14, -12
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x15
c.ebreak
fence.i
fence.i
csrrsi x20, dscratch0, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3915233230 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addiw x14, 23
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x9)
li x14, 83
csrrc x18, fcsr, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rtz
csrrs x18, fflags, x0
fcvt.w.d x20, f16, rne
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 5(x10)
csrrs x15, fflags, x0
c.nop
fcvt.w.d x16, f20, rup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x16, 24
lui x13, 978944
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x19
remw x20, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rtz
csrrs x14, fflags, x0
li x8, 2415919035
c.ld x14, 0(x8)
divuw x20, x20, x17
fcvt.s.d f13, f19, rtz
csrrs x16, fflags, x0
remu x16, x18, x14
fdiv.s f13, f15, f19, rmm
csrrs x15, fflags, x0
fnmadd.s f15, f20, f19, f17, dyn
csrrs x17, fflags, x0
li x15, 21
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x13, fcsr, x15
c.mv x20, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x17, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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