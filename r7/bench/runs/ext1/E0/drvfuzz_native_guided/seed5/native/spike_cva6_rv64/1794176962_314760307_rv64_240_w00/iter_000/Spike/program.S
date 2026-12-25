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
li x13, 0x5f82cde9a731b892
li x14, 0x382ae3ceb5368172
li x15, 0x8c8d5e2678b44ea7
li x16, 0xa693be42f09303b4
li x17, 0xbbc0a2f864073703
li x18, 0x6365cff90ff8c6e7
li x19, 0x8a44f7e0bcba0d16
li x20, 0x8507d15f313c47cd
li x8, 0xa51616cd3fc43706
fmv.d.x f13, x8
li x8, 0xb46ada3462fd59a2
fmv.d.x f14, x8
li x8, 0x6829b488757a98fd
fmv.d.x f15, x8
li x8, 0x34353ec65cb6b654
fmv.d.x f16, x8
li x8, 0xe4c0ae512d137032
fmv.d.x f17, x8
li x8, 0xa923ff535073ced8
fmv.d.x f18, x8
li x8, 0xb71fab0db5e151c0
fmv.d.x f19, x8
li x8, 0x1d77269fd48ab850
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x51c9abd427961cde
sd x10, 0(x9)
li x10, 0x6736fae7e498d642
sd x10, 8(x9)
li x10, 0xd912734c082a606f
sd x10, 16(x9)
li x10, 0x119bd3140687b3c
sd x10, 24(x9)
li x10, 0xc67cadc283cc8cb8
sd x10, 32(x9)
li x10, 0xf44da1c99ea3c30f
sd x10, 40(x9)
li x10, 0xd605971a7726c26c
sd x10, 48(x9)
li x10, 0x2157cd157d765828
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
c.srai x15, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f13, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f19, f14, rup
csrrs x14, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x19, x20, x20
fence.i
flt.s x14, f13, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 5374058894153975608 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7952155195460644252 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x17, x14
c.lui x14, 0xfffff
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x13, 6
mulhsu x20, x16, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 73
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x16, x19, x18
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 15(x9)
fence.i
csrrwi x15, dscratch1, 20
mulhsu x13, x18, x15
fence.i
fminm.d f15, f18, f16
csrrs x17, fflags, x0
fence.i
fmaxm.d f16, f13, f14
csrrs x13, fflags, x0
flt.d x18, f15, f14
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f18, f18, f16, rmm
csrrs x20, fflags, x0
c.nop
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 3(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x20, x13, 14
fmsub.d f19, f16, f16, f16, rup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x15, x16, x16
c.addiw x17, 13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rne
csrrs x13, fflags, x0
fsgnjx.s f18, f15, f15
csrrs x14, fflags, x0
divuw x20, x19, x15
fsgnj.s f18, f19, f19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmv.x.w x13, f15
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x18
fnmadd.s f14, f16, f17, f13, dyn
csrrs x17, fflags, x0
c.andi x15, 14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x18, -837
srl x16, x14, x16
froundnx.s f20, f13, dyn
csrrs x19, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fcvt.s.lu f20, x19, rup
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x19, x20, x19
fclass.d x20, f19
csrrs x19, fflags, x0
fmin.d f17, f17, f17
csrrs x19, fflags, x0
c.addi x14, 1
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4472156675891377335 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -7577428597507295915 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f20, x18, rup
csrrs x18, fflags, x0
fclass.s x20, f17
csrrs x18, fflags, x0
c.ebreak
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
divuw x19, x14, x19
divw x17, x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f19, f19, f15
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f14, x18, rtz
csrrs x13, fflags, x0
fmaxm.d f14, f14, f20
csrrs x18, fflags, x0
c.li x17, -16
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x13
c.srli x14, 19
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x14, x15, x13
fcvt.d.w f15, x13
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand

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