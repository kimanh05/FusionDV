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
li x13, 0xddc7a27301fb79b2
li x14, 0x56933f3341e49f76
li x15, 0xfbe30158a8a38578
li x16, 0xe69d89bee97da9bb
li x17, 0x525af98a516aff08
li x18, 0xbfc5244c1c01d722
li x19, 0x1f5b3378be655e7c
li x20, 0x30507002bda2270e
li x8, 0xded7fb347f0e61f1
fmv.d.x f13, x8
li x8, 0xf053810b2634ea54
fmv.d.x f14, x8
li x8, 0x81d911cabf1d222b
fmv.d.x f15, x8
li x8, 0x3635af43fc58056b
fmv.d.x f16, x8
li x8, 0xc5900b3a2232767
fmv.d.x f17, x8
li x8, 0x7695a9567aa90a4f
fmv.d.x f18, x8
li x8, 0xb568f441397d0f27
fmv.d.x f19, x8
li x8, 0x9bc64b6404a79ebe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3985ada255976cee
sd x10, 0(x9)
li x10, 0x5f300f472b3292a2
sd x10, 8(x9)
li x10, 0xdd4dc49c5351a0cf
sd x10, 16(x9)
li x10, 0x35b14d1e1227c872
sd x10, 24(x9)
li x10, 0xc5f854e915d30546
sd x10, 32(x9)
li x10, 0xcf1826f12ec5e09
sd x10, 40(x9)
li x10, 0x89c7e923c93c5581
sd x10, 48(x9)
li x10, 0x4971c7ea4e252a46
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
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x17
c.nop
li x12, 2415919054
sd x19, 0(x12)
fmaxm.d f20, f19, f16
csrrs x17, fflags, x0
mul x15, x17, x17
divw x15, x19, x13
flt.s x13, f13, f15
csrrs x16, fflags, x0
remu x14, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x15, x13, x19
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 15(x12)
csrrs x19, fflags, x0
fltq.s x19, f19, f16
csrrs x16, fflags, x0
csrrsi x14, instret, 12
ori x17, x18, 37
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -857865835479509087 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6135296152504547946 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
slli x19, x13, 25
sltiu x17, x16, -908
fcvt.d.s f13, f19
csrrs x17, fflags, x0
c.sub x13, x14
fleq.d x13, f17, f18
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x20
c.add x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x14, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addiw x14, 7
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 3
fsgnjx.s f14, f17, f16
csrrs x20, fflags, x0
fsgnjn.d f16, f19, f15
csrrs x13, fflags, x0
fmax.d f18, f14, f13
csrrs x19, fflags, x0
fmsub.s f19, f15, f15, f19, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
srlw x18, x18, x16
fence.i
fence.i
c.li x15, -24
sraw x18, x13, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x20, x14
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 6(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x18, x19
li x13, 526463841282794777
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, mscratch, x13
csrrsi x19, fflags, 12
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -1590
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 12(x8)
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x15
fence.i
c.add x18, x13
and x14, x13, x20
feq.s x18, f18, f16
csrrs x14, fflags, x0
fence.i
c.addw x14, x13
c.sub x13, x15
fence.i
fsub.s f18, f19, f16, dyn
csrrs x15, fflags, x0
fence.i
fsgnjx.s f17, f15, f18
csrrs x17, fflags, x0
li x8, 2415919052
c.ld x15, 8(x8)
c.li x20, -7
fcvt.s.l f14, x19, rmm
csrrs x16, fflags, x0
li x9, 2415919046
c.ld x14, 8(x9)
fmaxm.s f19, f14, f18
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919052
lhu x16, 10(x11)
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
csrrwi x14, fflags, 30
fcvt.wu.s x20, f15, dyn
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x15, fflags, x0
c.lui x18, 0xf
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4779812381728954610 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x20, f14, f15
csrrs x18, fflags, x0
sraiw x18, x18, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
slt x14, x15, x14
fcvt.d.w f17, x17
csrrs x14, fflags, x0
fmin.d f18, f19, f14
csrrs x17, fflags, x0
li x12, 2415919063
c.lw x15, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.d.x f19, x18
csrrs x18, fflags, x0
sub x16, x20, x17
slti x17, x17, 1701
li x11, 2415919064
sb x14, 15(x11)
fcvt.d.l f17, x17, rtz
csrrs x16, fflags, x0
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
remu x19, x16, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x20, x17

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