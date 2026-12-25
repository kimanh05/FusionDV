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
li x13, 0x555e09cf6783f897
li x14, 0x982ab145dc35940e
li x15, 0x96ec1f9e82961cd6
li x16, 0x4bba6056d612032b
li x17, 0xd05b1643632b274c
li x18, 0x7705c2e18b665eed
li x19, 0x58a1b439694821d7
li x20, 0xcd22808d5c26be2d
li x8, 0xda7cd0c25ae952f5
fmv.d.x f13, x8
li x8, 0x1924d746deecec01
fmv.d.x f14, x8
li x8, 0x546a0bea9cdb4a2c
fmv.d.x f15, x8
li x8, 0xd7493e8ced7642a1
fmv.d.x f16, x8
li x8, 0x84043ba9f0240448
fmv.d.x f17, x8
li x8, 0xadd98f15b50c5065
fmv.d.x f18, x8
li x8, 0xdb2aa5adeaeffc9e
fmv.d.x f19, x8
li x8, 0x6359478710fb8b93
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x18f8354da2adfee2
sd x10, 0(x9)
li x10, 0x115351140f712d23
sd x10, 8(x9)
li x10, 0xb109bf301df1df7a
sd x10, 16(x9)
li x10, 0x5dc6899352842aa6
sd x10, 24(x9)
li x10, 0x9fb8cb7923df9720
sd x10, 32(x9)
li x10, 0xdfda39ea87add8cc
sd x10, 40(x9)
li x10, 0x2d58902871c40193
sd x10, 48(x9)
li x10, 0xacea0ca0fec0869a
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
fmax.s f13, f20, f17
csrrs x20, fflags, x0
remw x16, x16, x14
fleq.d x15, f19, f14
csrrs x14, fflags, x0
fltq.s x15, f16, f14
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x15, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 31
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
remu x19, x19, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -26
li x19, 22
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, fflags, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 63
fle.s x13, f15, f15
csrrs x13, fflags, x0
mulh x18, x20, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 10
mulh x18, x14, x18
li x11, 2415919040
fsw f13, 6(x11)
csrrs x13, fflags, x0
fence.i
c.ebreak
froundnx.s f18, f17, rdn
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.add x20, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x15, x20, -157
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7688362899942144642 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, dyn
csrrs x18, fflags, x0
fence.i
sllw x16, x15, x17
xori x20, x17, -430
sltu x15, x16, x18
fcvt.d.wu f17, x15
csrrs x17, fflags, x0
lui x15, 364544
fnmadd.d f18, f14, f14, f19, rup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x20, f13, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x19, mtval2, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x19, f18, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.d f18, f19, rup
csrrs x16, fflags, x0
and x15, x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4181727122727758761 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5101196825436745781 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x18
srl x14, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.andi x15, 10
li x8, 2415919052
c.ld x13, 8(x8)
fence.i
fmadd.d f19, f14, f18, f15, rtz
csrrs x17, fflags, x0
fnmadd.d f16, f18, f18, f17, rdn
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x15, x18
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 27
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x14, x16, 29
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
flt.s x20, f16, f16
csrrs x17, fflags, x0
fence.i
froundnx.s f17, f15, dyn
csrrs x13, fflags, x0
c.andi x13, -24
csrrsi x13, instret, 5
fence.i
fclass.s x13, f15
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x14
divw x13, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x18
remw x19, x19, x18
fmaxm.d f20, f19, f20
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 29
fsgnj.d f16, f17, f15
csrrs x18, fflags, x0
flt.s x20, f17, f14
csrrs x19, fflags, x0
c.li x13, -24
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x15
fmul.d f18, f17, f20, dyn
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 31
fli.s f16, 0.5
csrrs x16, fflags, x0
fli.s f17, 0.25
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, dyn
csrrs x14, fflags, x0
addi x13, x17, -572
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fmax.d f15, f13, f13
csrrs x15, fflags, x0
fmsub.s f16, f17, f16, f17, dyn
csrrs x13, fflags, x0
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