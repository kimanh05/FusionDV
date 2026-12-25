#!/usr/bin/env python3
"""Build a clean directed ELF for FCVT_W_D_x_zero: +0 and -0 in every static rounding mode."""
import sys
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import cva6_campaign_wt as wt
import cva6_wt_directed_fp as directed

TARGET = "cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_W_D_x_zero"
OUT = R / "r7/oracles/fcvt_w_d_zero"
OUT.mkdir(exist_ok=True)
cases = [dict(operand=op, boxed=True, rm=rm, frm="RNE") for op in ("0x0", "0x8000000000000000") for rm in ("RNE", "RTZ", "RDN", "RUP")]
print(directed.generate(OUT, TARGET, 30, wt.runner, wt.generators, wt.save,
                        dict(instruction="fcvt.w.d", cases=cases)))
