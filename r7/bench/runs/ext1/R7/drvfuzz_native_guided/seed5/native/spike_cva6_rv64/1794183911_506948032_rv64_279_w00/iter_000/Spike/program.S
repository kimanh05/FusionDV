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
li x13, 0x791b74d35c5195a
li x14, 0x5782c62e67fdb5f0
li x15, 0xfe16f0153999192e
li x16, 0x50acc79909a07354
li x17, 0x3bfabf001030674e
li x18, 0x779f0259eb00af4a
li x19, 0x6d8029b12c8b58df
li x20, 0xc0a4db4ee5b843e7
li x8, 0xd1615ddb1584beb1
fmv.d.x f13, x8
li x8, 0x5347cfa4ae4ba750
fmv.d.x f14, x8
li x8, 0x7ea0116273a76113
fmv.d.x f15, x8
li x8, 0xd3f54d632e6f0f1a
fmv.d.x f16, x8
li x8, 0x53b0a92230aa26cb
fmv.d.x f17, x8
li x8, 0xb37f4bfbf5f1055e
fmv.d.x f18, x8
li x8, 0x917fb410103c561
fmv.d.x f19, x8
li x8, 0xf55b8b075483b948
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1c7757a07461f9ca
sd x10, 0(x9)
li x10, 0x35725c17c3f59099
sd x10, 8(x9)
li x10, 0x76cf830b4e40b45f
sd x10, 16(x9)
li x10, 0xe6f82ee0e267b6d5
sd x10, 24(x9)
li x10, 0xa041d91fb3533746
sd x10, 32(x9)
li x10, 0xf99d02826410b93c
sd x10, 40(x9)
li x10, 0x592961e47a1e92c5
sd x10, 48(x9)
li x10, 0x6cccde84af4cad51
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f15, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, 921
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x18
li x2, 2415919041
c.lwsp x18, 8(sp)
fnmsub.d f14, f17, f14, f20, rdn
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x19, x19, x14
c.sub x15, x15
fsgnjn.s f13, f20, f16
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 28
li x12, 2415919052
sh x13, 0(x12)
fli.d f13, 2.0
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
mul x15, x17, x18
subw x16, x17, x20
remu x15, x17, x14
c.li x17, 18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x16, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x15, x14, x14
lui x17, 684032
xor x17, x17, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x13
fence.i
li x2, 2415919063
c.lwsp x13, 4(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f15, f19, f19, f19, dyn
csrrs x18, fflags, x0
fmaxm.s f19, f16, f15
csrrs x19, fflags, x0
li x12, 2415919057
sd x16, 16(x12)
fmin.s f19, f14, f13
csrrs x18, fflags, x0
fence.i
fence.i
fmax.d f13, f18, f15
csrrs x19, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 10(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5161399122349370934 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4461697840934825422 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
mulhsu x13, x15, x20
fmin.s f15, f18, f17
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4112026258 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3689674136 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x14
fmsub.d f13, f17, f15, f14, rtz
csrrs x14, fflags, x0
fdiv.s f18, f16, f16, dyn
csrrs x13, fflags, x0
sraiw x18, x18, 30
li x10, 2415919051
fsd f20, 8(x10)
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
fminm.s f14, f18, f14
csrrs x13, fflags, x0
fence.tso
li x11, 2415919045
lb x17, 8(x11)
fence.i
fmin.d f16, f14, f17
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x13
fminm.s f17, f17, f18
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x14, x13, 593
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -5908097419073211875
csrrw x20, dscratch0, x14
li x11, 2415919047
sd x14, 16(x11)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -14
fmaxm.d f15, f19, f15
csrrs x19, fflags, x0
fltq.d x15, f15, f15
csrrs x14, fflags, x0
fcvt.d.wu f13, x14
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fdiv.s f18, f20, f18, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x18
c.li x15, -31
fence.i
divuw x15, x20, x13
fmv.x.d x13, f20
csrrs x13, fflags, x0
fnmadd.s f13, f13, f14, f15, rup
csrrs x14, fflags, x0
fmv.x.d x16, f18
csrrs x14, fflags, x0
csrrci x14, mtval2, 8
li x8, 2415919041
c.ld x14, 0(x8)
xor x15, x18, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, rtz
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x15, 13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 4961592625373850949
csrrs x17, time, x20
div x19, x15, x17
fcvt.l.d x15, f19, rmm
csrrs x15, fflags, x0
fnmadd.s f19, f17, f19, f19, rdn
csrrs x13, fflags, x0
li x17, 4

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