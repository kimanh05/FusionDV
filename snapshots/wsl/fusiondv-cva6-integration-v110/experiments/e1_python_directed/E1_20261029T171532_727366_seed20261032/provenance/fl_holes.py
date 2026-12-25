"""FL-019/004/050/052 targeted checks; no trace-diff claim."""
from .generator import DirectedCase, wrap

def fl_holes_case(index, rng):
    if index == 0:
        patterns = [0,0x80000000,0x3f800000,0xbf800000,0x7f800000,0xff800000,0x7fc00001,0x7f800001]
        body = "    .option norvc\n    csrw mie, zero\n    li t0, 0x6000\n    csrs mstatus, t0\n    csrw fcsr, zero\n    la s0, payload\n"
        for value in patterns:
            body += f"""
    li t1, 0x{value:08x}
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0x{0xffffffff00000000|value:016x}
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0x{0xffffffff00000000|value:016x}
    bne t2, t3, fail
"""
        body += "    csrr t0, fflags\n    bnez t0, fail\n    j pass\n"
        return DirectedCase('fl_holes_000_f32_payload_nanbox','fl_holes',wrap(body),
            {'fl_ids':['FL-019'],'testplan_ids':['TP-012'],'cov_ids':['COV-020'],
             'patterns':[hex(v) for v in patterns], 'checker':'exact FLW FLEN64 raw bits, FSW payload + adjacent sentinel, FSD boxed bits, fflags=0',
             'scope':'FP32 transfer and NaN boxing; no arithmetic or full trace comparison'})
    if index != 1:
        raise ValueError('fl_holes has exactly two scenarios')
    body = '    .option norvc\n    csrw mie, zero\n    csrw pmpcfg0, zero\n'
    # Eight implemented entries only. All unlocked; M accesses bypass them.
    body += '    li t0, 0x1f1f1f1f1f1f1f1f\n    csrw pmpcfg0, t0\n    csrr t1, pmpcfg0\n    bne t0, t1, fail\n'
    for entry in range(8):
        for value in [1,(1<<53)|1,(1<<54)|1,(1<<63)|1,((1<<64)-1)]:
            expected=value & ((1<<54)-1)
            body += f'    li t0, 0x{value:016x}\n    csrw pmpaddr{entry}, t0\n    csrr t1, pmpaddr{entry}\n    li t2, 0x{expected:016x}\n    bne t1, t2, fail\n'
    # OFF/TOR use even addresses: same value across Spike G=0 and DUT G=1.
    for cfg in [0,0x0f0f0f0f0f0f0f0f]:
        body += f'    li t0, 0x{cfg:016x}\n    csrw pmpcfg0, t0\n    csrr t1, pmpcfg0\n    bne t0, t1, fail\n'
        for entry in range(8):
            body += f'    li t0, 0x20000002\n    csrw pmpaddr{entry}, t0\n    csrr t1, pmpaddr{entry}\n    bne t1, t0, fail\n'
    body += '    csrw pmpcfg0, zero\n    j pass\n'
    return DirectedCase('fl_holes_001_pa56_pmp8','fl_holes',wrap(body),
        {'fl_ids':['FL-004','FL-050','FL-052'],'testplan_ids':['TP-003','TP-029'],
         'cov_ids':['COV-003','COV-057','COV-059'], 'implemented_entries':8,
         'checker':'exact 54-bit pmpaddr storage with NAPOT bit0=1; OFF/TOR even readback; all entries0..7',
         'limitations':'FL-050 requires16 entries, current binary config8; no closure of16-entry requirement. OFF/TOR odd-write bit0 hardwire not checked against Spike.'})
