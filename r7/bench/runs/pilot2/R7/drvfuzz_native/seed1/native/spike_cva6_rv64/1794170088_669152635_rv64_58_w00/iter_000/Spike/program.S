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
li x13, 0xf663ec99e368d91d
li x14, 0x6d976ddf794a6b86
li x15, 0xb1a4dc72f9f4dc37
li x16, 0xac340522383d091b
li x17, 0x76c46f68c7b4b8cd
li x18, 0x5a3363f655e3ade9
li x19, 0xe6fcbb30c04bcfd1
li x20, 0x1f04e2ba501229be
li x8, 0x8f58e8a7a4dd078e
fmv.d.x f13, x8
li x8, 0x17f821769b9f0c6
fmv.d.x f14, x8
li x8, 0x546dd7be02c1132e
fmv.d.x f15, x8
li x8, 0x14fc9739e0f333dd
fmv.d.x f16, x8
li x8, 0x2d0b450350e76c50
fmv.d.x f17, x8
li x8, 0xa9b72a74bb027cf9
fmv.d.x f18, x8
li x8, 0xdc7e2d881bf5a75
fmv.d.x f19, x8
li x8, 0x1576c9717feb35d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7d2d289f5e3bf925
sd x10, 0(x9)
li x10, 0x6ba9b9e470d18569
sd x10, 8(x9)
li x10, 0x9e7e1db3b54ba7b4
sd x10, 16(x9)
li x10, 0xe073fa20c30594c6
sd x10, 24(x9)
li x10, 0x13495a418ec7a533
sd x10, 32(x9)
li x10, 0xfe1b4d090cef5437
sd x10, 40(x9)
li x10, 0x732224c3236a6de5
sd x10, 48(x9)
li x10, 0x80f7c4ee2b49d1ce
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x13, -35
fence o, or
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.addiw x16, 0
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x13, x15, -1872
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 1343
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 16(x11)
fence.i
csrrsi x13, mtval2, 25
divu x15, x19, x18
mulhsu x18, x15, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x13, 1107496080
csrrw x17, dcsr, x13
c.ebreak
fmsub.d f19, f19, f15, f19, rne
csrrs x17, fflags, x0
fsgnj.s f14, f13, f14
csrrs x15, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x20
li x10, 2415919053
flw f16, 6(x10)
csrrs x19, fflags, x0
li x2, 2415919038
c.sdsp x15, 0(sp)
fsgnjn.d f20, f19, f18
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 1(x10)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x20
li x2, 2415919046
c.ldsp x19, 0(sp)
divw x16, x17, x19
li x11, 2415919034
sb x20, 4(x11)
feq.d x15, f15, f14
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x15, 6389237722610172592
csrrc x15, dpc, x15
fsgnj.d f18, f13, f13
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f17, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3993718255 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3247183608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 13(x9)
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, rdn
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x17, fflags, x0
slli x13, x16, 6
li x2, 2415919065
c.ldsp x17, 16(sp)
mulhsu x19, x19, x20
fence.i
c.ebreak
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmsub.d f14, f19, f19, f15, rmm
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 1(x11)
fcvtmod.w.d x17, f15, rtz
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 16(x9)
xor x17, x17, x16
fround.d f19, f20, rup
csrrs x19, fflags, x0
li x15, 2451372005312097232
csrrs x14, dpc, x15
sub x14, x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrwi x14, instret, 4
li x12, 2415919057
c.sd x14, 8(x12)
fminm.d f20, f15, f18
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x20, x17
fcvt.s.wu f16, x15, rup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
srli x14, x18, 41
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
fclass.s x18, f16
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x11, 2415919063
c.lw x13, 16(x11)
fcvt.s.lu f20, x14, dyn
csrrs x13, fflags, x0
sllw x14, x19, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 53
fltq.d x15, f17, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f20, f16, f17, f15, rup
csrrs x16, fflags, x0
remw x13, x17, x18
mul x18, x20, x16
fcvt.w.d x18, f15, dyn
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x15, fflags, x0
mulh x17, x14, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 8(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rup
csrrs x18, fflags, x0
fnmsub.d f13, f19, f13, f17, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x13, x15
fnmadd.s f13, f17, f18, f18, rne
csrrs x13, fflags, x0
fmsub.d f14, f16, f16, f16, dyn
csrrs x17, fflags, x0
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