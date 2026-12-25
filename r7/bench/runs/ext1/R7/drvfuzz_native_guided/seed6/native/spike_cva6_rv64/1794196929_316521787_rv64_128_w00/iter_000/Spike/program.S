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
li x13, 0x89c1de2d9061ffed
li x14, 0xf4e29050f1952928
li x15, 0x6fd14ff0cf4d9283
li x16, 0x2202fd37e0091444
li x17, 0x72505ec1e3e0ef88
li x18, 0x7368d4277b55a938
li x19, 0x4a2cc21abaad05b3
li x20, 0xfb1255d42003ad29
li x8, 0x65e06353b9dbecce
fmv.d.x f13, x8
li x8, 0x7f5d456926a5a342
fmv.d.x f14, x8
li x8, 0x891913567921577c
fmv.d.x f15, x8
li x8, 0xc45d3856ae3a567f
fmv.d.x f16, x8
li x8, 0x5e97c5257bd47adf
fmv.d.x f17, x8
li x8, 0x42c4d0b4d280fb62
fmv.d.x f18, x8
li x8, 0x4c7ccda2ff0ed493
fmv.d.x f19, x8
li x8, 0xeabe5fd8c49802a5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf1eec8977cb33eb9
sd x10, 0(x9)
li x10, 0x6889df6e223a1074
sd x10, 8(x9)
li x10, 0xe19bd9ea41ad6351
sd x10, 16(x9)
li x10, 0x907d25864b2e353d
sd x10, 24(x9)
li x10, 0x53d6c3b36ccc1674
sd x10, 32(x9)
li x10, 0xfa5cc3f686bcad7c
sd x10, 40(x9)
li x10, 0x1163b031b97ccee4
sd x10, 48(x9)
li x10, 0x3d80a707c9a1aacd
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
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x18
fmax.s f13, f19, f19
csrrs x20, fflags, x0
srli x20, x14, 25
mulhu x14, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 6(x9)
c.andi x15, 27
mulw x20, x19, x19
c.sub x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 31
sra x18, x16, x20
mulhsu x16, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x13
fmv.x.w x13, f18
csrrs x14, fflags, x0
slliw x19, x16, 14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
fence.i
li x17, 2342428331392696964
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x17, dpc, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 0(x9)
csrrs x17, fflags, x0
fli.s f13, 0.5
csrrs x18, fflags, x0
fnmadd.s f13, f13, f19, f16, rup
csrrs x13, fflags, x0
c.addw x14, x13
fmadd.d f18, f19, f14, f17, dyn
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x11)
li x10, 2415919038
flw f15, 8(x10)
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x13, 20
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, rtz
csrrs x15, fflags, x0
fence.i
divu x15, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x17, x17
fcvt.d.l f13, x18, dyn
csrrs x17, fflags, x0
li x8, 2415919058
flw f19, 6(x8)
csrrs x20, fflags, x0
fence rw, ow
fence.i
flt.d x19, f18, f13
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f16, f20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f15, f13, f14
csrrs x18, fflags, x0
c.slli x13, 10
fmv.x.w x20, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x17, -8797837729294935313
csrrw x20, mscratch, x17
fsgnj.d f13, f16, f20
csrrs x17, fflags, x0
slliw x13, x14, 26
fltq.s x17, f17, f14
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x15
fli.s f14, -1.0
csrrs x15, fflags, x0
c.srai x13, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.d f15, f16, rup
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, 7
mulw x15, x13, x16
mulw x20, x16, x17
fltq.s x13, f19, f18
csrrs x15, fflags, x0
fminm.d f18, f15, f16
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x18, x15
li x8, 2415919035
sd x15, 10(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.s f18, f16, f15
csrrs x18, fflags, x0
li x11, 2415919068
c.sd x15, 0(x11)
fcvt.s.d f14, f19, dyn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
sra x15, x16, x14
li x11, 2415919045
c.lw x13, 0(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x18, -1347
li x8, 2415919037
fld f16, 5(x8)
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7851332308304947610 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1055037683162936991 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 13(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x17, time, 18
mulhu x20, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x14, x15
fli.s f15, 0x1.0p-4
csrrs x16, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x19, 43
li x15, 1 # SDModel boundary_value: integer boundary operand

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