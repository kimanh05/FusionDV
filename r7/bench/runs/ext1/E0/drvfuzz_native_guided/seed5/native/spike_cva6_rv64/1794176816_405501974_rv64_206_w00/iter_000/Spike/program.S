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
li x13, 0xc1050c70662553bc
li x14, 0x51ee7723125808a5
li x15, 0xd40ff2b0721b3a02
li x16, 0x7516a9fbae24d286
li x17, 0x3724ada79ae2fd4a
li x18, 0x7d229a24c6cf6ef7
li x19, 0xab4f94e57e3dc54a
li x20, 0x8d55fb596499b15b
li x8, 0x57babc60949e587c
fmv.d.x f13, x8
li x8, 0xa91665b08b7bd2a6
fmv.d.x f14, x8
li x8, 0x680912c3446bb7c9
fmv.d.x f15, x8
li x8, 0x649bf4b791af40d3
fmv.d.x f16, x8
li x8, 0x1ded58344c377402
fmv.d.x f17, x8
li x8, 0x40def9f0e930cf3d
fmv.d.x f18, x8
li x8, 0x4fe7e3b323344380
fmv.d.x f19, x8
li x8, 0x42491fee97d747f0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8bcf4004cea3f212
sd x10, 0(x9)
li x10, 0x61b8a79b01b29e18
sd x10, 8(x9)
li x10, 0x5a848e218bf9ab5e
sd x10, 16(x9)
li x10, 0x5ca11fafe59c5c0
sd x10, 24(x9)
li x10, 0x1e3f8bac8de9f67e
sd x10, 32(x9)
li x10, 0x5b7e0c086b2cb85e
sd x10, 40(x9)
li x10, 0x32d808ba8eb01ffd
sd x10, 48(x9)
li x10, 0x2940dc1daa4872e5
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
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 13(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f20, x13, rmm
csrrs x15, fflags, x0
c.addw x15, x13
fcvt.d.w f16, x16
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 16(x8)
remw x15, x15, x19
li x10, 2415919070
fsw f20, 6(x10)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
csrrci x15, mtval, 19
li x10, 2415919069
c.lw x13, 8(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x13, -451
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 11(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9079874828418213692 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8735636754802629727 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x13, x13, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x15, 1109
fminm.s f20, f16, f16
csrrs x15, fflags, x0
fsub.d f18, f14, f18, rup
csrrs x20, fflags, x0
fmv.x.d x20, f19
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x16
andi x16, x18, 1079
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 12(x10)
c.subw x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x18, x19
li x15, -3069489915308279932
csrrw x17, dpc, x15
fsgnjx.d f13, f15, f15
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x19, x20, -783
li x10, 2415919062
c.sw x14, 4(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x16, x14, -1832
csrrci x14, mscratch, 30
fleq.d x14, f14, f13
csrrs x16, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 2(x9)
fence.i
fmaxm.s f20, f19, f20
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fence.i
c.li x15, -5
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x13, 0xfffe0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, dyn
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rtz
csrrs x13, fflags, x0
fsub.s f15, f13, f19, rdn
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x18, x17
fmadd.d f14, f16, f20, f18, rtz
csrrs x13, fflags, x0
csrrsi x14, mtval, 5
c.and x14, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x20, fflags, x0
fence.i
fli.s f17, 1.25
csrrs x15, fflags, x0
c.srai x14, 41
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x17
fadd.d f20, f17, f13, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f17, x19, rdn
csrrs x18, fflags, x0
fence.i
fence.i
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 4(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919039
fsw f17, 9(x11)
csrrs x17, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x20
fmul.d f20, f16, f20, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2340775798 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4147819182 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x18, x18
fmsub.d f19, f16, f13, f13, rne
csrrs x15, fflags, x0
divu x18, x14, x18
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 6(x10)
c.srli x13, 14
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x18
fmsub.d f14, f20, f17, f13, dyn
csrrs x13, fflags, x0
c.srai x14, 4
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x18
c.lui x14, 0xfffe3
fence.i
fltq.s x20, f19, f13
csrrs x18, fflags, x0
fmv.x.w x17, f17
csrrs x20, fflags, x0
fli.s f14, 65536.0
csrrs x17, fflags, x0
fcvt.l.d x20, f20, rup
csrrs x13, fflags, x0
sll x17, x18, x20
fence.i
c.xor x14, x14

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