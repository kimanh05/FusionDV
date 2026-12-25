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
li x13, 0x79beb3f21bebae29
li x14, 0xf710a6b4874a0e51
li x15, 0x789b1955963dfbd7
li x16, 0x7fdccc2895c000d5
li x17, 0xe74e0f7d24ba17fb
li x18, 0x13381d34452c2d4a
li x19, 0x660ffbf33a16e5e4
li x20, 0x948391077b8181df
li x8, 0xfd9bda9370d95565
fmv.d.x f13, x8
li x8, 0x384bed891f0719c9
fmv.d.x f14, x8
li x8, 0x536b29820ab11ad2
fmv.d.x f15, x8
li x8, 0xe2cc0efb9aa84a3e
fmv.d.x f16, x8
li x8, 0xdcfeb2d85606f724
fmv.d.x f17, x8
li x8, 0x6f5028faa078ac3f
fmv.d.x f18, x8
li x8, 0xc3ecb15eb83da998
fmv.d.x f19, x8
li x8, 0x4c06de99d7bee63f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5ef39e4d33d20f2
sd x10, 0(x9)
li x10, 0x4f861e173163f28a
sd x10, 8(x9)
li x10, 0x84c52b077dc89a71
sd x10, 16(x9)
li x10, 0xc19f11da047eae8f
sd x10, 24(x9)
li x10, 0xb29cb92df4963013
sd x10, 32(x9)
li x10, 0x52217a4f159bc0af
sd x10, 40(x9)
li x10, 0x47610a98cd2f4a10
sd x10, 48(x9)
li x10, 0x480c1334034117e9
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
li x16, -1 # SDModel boundary_value: integer boundary operand
or x19, x16, x15
fcvt.d.w f16, x20
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x13, f18, f15
csrrs x19, fflags, x0
c.add x20, x20
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 11(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5303810787079807110 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2779363270319096763 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x20, 29
fence.i
slliw x15, x20, 20
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x9)
li x12, 2415919050
fsw f19, 2(x12)
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, dyn
csrrs x17, fflags, x0
fsgnjn.s f17, f20, f20
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f20, x13, dyn
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -119
csrrwi x14, mscratch, 28
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
andi x14, x20, -394
addiw x18, x19, 295
fadd.d f13, f16, f19, rne
csrrs x15, fflags, x0
fle.d x17, f13, f18
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f16, f20, f15
csrrs x17, fflags, x0
xori x18, x19, -652
fence.i
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x13
c.addw x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x16
fminm.d f20, f18, f16
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x14
fminm.d f19, f17, f19
csrrs x14, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 14(x12)
fsgnjx.s f13, f19, f20
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x13
remuw x15, x16, x20
csrrci x18, dpc, 21
fmin.s f14, f19, f19
csrrs x15, fflags, x0
mulw x13, x20, x16
fcvt.l.s x19, f16, dyn
csrrs x13, fflags, x0
fnmadd.s f20, f16, f18, f16, rup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919044
fsd f13, 0(x12)
csrrs x13, fflags, x0
fence.i
fle.s x17, f13, f18
csrrs x17, fflags, x0
ori x16, x17, -1843
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x17, 10
li x12, 2415919072
ld x19, 12(x12)
fmaxm.s f13, f15, f16
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
c.addw x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.s f13, f14, dyn
csrrs x15, fflags, x0
fminm.d f16, f18, f15
csrrs x17, fflags, x0
srliw x15, x20, 29
fsgnjx.s f17, f13, f13
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, 27
c.xor x14, x13
remu x14, x16, x19
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x13
lui x16, 135168
fleq.s x20, f14, f14
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x15, x13, 24
fence.i
fcvt.lu.d x19, f17, rup
csrrs x16, fflags, x0
c.slli x20, 23
fround.d f13, f15, dyn
csrrs x16, fflags, x0
fence.i
fence.i
mulhu x19, x19, x14
c.sub x13, x14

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