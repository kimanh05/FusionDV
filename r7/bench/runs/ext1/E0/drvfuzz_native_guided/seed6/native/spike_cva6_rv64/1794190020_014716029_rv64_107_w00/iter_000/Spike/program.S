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
li x13, 0xb6acea0db470f19d
li x14, 0xe2163cfd46647b18
li x15, 0x4601932b291b45df
li x16, 0xe28c7b762b5f0899
li x17, 0x92ae44e7f741674a
li x18, 0xdc9b50901fae772a
li x19, 0x6a4a789901291c6c
li x20, 0x7256ac1439467ffd
li x8, 0xab4693cc1c6acd1e
fmv.d.x f13, x8
li x8, 0x33183d27d140acb
fmv.d.x f14, x8
li x8, 0x5df608ef8b7b1c98
fmv.d.x f15, x8
li x8, 0x9c8bc50eea50550c
fmv.d.x f16, x8
li x8, 0xba5ea80871254b4c
fmv.d.x f17, x8
li x8, 0x6d1c0bf0255b774e
fmv.d.x f18, x8
li x8, 0xadf6c94933d90aa5
fmv.d.x f19, x8
li x8, 0xbde1fb72c049d08
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1376209f0be5b440
sd x10, 0(x9)
li x10, 0x8ae417e9d92088cf
sd x10, 8(x9)
li x10, 0xc1346a6c213ba5a1
sd x10, 16(x9)
li x10, 0xddd6d289cf081be6
sd x10, 24(x9)
li x10, 0x606bb97c58febe3
sd x10, 32(x9)
li x10, 0xda9374342340b269
sd x10, 40(x9)
li x10, 0x5c25991f4a50a4ae
sd x10, 48(x9)
li x10, 0xf679f36c4f44eee0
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
c.and x13, x15
li x8, 2415919035
fsd f15, 4(x8)
csrrs x19, fflags, x0
fence.i
fsub.d f17, f13, f13, rup
csrrs x20, fflags, x0
feq.s x13, f16, f15
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2415919052
c.lw x15, 4(x8)
remu x17, x18, x15
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x14
fence.i
fmax.d f14, f19, f20
csrrs x17, fflags, x0
fmadd.s f17, f13, f18, f20, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x14, x19
c.li x17, 8
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x16, -1680
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x18, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919062
c.sd x14, 8(x8)
fmaxm.s f18, f15, f20
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
fcvt.d.s f18, f20
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f19, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x13, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3372898767 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2331322147 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x15, x18
csrrci x13, mtval2, 23
fence.i
fence.i
andi x18, x18, -950
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, dyn
csrrs x13, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x11)
li x11, 2415919068
c.ld x14, 16(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x15
fence.i
fmsub.d f18, f17, f16, f16, rne
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f13, x15, dyn
csrrs x19, fflags, x0
flt.s x18, f14, f16
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f14, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
add x19, x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3664521411386263029 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -510044729839676967 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 16(x9)
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x19
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
ori x18, x19, 124
li x18, -4447186921994851083
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x15, cycle, x18
fsqrt.s f19, f16, rup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x13, x13
fround.d f16, f14, dyn
csrrs x15, fflags, x0
fle.d x18, f20, f13
csrrs x13, fflags, x0
fcvt.s.w f15, x15, dyn
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
add x20, x13, x18
li x13, 1108021840
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, dcsr, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.d f20, f18, rmm
csrrs x20, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
c.sub x13, x15
fence.i
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 6(x10)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x15, x18, -784
lui x14, 237568
fmul.d f18, f19, f19, rup
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x11)
fnmsub.d f18, f20, f18, f13, dyn
csrrs x18, fflags, x0
fcvt.s.l f20, x17, dyn
csrrs x16, fflags, x0
fcvtmod.w.d x13, f14, rtz
csrrs x15, fflags, x0
c.and x15, x14
c.xor x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence.i
fle.s x14, f16, f16
csrrs x18, fflags, x0
fleq.s x15, f15, f17
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x15
rem x18, x19, x13
divw x16, x16, x13
fmin.d f20, f19, f19
csrrs x18, fflags, x0
fli.d f18, min
csrrs x15, fflags, x0
li x8, 2415919059
lb x13, 11(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
srai x15, x20, 57
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 11(x10)
fclass.s x15, f19
csrrs x20, fflags, x0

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