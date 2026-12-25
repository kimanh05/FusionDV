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
li x13, 0x486f614edbee970c
li x14, 0xb0bfecc724332179
li x15, 0x452c710c3969e3d4
li x16, 0xd8bac96e74d2bfc2
li x17, 0xe05594f134bcf942
li x18, 0x6f952d49400e4562
li x19, 0x42bbce1a17715b27
li x20, 0xcf1ecb758b654614
li x8, 0x432e401f717888a9
fmv.d.x f13, x8
li x8, 0xbeed4c4d7f6fc681
fmv.d.x f14, x8
li x8, 0x5346b0c371930a52
fmv.d.x f15, x8
li x8, 0xa067c75e7c78c3e4
fmv.d.x f16, x8
li x8, 0x864b143527009f69
fmv.d.x f17, x8
li x8, 0x44c588d41ce2ebdc
fmv.d.x f18, x8
li x8, 0x5a211342d1729bc1
fmv.d.x f19, x8
li x8, 0x2f27959da3988b35
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b73dc05c807f962
sd x10, 0(x9)
li x10, 0x3d00389168d50ea6
sd x10, 8(x9)
li x10, 0x93c0c07a7670b28c
sd x10, 16(x9)
li x10, 0x61c762d07a433b9c
sd x10, 24(x9)
li x10, 0xd2bf009c847dcd42
sd x10, 32(x9)
li x10, 0xbb8bed95c2552718
sd x10, 40(x9)
li x10, 0x24c536c04555c79
sd x10, 48(x9)
li x10, 0xef85063c5546ca58
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.lui x13, 0x6
fmv.d.x f13, x13
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3204693010531504911 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -11465179832889237 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f13, f15, f15, f19, rne
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x13, x16, x17
fence.i
c.ebreak
mulw x13, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 24
csrrs x19, fflags, x19
mul x19, x18, x18
fence.i
fltq.s x15, f15, f17
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f20, f14, f17, rtz
csrrs x14, fflags, x0
li x20, -9223372036854775806
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x20
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 1425
divw x18, x16, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x16, x13, x17
fsub.d f14, f17, f19, dyn
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x18
c.addi x16, -3
c.or x15, x13
li x8, 2415919057
ld x19, 1(x8)
addi x16, x14, 1438
fdiv.d f17, f14, f14, rne
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
li x18, 7
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x18, fflags, x18
fsgnjx.d f20, f19, f15
csrrs x15, fflags, x0
c.addi16sp sp, 16
fence.i
mulh x19, x18, x19
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x19, fflags, x0
fsub.s f18, f15, f18, rmm
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x16, x13, 820
fence.i
fround.s f18, f20, rmm
csrrs x16, fflags, x0
li x10, 2415919047
lwu x19, 1(x10)
sra x20, x18, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 19
fcvt.s.wu f18, x14, rdn
csrrs x20, fflags, x0
slt x14, x15, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x18, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x20, f17, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 82471840 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x18, fflags, x0
fminm.s f18, f18, f15
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, -1387
fcvt.d.w f20, x17
csrrs x18, fflags, x0
li x2, 2415919065
c.swsp x19, 16(sp)
li x20, -4341523261127252872
csrrw x20, dscratch1, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x16, x19, x19
csrrci x20, fflags, 17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x15, x19
li x10, 2415919051
c.lw x14, 4(x10)
fence.i
fmul.d f20, f20, f13, rdn
csrrs x17, fflags, x0
fence.i
fadd.d f14, f17, f16, dyn
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x10)
fcvt.d.w f15, x16
csrrs x20, fflags, x0
fli.d f16, 1.5
csrrs x19, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
li x10, 2415919034
sd x18, 0(x10)
addw x20, x19, x15
csrrci x16, time, 13
fminm.s f20, f16, f20
csrrs x16, fflags, x0
c.srai x15, 13
c.nop
fsgnjn.d f14, f18, f20
csrrs x18, fflags, x0
divw x16, x15, x19
fmv.d.x f14, x16
csrrs x17, fflags, x0
li x12, 2415919034
sh x20, 12(x12)
fence.i
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 12(x11)
csrrs x19, fflags, x0
mulh x15, x13, x20
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x15
csrrs x15, fflags, x0
fltq.s x15, f20, f15
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x15, 47
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919072
fsw f15, 3(x8)
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x16, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 8
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x13, x13, x18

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