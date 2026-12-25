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
li x13, 0x2a444c65fb281870
li x14, 0xc3cd6fd9d4bf5053
li x15, 0xb7a1fd3a5bf29031
li x16, 0xd7517be4eea6f40c
li x17, 0x4d0f17ac16833fe1
li x18, 0x7d4ebc0e87f041f4
li x19, 0x74c89de83e77da62
li x20, 0x10a9baf35d5cef52
li x8, 0xb3180a25be276acc
fmv.d.x f13, x8
li x8, 0x79cc4e37f9f80c8c
fmv.d.x f14, x8
li x8, 0x9e03c21b2ae8a556
fmv.d.x f15, x8
li x8, 0x722c69f9ee8ed686
fmv.d.x f16, x8
li x8, 0xd7f32471d4dc60
fmv.d.x f17, x8
li x8, 0x80b992e848cc283e
fmv.d.x f18, x8
li x8, 0xb167908687fa8145
fmv.d.x f19, x8
li x8, 0x5e2162b623a58c8e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfca78e345fe3e622
sd x10, 0(x9)
li x10, 0xfac28fc6d4e86df5
sd x10, 8(x9)
li x10, 0xe7314aba5d1a7386
sd x10, 16(x9)
li x10, 0x4b8b9e8efb78de70
sd x10, 24(x9)
li x10, 0x62cf9d50dc9f3eba
sd x10, 32(x9)
li x10, 0x6d9304d598b60d5c
sd x10, 40(x9)
li x10, 0x44d4c4b6159eb8f9
sd x10, 48(x9)
li x10, 0x36d896d553bfeae5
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
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 11(x10)
csrrs x14, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x15, -380
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.s f16, f16
csrrs x19, fflags, x0
fltq.d x19, f14, f19
csrrs x20, fflags, x0
fsgnjn.d f15, f15, f14
csrrs x15, fflags, x0
sltiu x16, x13, 1438
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
c.nop
fmv.w.x f15, x16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x14
c.or x15, x13
rem x16, x18, x20
mulhu x19, x13, x14
srai x13, x18, 38
fnmadd.s f17, f19, f15, f17, dyn
csrrs x16, fflags, x0
csrrwi x19, cycle, 4
fcvt.w.d x16, f19, rup
csrrs x17, fflags, x0
csrrwi x15, instret, 29
c.or x14, x14
mulw x18, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x20, f14, f17
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1891635772 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2284600159 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x18, f19, f14
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x15, f16, f14
csrrs x17, fflags, x0
xori x20, x15, 1999
fence.i
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 9(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
mulw x13, x20, x19
fence.i
slti x18, x17, -250
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -1060
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x16, x19, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x14, x14, x18
fcvt.w.s x20, f18, rup
csrrs x14, fflags, x0
fcvt.d.s f14, f15
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1603156326 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3984092390 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.w x20, f14
csrrs x18, fflags, x0
c.srai x15, 63
divuw x16, x19, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x9)
fcvt.d.l f18, x16, rup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -19
fsub.d f14, f20, f20, rup
csrrs x17, fflags, x0
csrrsi x14, time, 1
li x11, 2415919059
c.ld x14, 0(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x17, x20, -491
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919058
c.sdsp x20, 16(sp)
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x15, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x14
c.ebreak
fence.i
fmadd.d f14, f18, f20, f20, rmm
csrrs x17, fflags, x0
fence.i
slliw x20, x17, 31
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x18, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f13, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x20
fdiv.s f15, f14, f14, rmm
csrrs x15, fflags, x0
fmv.x.d x18, f15
csrrs x19, fflags, x0
c.addi x17, 30
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fnmadd.s f19, f19, f14, f15, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f16, f19, f15
csrrs x20, fflags, x0
fence.i
fcvt.s.lu f14, x20, rdn
csrrs x14, fflags, x0
fence.i
c.lui x18, 0xfffed
fsub.s f16, f15, f13, dyn
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 12(x9)
li x10, 2415919054
lwu x17, 12(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 26
fsub.d f19, f18, f18, dyn
csrrs x20, fflags, x0
fence.i
c.add x14, x19
fcvt.s.l f16, x20, dyn
csrrs x14, fflags, x0
fle.s x20, f13, f13
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x19
c.nop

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