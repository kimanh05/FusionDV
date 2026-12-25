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
li x13, 0x2984cd004988a74d
li x14, 0xab0c4ed38055b07d
li x15, 0x961a1e300815c5db
li x16, 0xcf38d40193143b26
li x17, 0x2d15b04a5a905a28
li x18, 0x57b47e5b4c70e8c9
li x19, 0x54be17cf85fdffdb
li x20, 0xc045a79f8b79c77d
li x8, 0x6863754f22b43d2a
fmv.d.x f13, x8
li x8, 0xbbefd8f0a0f7c480
fmv.d.x f14, x8
li x8, 0xb6f847154be457a7
fmv.d.x f15, x8
li x8, 0x9469e89b32a2b007
fmv.d.x f16, x8
li x8, 0x6d1569aa1c40253c
fmv.d.x f17, x8
li x8, 0xd97bd8e39d30f36e
fmv.d.x f18, x8
li x8, 0x8a7f1b0a758a54ad
fmv.d.x f19, x8
li x8, 0x7d57a9e2bc7942ce
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x253be71569c95dbf
sd x10, 0(x9)
li x10, 0x2f767010b4db739
sd x10, 8(x9)
li x10, 0x1b20734bffebf277
sd x10, 16(x9)
li x10, 0xc836432a261fd3c9
sd x10, 24(x9)
li x10, 0xb1533f2875b87809
sd x10, 32(x9)
li x10, 0xbad2709e10f81190
sd x10, 40(x9)
li x10, 0x76516a677db10834
sd x10, 48(x9)
li x10, 0xbe570418f1f1e531
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
fclass.s x17, f15
csrrs x16, fflags, x0
fmadd.s f17, f14, f14, f16, rtz
csrrs x18, fflags, x0
remu x15, x17, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
c.or x15, x15
fsgnj.d f20, f13, f17
csrrs x14, fflags, x0
fleq.s x20, f14, f20
csrrs x19, fflags, x0
csrrwi x18, dscratch0, 23
fnmsub.s f16, f14, f16, f16, dyn
csrrs x18, fflags, x0
feq.s x16, f18, f16
csrrs x15, fflags, x0
c.add x20, x19
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 8(x12)
li x2, 2415919033
c.ldsp x15, 8(sp)
fsgnjx.s f13, f13, f18
csrrs x16, fflags, x0
feq.d x18, f17, f14
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fence.i
fltq.d x17, f19, f16
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 30
fmin.d f18, f19, f16
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 1160
flt.s x20, f16, f16
csrrs x19, fflags, x0
div x18, x19, x18
li x11, 2415919072
fsd f15, 10(x11)
csrrs x13, fflags, x0
c.add x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, rne
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f13, 0x1.0p-8
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
or x13, x20, x14
sltiu x20, x19, 1118
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x20
li x12, 2415919042
c.ld x13, 16(x12)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x20, fcsr, 11
div x15, x15, x17
fcvt.s.d f16, f13, rdn
csrrs x20, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
li x10, 2415919071
sb x20, 10(x10)
fmaxm.s f18, f13, f20
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f17, f19, f13, f15, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.d f14, f20, f20, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -7253645840038867183
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, time, x15
mulw x18, x13, x18
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.s f14, f19, f18, dyn
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919058
ld x15, 0(x9)
remw x15, x19, x20
fcvt.s.wu f18, x18, rdn
csrrs x13, fflags, x0
li x10, 2415919067
sd x13, 8(x10)
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 1(x12)
li x12, 2415919070
lb x14, 13(x12)
froundnx.d f16, f19, dyn
csrrs x15, fflags, x0
rem x13, x14, x13
li x11, 2415919063
fsd f20, 11(x11)
csrrs x18, fflags, x0
fsqrt.s f13, f18, rmm
csrrs x17, fflags, x0
fleq.s x14, f16, f20
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x16, x17, x16
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x20, x16
fence.i
fence.i
li x14, -4961179598083007896
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval2, x14
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 6(x8)
csrrs x19, fflags, x0
addw x16, x14, x13
fence.i
slliw x18, x18, 17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x13
c.li x13, 8
c.and x15, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x20, 61
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x18, 60
fence.i
csrrsi x16, mscratch, 0
li x13, 31
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x13
c.lui x15, 0xfffee
c.subw x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f17, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
srlw x18, x16, x14
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x13
fence.i
fle.d x18, f13, f14
csrrs x15, fflags, x0
c.mv x19, x20
li x11, 2415919039
lb x19, 3(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x17, x19
fminm.d f17, f17, f19
csrrs x18, fflags, x0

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