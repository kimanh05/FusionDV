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
li x13, 0xacd28e06798400c5
li x14, 0x240b332319b4deec
li x15, 0xff50e4913ec932d5
li x16, 0x4e8a9dc8799740b7
li x17, 0x79d5e758c7428f77
li x18, 0x3498c29319aec1bb
li x19, 0x7465f80adb963d43
li x20, 0xd2c12a4fa0df11cd
li x8, 0xbf1d37f1913651ce
fmv.d.x f13, x8
li x8, 0x750c8a28ea58d124
fmv.d.x f14, x8
li x8, 0x815f6fd45fb278d1
fmv.d.x f15, x8
li x8, 0x5cd124c2838fc4d4
fmv.d.x f16, x8
li x8, 0x1fbb44e4dacabe49
fmv.d.x f17, x8
li x8, 0x7c2b3287bad20fa9
fmv.d.x f18, x8
li x8, 0x62f58aafb8fc2aa2
fmv.d.x f19, x8
li x8, 0x79f0201d28f25c41
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xae2629a3c022a72
sd x10, 0(x9)
li x10, 0xc3cfe73ac32e8f49
sd x10, 8(x9)
li x10, 0x14f1c5d1bb05a733
sd x10, 16(x9)
li x10, 0x408f478796324ede
sd x10, 24(x9)
li x10, 0x90a43aca5c9608dd
sd x10, 32(x9)
li x10, 0x1605b7206c8f22ac
sd x10, 40(x9)
li x10, 0x81c3f0211b6ec89a
sd x10, 48(x9)
li x10, 0xabe25c20d7742c8d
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
fcvt.l.s x14, f15, dyn
csrrs x17, fflags, x0
fcvt.d.s f13, f16
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x13, fflags, x0
csrrwi x17, frm, 16
fence.i
li x15, 0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, fflags, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 48
fminm.d f15, f16, f20
csrrs x15, fflags, x0
mulhsu x18, x17, x19
slliw x14, x17, 29
fnmadd.d f20, f16, f14, f14, dyn
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x13
divu x16, x20, x20
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x15, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1081087911 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1673841530 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x13, -25
sraw x17, x15, x15
sra x19, x13, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x13, dpc, 5
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x17, 0xffffc
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x10, 2415919037
c.sw x14, 4(x10)
flt.d x19, f17, f18
csrrs x13, fflags, x0
fence io, orw
fnmadd.s f18, f13, f13, f17, rne
csrrs x19, fflags, x0
fmaxm.s f20, f17, f20
csrrs x17, fflags, x0
fence.i
fmsub.s f17, f18, f19, f18, rne
csrrs x14, fflags, x0
fence.i
fcvt.s.w f20, x17, rne
csrrs x17, fflags, x0
c.subw x13, x13
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 4(x11)
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x18, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
flt.s x20, f16, f17
csrrs x13, fflags, x0
c.addw x14, x15
mulhsu x16, x17, x16
slti x18, x17, -652
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x18
fmadd.d f20, f18, f18, f13, rtz
csrrs x18, fflags, x0
c.slli x19, 43
li x11, 2415919066
sd x17, 14(x11)
csrrci x16, mtval2, 27
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x13, x16
li x9, 2415919036
flw f16, 16(x9)
csrrs x14, fflags, x0
remw x14, x14, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x19
fence.i
divu x14, x17, x13
csrrci x17, cycle, 0
li x9, 2415919036
c.ld x15, 16(x9)
fence.i
fcvt.w.s x13, f13, rmm
csrrs x19, fflags, x0
fcvt.d.l f16, x16, dyn
csrrs x20, fflags, x0
remw x17, x20, x13
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 11(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
fsgnjn.s f14, f14, f14
csrrs x17, fflags, x0
c.subw x13, x15
fmsub.s f19, f17, f18, f13, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x18, 19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fltq.s x18, f17, f19
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x15
c.lui x13, 0xfffe8
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, rmm
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x15
fmsub.s f13, f18, f18, f20, dyn
csrrs x15, fflags, x0
c.andi x15, -7
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919047
fsd f15, 11(x10)
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 5
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
fence.i
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 13(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, rne # Post data-sensitive cleanup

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