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
li x13, 0xec5a0c8c19e0fd04
li x14, 0xecdcb43741b5f928
li x15, 0x97e0658aa07dd858
li x16, 0x437b04caa76f740
li x17, 0xdf6f5b27b7086d54
li x18, 0xdedf4703f27ddda0
li x19, 0xbd11a70da20dc7fc
li x20, 0x8b0ff7e4552fac62
li x8, 0x764b5cfd7da42cd6
fmv.d.x f13, x8
li x8, 0xb3e9c4ead8da397e
fmv.d.x f14, x8
li x8, 0x58ac8094d4287a4e
fmv.d.x f15, x8
li x8, 0x18aadfbf6dbb4a0d
fmv.d.x f16, x8
li x8, 0xa5afb3794ff8b38a
fmv.d.x f17, x8
li x8, 0xeb58f18e5f8f1924
fmv.d.x f18, x8
li x8, 0x1d946cd60a05ee7b
fmv.d.x f19, x8
li x8, 0x9037deb7e84b142c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53ba9a4fead52607
sd x10, 0(x9)
li x10, 0xb0c22205ab83d41d
sd x10, 8(x9)
li x10, 0x6221c25a8013416f
sd x10, 16(x9)
li x10, 0x4ec29e999120559c
sd x10, 24(x9)
li x10, 0x4ac8f79d6774029e
sd x10, 32(x9)
li x10, 0x9357cc79956b386f
sd x10, 40(x9)
li x10, 0x5b79f5c8697e129e
sd x10, 48(x9)
li x10, 0xa734d13e0e822610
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
fence.i
div x16, x16, x16
fmv.x.d x16, f19
csrrs x17, fflags, x0
csrrci x15, dscratch0, 21
fmv.w.x f13, x16
csrrs x20, fflags, x0
sub x13, x14, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 384613480 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1311252098 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fsqrt.d f13, f18, rtz
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x19, fflags, x0
fmul.d f19, f20, f19, rne
csrrs x17, fflags, x0
c.ebreak
mul x16, x13, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
fsgnjx.d f13, f14, f16
csrrs x16, fflags, x0
fence io, io
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x16, x17
fdiv.d f18, f16, f14, rtz
csrrs x20, fflags, x0
fence.i
li x13, 2
csrrc x19, frm, x13
fround.d f18, f19, dyn
csrrs x20, fflags, x0
slti x19, x19, 1297
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x14
remuw x14, x13, x13
fence.i
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f15, 0.4375
csrrs x16, fflags, x0
mulhsu x16, x15, x18
c.or x13, x15
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 12(x10)
fsgnj.s f15, f19, f15
csrrs x13, fflags, x0
fsgnjn.d f18, f20, f18
csrrs x13, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x13, -25
slti x19, x13, 1146
fcvt.s.lu f20, x19, rdn
csrrs x16, fflags, x0
fltq.s x17, f20, f20
csrrs x17, fflags, x0
fmsub.d f15, f18, f20, f14, dyn
csrrs x17, fflags, x0
fle.s x19, f17, f20
csrrs x17, fflags, x0
fltq.d x20, f13, f13
csrrs x15, fflags, x0
fnmadd.d f18, f14, f14, f18, rne
csrrs x17, fflags, x0
fcvt.d.wu f14, x18
csrrs x14, fflags, x0
li x8, 2415919050
lw x20, 0(x8)
fence.i
fcvt.s.wu f19, x19, rdn
csrrs x14, fflags, x0
li x8, 2415919046
fsd f20, 15(x8)
csrrs x20, fflags, x0
fleq.s x15, f20, f20
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x12)
fadd.d f20, f20, f20, rne
csrrs x17, fflags, x0
c.li x19, 7
mulhu x15, x19, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 6
sll x13, x13, x14
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 1(x12)
csrrs x19, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -713
fcvt.s.l f14, x14, dyn
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 1(x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x18
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x20
fcvt.s.w f20, x13, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x16, x18, x17
rem x14, x17, x19
fence.i
fcvt.lu.d x16, f18, rup
csrrs x13, fflags, x0
sltu x17, x18, x19
fmv.x.w x18, f19
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x10, 2415919059
fsw f20, 7(x10)
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x20, f18, f15
csrrs x14, fflags, x0
and x17, x14, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x20, x19, x18
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
fcvt.w.s x15, f16, dyn
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, rtz
csrrs x16, fflags, x0
fli.s f16, 256.0
csrrs x19, fflags, x0
c.ebreak
fadd.d f20, f13, f13, rup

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