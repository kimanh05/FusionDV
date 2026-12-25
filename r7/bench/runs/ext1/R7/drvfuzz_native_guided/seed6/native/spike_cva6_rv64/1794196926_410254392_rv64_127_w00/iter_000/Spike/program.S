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
li x13, 0x60f719ee4b185ca9
li x14, 0xbc5a6062621ee9c
li x15, 0x565415ce065db801
li x16, 0xa26efc089616e234
li x17, 0xe3c820a80cff6517
li x18, 0x6ecc034baab2096e
li x19, 0x32b808fe32682ba1
li x20, 0x397b6b9a9346f948
li x8, 0x8ebd8ea6436ca779
fmv.d.x f13, x8
li x8, 0xec7f19e8911e281d
fmv.d.x f14, x8
li x8, 0x5339d617939b78fd
fmv.d.x f15, x8
li x8, 0xbca0eb2de1f2aae0
fmv.d.x f16, x8
li x8, 0x22ee4d16c27089af
fmv.d.x f17, x8
li x8, 0xe4338cf3ebb00169
fmv.d.x f18, x8
li x8, 0x346ddc9612212ca
fmv.d.x f19, x8
li x8, 0x3ed8e8b00fa3271a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x47da5252937daa32
sd x10, 0(x9)
li x10, 0xd49dc83c89159e8a
sd x10, 8(x9)
li x10, 0x68e0db86ebf70c1
sd x10, 16(x9)
li x10, 0xffa770dfa3885119
sd x10, 24(x9)
li x10, 0x52cd03d69fbd857f
sd x10, 32(x9)
li x10, 0x5a9ce7fa8006bd11
sd x10, 40(x9)
li x10, 0x2397c4717c6c8081
sd x10, 48(x9)
li x10, 0xefe51941e223ef78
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
li x16, -8608948274667808707
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, mscratch, x16
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x8)
fcvt.wu.d x14, f16, rup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x20
fmin.s f20, f20, f19
csrrs x14, fflags, x0
fence irw, iow
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 9(x9)
c.andi x13, -29
c.srli x13, 37
fcvt.d.w f16, x15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srlw x20, x17, x17
fence.i
li x2, 2415919069
c.swsp x20, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.d f16, f20, rup
csrrs x19, fflags, x0
fmaxm.s f20, f18, f13
csrrs x20, fflags, x0
li x10, 2415919070
lwu x13, 7(x10)
mulhsu x15, x16, x20
li x2, 2415919050
c.lwsp x17, 0(sp)
fsgnjn.s f16, f14, f19
csrrs x14, fflags, x0
fence.i
fence.i
c.sub x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f18, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f19, f15, f14, f19, dyn
csrrs x14, fflags, x0
fcvt.lu.s x16, f18, dyn
csrrs x20, fflags, x0
fcvt.s.w f17, x16, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x17, x15, x17
mul x14, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f18, f15, f16
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 21
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
flt.s x14, f18, f15
csrrs x17, fflags, x0
fcvt.s.l f14, x13, dyn
csrrs x13, fflags, x0
fence.i
divuw x16, x20, x14
xor x19, x17, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -26
c.li x15, -24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 5(x10)
csrrs x14, fflags, x0
c.mv x20, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 7
fmv.w.x f13, x14
csrrs x19, fflags, x0
srl x15, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -2478843871285184321 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8143196086417739016 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sll x17, x17, x19
csrrwi x19, dpc, 5
fence.i
fmaxm.s f19, f15, f17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
div x20, x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x16
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x16, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
remu x20, x16, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x19
fnmadd.d f17, f14, f18, f20, dyn
csrrs x14, fflags, x0
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulw x20, x19, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x19
froundnx.s f15, f15, dyn
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x14, x16
fmadd.d f15, f13, f17, f13, rmm
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f16, f20, f17
csrrs x18, fflags, x0
li x2, 2415919068
c.swsp x15, 4(sp)
li x8, 2415919042
lw x20, 1(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x17, -1900
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mul x14, x17, x17
fnmadd.d f14, f18, f19, f17, dyn
csrrs x16, fflags, x0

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