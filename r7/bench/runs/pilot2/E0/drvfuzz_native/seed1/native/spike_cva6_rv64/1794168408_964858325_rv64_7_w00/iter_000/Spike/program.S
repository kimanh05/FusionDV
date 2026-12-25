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
li x13, 0x1de8b3b415a70bb7
li x14, 0x93a162284978a1b7
li x15, 0xac50e8d31060be99
li x16, 0xc7180eee2135f132
li x17, 0x906acb49a2afe755
li x18, 0x3349da765966171d
li x19, 0x76aa2bbc861fe0d0
li x20, 0xdb2ab9a1a3c2d6e0
li x8, 0xae9715778e14ea7c
fmv.d.x f13, x8
li x8, 0xb8456a15683c3726
fmv.d.x f14, x8
li x8, 0xf0c6dc73a810328a
fmv.d.x f15, x8
li x8, 0xc96f0783ed0a8c1b
fmv.d.x f16, x8
li x8, 0x4e148b675b48c8dc
fmv.d.x f17, x8
li x8, 0x951d6ee4b6f62af
fmv.d.x f18, x8
li x8, 0x2528eee893c44693
fmv.d.x f19, x8
li x8, 0x64c3d3fa979a49ab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd744e7cccbf4deb6
sd x10, 0(x9)
li x10, 0x641938cad53fa14a
sd x10, 8(x9)
li x10, 0xe14003980713d3a2
sd x10, 16(x9)
li x10, 0x5f67a507269ce7c
sd x10, 24(x9)
li x10, 0xe4bee90fe705fd1c
sd x10, 32(x9)
li x10, 0x9ce24443ce6a5aee
sd x10, 40(x9)
li x10, 0x36d05838faf29b04
sd x10, 48(x9)
li x10, 0xe1cba428c58b5485
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.li x20, -18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x15, x14
fence.i
c.srli x14, 36
divw x16, x15, x18
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 2(x9)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x20, x14
remuw x14, x20, x18
fleq.s x14, f16, f17
csrrs x18, fflags, x0
fmadd.s f19, f15, f17, f17, rne
csrrs x15, fflags, x0
fsub.d f14, f15, f19, dyn
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, dyn
csrrs x18, fflags, x0
fcvt.s.l f15, x16, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f18, x18
csrrs x17, fflags, x0
remu x20, x20, x18
li x2, 2415919052
c.lwsp x17, 12(sp)
fclass.d x13, f18
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.s f18, f15, rup
csrrs x13, fflags, x0
fle.d x20, f17, f15
csrrs x18, fflags, x0
li x12, 2415919035
c.sw x15, 4(x12)
c.lui x17, 0xfffe4
fmul.s f20, f14, f13, dyn
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f15, f15, f20
csrrs x20, fflags, x0
fmv.x.d x16, f13
csrrs x16, fflags, x0
li x19, 8199178172602278251
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, dscratch0, x19
rem x17, x18, x19
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 12(x11)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 13(x12)
remuw x18, x18, x18
c.subw x13, x14
csrrsi x17, mtval2, 19
feq.s x15, f13, f15
csrrs x17, fflags, x0
c.slli x19, 21
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
fence.i
c.ebreak
fmax.s f17, f17, f17
csrrs x13, fflags, x0
fmin.d f13, f18, f15
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 7(x10)
mulhu x17, x20, x19
fence.i
fsgnjx.d f13, f17, f18
csrrs x17, fflags, x0
sll x19, x20, x20
fence.i
fmadd.d f14, f13, f13, f14, rtz
csrrs x19, fflags, x0
rem x16, x13, x20
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f20, f13, f15
csrrs x17, fflags, x0
fnmsub.s f20, f18, f19, f19, rup
csrrs x14, fflags, x0
li x10, 2415919046
ld x16, 6(x10)
fsgnj.d f17, f16, f13
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x15, 56
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
fmv.x.d x16, f19
csrrs x15, fflags, x0
li x8, 2415919048
fld f16, 1(x8)
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x9)
mulhu x14, x13, x17
fence.i
or x16, x18, x16
fcvt.lu.d x15, f18, rdn
csrrs x16, fflags, x0
li x2, 2415919047
c.sdsp x13, 0(sp)
li x9, 2415919037
c.sd x13, 16(x9)
fcvt.s.l f13, x18, dyn
csrrs x18, fflags, x0
c.addi x13, 23
and x19, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f20, f15, f15, f13, dyn
csrrs x20, fflags, x0
fsgnjn.d f15, f16, f17
csrrs x16, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x15, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f16, f20, f19, f18, rup
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
fence.i
mulh x13, x18, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
fmax.d f17, f15, f15
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1730378801 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1550296361 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x14, 0xfffe7
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x13, x17, 1039
fmv.x.d x13, f19
csrrs x19, fflags, x0
li x8, 2415919039
lwu x20, 10(x8)
csrrwi x18, mtval, 23
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 14(x11)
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