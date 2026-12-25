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
li x13, 0xc93e51feb0c137f2
li x14, 0xb90d0bc012eddbac
li x15, 0xa7d50711ff2ccd7
li x16, 0x32ad0b472c4df8a
li x17, 0xb1e33c28338af3b3
li x18, 0x4688b54af49520d6
li x19, 0x7e2d15c44437d23
li x20, 0xc1cdc902107d0ae5
li x8, 0x1a43932f96c13714
fmv.d.x f13, x8
li x8, 0x85d2b479f571781e
fmv.d.x f14, x8
li x8, 0x394acdc912b31461
fmv.d.x f15, x8
li x8, 0x8ddcd142e5e2a299
fmv.d.x f16, x8
li x8, 0x93b28377758f66d8
fmv.d.x f17, x8
li x8, 0x1b93d1b90cd84c8a
fmv.d.x f18, x8
li x8, 0x79cad94dae6f135d
fmv.d.x f19, x8
li x8, 0x2f3d8c7d401d2e13
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xae49a9b4e91bc2ef
sd x10, 0(x9)
li x10, 0x747289de4a66b625
sd x10, 8(x9)
li x10, 0x7eac33254c2de7bf
sd x10, 16(x9)
li x10, 0xff7d9bc2d6533cbb
sd x10, 24(x9)
li x10, 0xa8981c18177b5188
sd x10, 32(x9)
li x10, 0x2049b7457bec16d8
sd x10, 40(x9)
li x10, 0xe6bd4321973d096d
sd x10, 48(x9)
li x10, 0x3d7d10d7e913ec0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f18, f17, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f19, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 3(x9)
fli.s f13, 65536.0
csrrs x20, fflags, x0
fence.i
c.mv x20, x14
li x16, 3846497451106676017
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x15, cycle, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
add x15, x19, x16
fence.i
c.lui x19, 0xa
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919054
sh x13, 3(x11)
mul x16, x18, x17
fltq.s x20, f15, f16
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x17, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rne
csrrs x16, fflags, x0
fmadd.s f17, f20, f16, f13, dyn
csrrs x14, fflags, x0
fsgnj.d f15, f13, f15
csrrs x17, fflags, x0
remu x16, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
c.li x16, -10
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x14, x20, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x15, -833
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x19, x20
li x11, 2415919066
c.sd x15, 16(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulh x15, x13, x20
c.nop
fence.i
mulhu x20, x18, x14
feq.d x13, f20, f20
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x14, x13
li x8, 2415919058
lw x13, 15(x8)
fence.i
fltq.s x17, f14, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x15, x13
addi x14, x18, 1121
fleq.s x18, f18, f17
csrrs x19, fflags, x0
fltq.s x14, f14, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.s f18, f18, rtz
csrrs x16, fflags, x0
li x13, 146
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, fcsr, x13
fmadd.d f16, f14, f14, f16, dyn
csrrs x14, fflags, x0
fcvt.d.wu f20, x14
csrrs x16, fflags, x0
sltu x19, x13, x18
fence.i
li x11, 2415919065
lhu x19, 9(x11)
fmaxm.d f14, f19, f17
csrrs x19, fflags, x0
li x8, 2415919036
fld f19, 14(x8)
csrrs x13, fflags, x0
subw x15, x16, x16
froundnx.s f19, f13, rne
csrrs x19, fflags, x0
fence.i
mulhsu x19, x17, x18
li x16, 27
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x16, fflags, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x18
c.slli x14, 4
fli.s f14, inf
csrrs x13, fflags, x0
c.or x15, x13
c.and x15, x14
csrrwi x17, cycle, 3
c.nop
fcvt.wu.d x18, f20, rdn
csrrs x15, fflags, x0
fminm.d f13, f17, f17
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x16
li x9, 2415919071
sw x20, 2(x9)
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 61
fmin.s f18, f13, f20
csrrs x13, fflags, x0
fli.s f15, 0.25
csrrs x16, fflags, x0
fnmsub.d f13, f18, f16, f16, rne
csrrs x14, fflags, x0
fcvtmod.w.d x17, f13, rtz
csrrs x16, fflags, x0
li x11, 2415919046
fld f20, 8(x11)
csrrs x14, fflags, x0
fltq.s x13, f15, f16
csrrs x14, fflags, x0
fsgnjx.s f13, f20, f18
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