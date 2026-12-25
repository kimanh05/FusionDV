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
li x13, 0xa826e9e8c198aaad
li x14, 0x452d92dd18e76a1d
li x15, 0x90244782f6ab0a2b
li x16, 0xe05e58aec8ef171e
li x17, 0x4d473c0edeaaa552
li x18, 0x59054513adc8c264
li x19, 0x102b0fbff98d068c
li x20, 0x2678ba1a6dcd726b
li x8, 0x156ccfac84f61c93
fmv.d.x f13, x8
li x8, 0xae90e84bf8a1cb8b
fmv.d.x f14, x8
li x8, 0xcdb2e9fe84f97253
fmv.d.x f15, x8
li x8, 0x9432089a82129bed
fmv.d.x f16, x8
li x8, 0x5c8c60401fda6ce1
fmv.d.x f17, x8
li x8, 0xb90882a52283128
fmv.d.x f18, x8
li x8, 0xdefa04729b7a329a
fmv.d.x f19, x8
li x8, 0xab61f82c4f1b229d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf2656bb0c6010955
sd x10, 0(x9)
li x10, 0x3ecabd385ca54776
sd x10, 8(x9)
li x10, 0x904332701f159349
sd x10, 16(x9)
li x10, 0x8a14b0c083c80060
sd x10, 24(x9)
li x10, 0xb5c156bf35e1c943
sd x10, 32(x9)
li x10, 0x420949f7fb39bdcb
sd x10, 40(x9)
li x10, 0xd618d53f7cf18402
sd x10, 48(x9)
li x10, 0xf3d75a3f4e7649d0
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
li x2, 2415919055
c.sdsp x19, 0(sp)
fclass.s x15, f13
csrrs x18, fflags, x0
fnmsub.s f14, f19, f17, f15, dyn
csrrs x13, fflags, x0
fleq.d x14, f16, f18
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x9, 2415919047
c.sw x13, 0(x9)
csrrci x14, mtval, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f15, f16, f14, f14, dyn
csrrs x13, fflags, x0
fmv.x.d x15, f19
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x16, x18, x13
feq.d x19, f16, f20
csrrs x16, fflags, x0
divuw x19, x18, x20
srli x20, x13, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
ori x19, x20, -215
fminm.d f17, f20, f20
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2889234477902767630 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6222021161763417012 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fence.i
divuw x13, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fleq.s x18, f16, f14
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x15, f19, rdn
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x19, f17, f16
csrrs x20, fflags, x0
flt.d x16, f19, f17
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919063
fsd f16, 3(x9)
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -6010853544723074185 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1674716287563213685 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f16, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
xori x13, x19, 1984
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x17, 31
mulhsu x14, x17, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.add x14, x20
fence.i
fence.i
srli x18, x19, 44
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 5
lui x15, 69632
fence.i
fround.d f14, f14, rdn
csrrs x20, fflags, x0
remw x16, x14, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, rup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 55
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 6(x11)
fmaxm.s f14, f17, f18
csrrs x14, fflags, x0
fcvt.s.lu f18, x19, dyn
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x16, x16, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x20, -15
fleq.s x14, f16, f13
csrrs x19, fflags, x0
li x2, 2415919055
c.sdsp x13, 8(sp)
fltq.d x13, f13, f15
csrrs x14, fflags, x0
fltq.d x15, f15, f19
csrrs x19, fflags, x0
li x17, -6140280209073386034
csrrc x14, mtval2, x17
addiw x15, x20, 1193
sra x16, x17, x19
fadd.d f19, f13, f16, rmm
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
c.addi x14, 31
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x19
divw x19, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access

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