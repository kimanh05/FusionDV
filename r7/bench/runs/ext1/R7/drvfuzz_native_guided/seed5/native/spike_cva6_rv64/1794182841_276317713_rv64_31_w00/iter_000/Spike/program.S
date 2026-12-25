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
li x13, 0xc0aba9430e3e5cbd
li x14, 0xac5b0a2d9e69eeb4
li x15, 0xc297af340d46b1b8
li x16, 0x1bc7201ef208759e
li x17, 0xdcaa1a4e82f6095
li x18, 0x72bd7d6f4d999857
li x19, 0xa68abaab328cfef
li x20, 0x51f3da8594e94197
li x8, 0xbd2e07e2e7a46d7b
fmv.d.x f13, x8
li x8, 0x94caa80ef101422b
fmv.d.x f14, x8
li x8, 0x586b50c0db296def
fmv.d.x f15, x8
li x8, 0xae8a3e43b4e57853
fmv.d.x f16, x8
li x8, 0xbeb772bb39ccc16c
fmv.d.x f17, x8
li x8, 0xffb322fab1cd024b
fmv.d.x f18, x8
li x8, 0xb53c451ca2c437fd
fmv.d.x f19, x8
li x8, 0xc73c39c30780e82e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x30d9268b5a9c4c31
sd x10, 0(x9)
li x10, 0x85e54a6084f527d5
sd x10, 8(x9)
li x10, 0x6ce45cbcc70884d3
sd x10, 16(x9)
li x10, 0x54432c1680fe70df
sd x10, 24(x9)
li x10, 0x482e0059a87438c4
sd x10, 32(x9)
li x10, 0xa7337cc164b49ebb
sd x10, 40(x9)
li x10, 0x55b89fd8ffca6ed4
sd x10, 48(x9)
li x10, 0x9dfc6829babd8bdf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
sltiu x13, x18, 1753
fmaxm.s f15, f20, f14
csrrs x17, fflags, x0
fltq.d x13, f17, f15
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 16(x12)
csrrs x17, fflags, x0
fltq.d x15, f14, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x19, f14, f13
csrrs x20, fflags, x0
sllw x15, x20, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
fltq.s x18, f15, f17
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x15, x15
fsqrt.s f19, f13, rtz
csrrs x17, fflags, x0
fnmadd.s f20, f14, f14, f19, rne
csrrs x13, fflags, x0
csrrsi x18, mscratch, 14
fence.i
fence.i
fadd.d f18, f15, f13, rdn
csrrs x18, fflags, x0
fcvt.d.w f13, x18
csrrs x14, fflags, x0
fence.i
li x11, 2415919043
flw f14, 2(x11)
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 16(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x13
fnmadd.s f17, f17, f14, f14, dyn
csrrs x15, fflags, x0
c.addw x14, x13
ori x15, x17, -758
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x18
c.addi x14, -29
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 42
fsgnjn.d f20, f20, f14
csrrs x16, fflags, x0
li x8, 2415919058
c.sd x15, 0(x8)
fmsub.d f14, f17, f19, f13, rup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
srliw x13, x18, 20
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 15(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x15, x14, 14
fmaxm.s f16, f15, f13
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x17
fence.i
divw x15, x19, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x20, 1090
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -12
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x14, f20, f16
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rne
csrrs x16, fflags, x0
fsqrt.s f17, f19, dyn
csrrs x19, fflags, x0
fnmadd.s f16, f16, f17, f17, dyn
csrrs x19, fflags, x0
fdiv.d f18, f17, f18, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x13
fltq.d x17, f18, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3769387885553270556 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrci x20, cycle, 2
mulw x17, x15, x14
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x18
fmsub.s f14, f15, f17, f14, rne
csrrs x16, fflags, x0
csrrci x17, dpc, 29
fmsub.d f20, f18, f14, f16, dyn
csrrs x17, fflags, x0
li x10, 2415919046
c.sw x14, 12(x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sltu x17, x14, x13
mulw x13, x18, x18
li x12, 2415919033
fsw f18, 15(x12)
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rup
csrrs x19, fflags, x0
fmaxm.s f15, f20, f14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919066
ld x20, 13(x9)
c.srli x13, 39
fnmadd.d f15, f14, f16, f13, dyn
csrrs x17, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x17, 1728
li x12, 2415919072
c.sd x14, 16(x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup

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