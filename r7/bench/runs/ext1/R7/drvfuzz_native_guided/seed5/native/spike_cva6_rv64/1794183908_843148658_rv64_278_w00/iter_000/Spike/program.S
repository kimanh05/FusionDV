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
li x13, 0x67e0da6659611636
li x14, 0x16230facbff40a59
li x15, 0x8b877ad124880a3c
li x16, 0xc909051c505c2587
li x17, 0x5e7da4b44031397f
li x18, 0x1fea7d43bfb75a97
li x19, 0xb343963c6a7f44e
li x20, 0x759823db431f4164
li x8, 0x96ae671f74219d09
fmv.d.x f13, x8
li x8, 0x79be25cb65acf6a
fmv.d.x f14, x8
li x8, 0xa921cb7cb45ae505
fmv.d.x f15, x8
li x8, 0x219fa217c26dda41
fmv.d.x f16, x8
li x8, 0x7886a16207d0b8a6
fmv.d.x f17, x8
li x8, 0x7616671a1c25d400
fmv.d.x f18, x8
li x8, 0xf86cf7189978018c
fmv.d.x f19, x8
li x8, 0x75e2bf2fa7fce91c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x854695e9a566de65
sd x10, 0(x9)
li x10, 0x6df07f93bd1fa955
sd x10, 8(x9)
li x10, 0x70421da19aaf4249
sd x10, 16(x9)
li x10, 0x17d627e3420dcfc9
sd x10, 24(x9)
li x10, 0x4075c29e9ad01590
sd x10, 32(x9)
li x10, 0xbec91b48266e0b20
sd x10, 40(x9)
li x10, 0xe9104f875a58ffef
sd x10, 48(x9)
li x10, 0x23b205fc3e9d11f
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
fminm.d f13, f16, f18
csrrs x19, fflags, x0
fnmadd.s f16, f20, f20, f20, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x15, 62
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 21
fence.i
fence irw, orw
fence.i
c.addi x19, -8
csrrci x16, frm, 7
fcvt.wu.s x16, f16, dyn
csrrs x18, fflags, x0
sraw x14, x18, x17
fence.i
li x2, 2415919071
c.sdsp x16, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmin.s f20, f16, f18
csrrs x16, fflags, x0
csrrci x17, mtval2, 12
ori x15, x14, 828
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x15, 1133
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x16, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x19, x13
mulhsu x15, x17, x19
c.addw x13, x14
li x8, 2415919066
fsw f16, 14(x8)
csrrs x15, fflags, x0
fli.s f15, 0x1.0p-4
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x19
fcvt.l.d x18, f20, rne
csrrs x16, fflags, x0
andi x16, x19, 1864
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x17
flt.d x17, f14, f15
csrrs x16, fflags, x0
fence.i
fmsub.s f18, f13, f16, f16, dyn
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x18, f19, f17
csrrs x20, fflags, x0
fsub.d f19, f13, f20, rtz
csrrs x19, fflags, x0
c.andi x14, -30
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, dyn
csrrs x18, fflags, x0
mulw x15, x17, x15
li x20, -1524185476255052735
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, dscratch1, x20
mulh x19, x20, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x18, x18, x17
li x10, 2415919033
c.ld x14, 16(x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x17, x20, -198
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x17
fltq.s x19, f17, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x13, x19, x20
divuw x20, x17, x18
fence.i
mulhsu x15, x17, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x13, f16, f16
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -107497908777359139 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919064
ld x14, 9(x9)
lui x19, 344064
remw x20, x20, x17
li x19, -5625991758608494603
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch0, x19
fmax.s f19, f15, f17
csrrs x13, fflags, x0
fle.s x17, f13, f13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvtmod.w.d x13, f16, rtz
csrrs x20, fflags, x0
li x8, 2415919044
lw x18, 10(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f14, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x15, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, dyn
csrrs x18, fflags, x0
li x8, 2415919065
sd x17, 5(x8)
li x8, 2415919054
lhu x15, 9(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x13, x15
fround.d f20, f16, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x15, x18, x17
fclass.s x18, f16
csrrs x17, fflags, x0
fminm.d f20, f13, f13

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