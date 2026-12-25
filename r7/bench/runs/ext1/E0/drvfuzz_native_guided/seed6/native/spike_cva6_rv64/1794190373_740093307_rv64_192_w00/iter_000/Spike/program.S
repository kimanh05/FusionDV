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
li x13, 0xc4972628e49d5447
li x14, 0xc253cc50aa231d34
li x15, 0xd1975cdb8ba75f18
li x16, 0xb0cc94500ed72928
li x17, 0x3014bd4b6a49be0e
li x18, 0x806de47ea5b8e71
li x19, 0x416450ad23080ea1
li x20, 0xf402a3640cd43c16
li x8, 0xc80aa597514ee98e
fmv.d.x f13, x8
li x8, 0x927e3fb46d05412c
fmv.d.x f14, x8
li x8, 0x90bc4ccbc861085d
fmv.d.x f15, x8
li x8, 0x901fe60519cbe332
fmv.d.x f16, x8
li x8, 0xbfbf5073cf097625
fmv.d.x f17, x8
li x8, 0xe61202f836872168
fmv.d.x f18, x8
li x8, 0x90bfe5161e16d278
fmv.d.x f19, x8
li x8, 0x576ae9f03daa924b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6b2bed61ba65cab0
sd x10, 0(x9)
li x10, 0xf8d0646bb4da19a4
sd x10, 8(x9)
li x10, 0x2d54cbea8c54e144
sd x10, 16(x9)
li x10, 0x1b4bb990d8fe0aad
sd x10, 24(x9)
li x10, 0xb1b3fc910c904985
sd x10, 32(x9)
li x10, 0xfc8bad805b314fb5
sd x10, 40(x9)
li x10, 0x604374c8fbc9fe1a
sd x10, 48(x9)
li x10, 0xf714c4ea63b55402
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
fmaxm.d f17, f15, f13
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addw x15, x20, x14
fmv.d.x f20, x13
csrrs x19, fflags, x0
li x9, 2415919050
sd x15, 2(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x15, 1635
and x13, x13, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x16, x14
fcvt.l.d x19, f17, rup
csrrs x14, fflags, x0
fnmsub.d f13, f15, f13, f14, rup
csrrs x15, fflags, x0
c.nop
li x10, 2415919069
fld f15, 10(x10)
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 8(x12)
csrrs x13, fflags, x0
fli.s f20, 0.25
csrrs x15, fflags, x0
fence.i
fminm.s f18, f15, f15
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f15, 0x1.0p-4
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 10
c.or x15, x13
mulhu x18, x20, x15
fmul.s f20, f19, f14, rdn
csrrs x18, fflags, x0
fence.i
li x12, 2415919055
ld x19, 3(x12)
fmaxm.d f17, f20, f14
csrrs x16, fflags, x0
li x9, 2415919055
c.lw x13, 4(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 4
fmv.x.w x17, f15
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x19
li x2, 2415919040
c.swsp x19, 12(sp)
fcvt.d.l f17, x15, rmm
csrrs x20, fflags, x0
fence.i
fcvt.lu.d x15, f16, rup
csrrs x17, fflags, x0
c.nop
li x12, 2415919057
c.lw x14, 16(x12)
remw x20, x14, x14
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x17
c.lui x20, 0xd
divw x14, x15, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x17, 32
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, -29
fnmsub.s f14, f18, f20, f18, dyn
csrrs x13, fflags, x0
c.nop
fsgnjn.d f14, f13, f13
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x15, x14
remw x17, x18, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x19, x19, 617
fsqrt.s f13, f19, dyn
csrrs x17, fflags, x0
fmadd.d f17, f13, f20, f19, dyn
csrrs x14, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 21
li x11, 2415919035
sh x15, 0(x11)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x20
divw x17, x17, x14
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x20, -1772
fmax.s f18, f17, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
srlw x14, x17, x20
fnmsub.s f14, f18, f18, f16, dyn
csrrs x16, fflags, x0
remu x20, x19, x16
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x17
fmax.d f16, f13, f14
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 45
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5591173597273238931 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6241594580630899833 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x19, fflags, x0
feq.d x14, f20, f20
csrrs x14, fflags, x0
li x12, 2415919070
c.lw x15, 16(x12)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x18
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x18, x18
fence.i
fsgnjn.s f17, f15, f14
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
fmsub.s f20, f15, f14, f15, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x13, dcsr, 24
fadd.d f20, f16, f17, rne
csrrs x17, fflags, x0
fadd.d f20, f14, f16, dyn
csrrs x19, fflags, x0
xor x17, x17, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
xor x14, x20, x18
li x2, 2415919067
c.ldsp x17, 8(sp)
fcvtmod.w.d x14, f20, rtz
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 1(x8)
fcvt.s.wu f15, x15, rup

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