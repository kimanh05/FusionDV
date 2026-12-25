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
li x13, 0x63b67544b4e8501d
li x14, 0xc520112632b35fd7
li x15, 0x8f0a9ee49fef1e81
li x16, 0x8198834cf0e87c31
li x17, 0xc24e24e0bb5df859
li x18, 0x66b347e668df0152
li x19, 0xab947a22eebe90af
li x20, 0x28da17983f19e327
li x8, 0x5b3e79d1ce1b5bf0
fmv.d.x f13, x8
li x8, 0x6ab7fe62f2f5b67d
fmv.d.x f14, x8
li x8, 0x908822b543296b8c
fmv.d.x f15, x8
li x8, 0x813ae0e506b3fadd
fmv.d.x f16, x8
li x8, 0x931025400274b69c
fmv.d.x f17, x8
li x8, 0x6071533a8e7b3aa6
fmv.d.x f18, x8
li x8, 0x9d4a728a576aaac2
fmv.d.x f19, x8
li x8, 0x67fc9c985a22b572
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x93125dc47888baaf
sd x10, 0(x9)
li x10, 0xe8f9cce24d463507
sd x10, 8(x9)
li x10, 0x5b354221117543c0
sd x10, 16(x9)
li x10, 0x61d88adb6150ccc1
sd x10, 24(x9)
li x10, 0x3758c84b6f9f58fe
sd x10, 32(x9)
li x10, 0x4172c693f91b726a
sd x10, 40(x9)
li x10, 0x27737fe856e5a8e6
sd x10, 48(x9)
li x10, 0x44293f3fdf0cfb86
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
fmul.d f19, f13, f20, rmm
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, rdn
csrrs x18, fflags, x0
flt.d x19, f15, f14
csrrs x14, fflags, x0
sub x20, x20, x18
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x20
fence.i
fclass.d x16, f13
csrrs x17, fflags, x0
remuw x18, x13, x19
fcvt.wu.d x14, f17, dyn
csrrs x18, fflags, x0
fsgnjn.s f14, f20, f13
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x18, x15
c.or x13, x15
fnmadd.s f20, f14, f20, f20, dyn
csrrs x17, fflags, x0
c.subw x15, x15
c.li x16, -3
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, rne
csrrs x13, fflags, x0
li x15, 1073822544
csrrs x20, dcsr, x15
c.lui x20, 0xffff7
fmv.w.x f16, x13
csrrs x20, fflags, x0
fround.d f16, f16, rup
csrrs x18, fflags, x0
sra x19, x17, x18
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 25
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x15, 371
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
csrrci x17, mtval, 21
li x8, 2415919066
c.lw x14, 16(x8)
fround.s f18, f15, rmm
csrrs x16, fflags, x0
divw x20, x18, x15
fsgnj.s f20, f17, f14
csrrs x15, fflags, x0
li x18, -810425743399389914
csrrc x17, mtval, x18
fmv.w.x f18, x14
csrrs x16, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 25
c.slli x13, 3
mulh x18, x18, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x19, fflags, x0
divu x13, x18, x19
fsgnj.d f20, f14, f20
csrrs x18, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, rmm
csrrs x18, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 1(x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
fence.i
li x11, 2415919047
sh x14, 2(x11)
fcvt.d.wu f20, x19
csrrs x13, fflags, x0
fcvt.l.s x17, f18, rup
csrrs x16, fflags, x0
sraiw x16, x18, 30
fadd.d f20, f17, f17, dyn
csrrs x20, fflags, x0
fmaxm.s f16, f14, f18
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 1(x9)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 4(x9)
fli.s f16, 65536.0
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
fli.d f15, 32768.0
csrrs x14, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 8(x10)
froundnx.d f14, f19, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f18, f19, dyn
csrrs x15, fflags, x0
li x8, 2415919072
sh x13, 10(x8)
c.addiw x16, 4
fle.d x20, f16, f13
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x15, x20
fcvt.l.d x20, f15, rne
csrrs x16, fflags, x0
fsgnjx.s f20, f19, f19
csrrs x17, fflags, x0
fcvt.wu.d x15, f16, rtz
csrrs x14, fflags, x0
c.andi x14, 4
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x14
li x8, 2415919038
lb x17, 2(x8)
li x17, 1141606040
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, dcsr, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fli.s f20, 0.25
csrrs x20, fflags, x0
fminm.s f14, f15, f18
csrrs x17, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x15, fflags, x0
fence.i
ori x16, x13, 1810
csrrsi x13, mtval2, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x13, x17
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x15
remw x18, x20, x16
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 25
fence.i
csrrwi x19, dcsr, 29
mulhu x19, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.wu f13, x15, rtz
csrrs x20, fflags, x0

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