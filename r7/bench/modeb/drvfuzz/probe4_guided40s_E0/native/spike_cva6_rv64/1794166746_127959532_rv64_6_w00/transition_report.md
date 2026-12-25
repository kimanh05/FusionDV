# SDModel Transition Report

| Item | Value |
| --- | --- |
| Reference implementation | Spike |
| States | 239 |
| Transitions | 238 |
| Unique transitions | 169 |

## Instruction States

| Index | Opcode | Predicates | Instruction |
| --- | --- | --- | --- |
| 0 | `li` | neutral | `li x13, 0xb177ab88a48030a2` |
| 1 | `li` | neutral | `li x14, 0x2b89da66098710e3` |
| 2 | `li` | neutral | `li x15, 0xf44fc998729a6377` |
| 3 | `li` | neutral | `li x16, 0x666740e584a7876e` |
| 4 | `li` | neutral | `li x17, 0x7e1a1ef3f33d760a` |
| 5 | `li` | neutral | `li x18, 0x49ddb911fa989261` |
| 6 | `li` | neutral | `li x19, 0xc3710a726b15f3d0` |
| 7 | `li` | neutral | `li x20, 0xf26939cb6a7b8ad8` |
| 8 | `li` | neutral | `li x8, 0xd14452f36dedf8f1` |
| 9 | `fmv.d.x` | neutral | `fmv.d.x f13, x8` |
| 10 | `li` | neutral | `li x8, 0xfde7b3d47ca6c119` |
| 11 | `fmv.d.x` | neutral | `fmv.d.x f14, x8` |
| 12 | `li` | neutral | `li x8, 0xe9aa6ac654d1bd8c` |
| 13 | `fmv.d.x` | neutral | `fmv.d.x f15, x8` |
| 14 | `li` | neutral | `li x8, 0x49f0ef054be75e38` |
| 15 | `fmv.d.x` | neutral | `fmv.d.x f16, x8` |
| 16 | `li` | neutral | `li x8, 0x5a68a8ae90bf3a26` |
| 17 | `fmv.d.x` | neutral | `fmv.d.x f17, x8` |
| 18 | `li` | neutral | `li x8, 0x7107beba3766d84b` |
| 19 | `fmv.d.x` | neutral | `fmv.d.x f18, x8` |
| 20 | `li` | neutral | `li x8, 0x4e001f279868bf0c` |
| 21 | `fmv.d.x` | neutral | `fmv.d.x f19, x8` |
| 22 | `li` | neutral | `li x8, 0xf367378ff178362` |
| 23 | `fmv.d.x` | neutral | `fmv.d.x f20, x8` |
| 24 | `li` | neutral | `li x9, 0x8fffffb8` |
| 25 | `li` | neutral | `li x10, 0x53efc100977ee137` |
| 26 | `sd` | `boundary_value:int-zero` | `sd x10, 0(x9)` |
| 27 | `li` | neutral | `li x10, 0x8403d424988d020b` |
| 28 | `sd` | `boundary_value:int-bitmask` | `sd x10, 8(x9)` |
| 29 | `li` | neutral | `li x10, 0xe9acea2d62df6ab8` |
| 30 | `sd` | `boundary_value:int-bitmask` | `sd x10, 16(x9)` |
| 31 | `li` | neutral | `li x10, 0x59b587aaca95a429` |
| 32 | `sd` | neutral | `sd x10, 24(x9)` |
| 33 | `li` | neutral | `li x10, 0xbc79e388b28e5af5` |
| 34 | `sd` | `boundary_value:int-bitmask` | `sd x10, 32(x9)` |
| 35 | `li` | neutral | `li x10, 0xe2936084ae37e661` |
| 36 | `sd` | neutral | `sd x10, 40(x9)` |
| 37 | `li` | neutral | `li x10, 0xcb3f90faf484d37a` |
| 38 | `sd` | neutral | `sd x10, 48(x9)` |
| 39 | `li` | neutral | `li x10, 0xf4ed89f03dd2bb55` |
| 40 | `sd` | neutral | `sd x10, 56(x9)` |
| 41 | `li` | `boundary_value:int-zero` | `li x8, 0` |
| 42 | `li` | `boundary_value:int-zero` | `li x9, 0` |
| 43 | `li` | `boundary_value:int-zero` | `li x10, 0` |
| 44 | `li` | `boundary_value:int-zero` | `li x11, 0` |
| 45 | `li` | `boundary_value:int-zero` | `li x12, 0` |
| 46 | `li` | neutral | `li x18, -5993465014147685669` |
| 47 | `csrrs` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrs x18, dscratch1, x18` |
| 48 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 49 | `li` | `boundary_value:int-zero` | `li x8, 2415919064` |
| 50 | `lb` | neutral | `lb x16, 6(x8)` |
| 51 | `c.lui` | neutral | `c.lui x20, 0x1e` |
| 52 | `mulhsu` | neutral | `mulhsu x19, x13, x13` |
| 53 | `fcvt.d.w` | neutral | `fcvt.d.w f20, x15` |
| 54 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 55 | `li` | `boundary_value:int-zero` | `li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 56 | `c.lw` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.lw x13, 16(x11)` |
| 57 | `fdiv.d` | neutral | `fdiv.d f16, f17, f13, rtz` |
| 58 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 59 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 60 | `fmin.s` | neutral | `fmin.s f18, f18, f15` |
| 61 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 62 | `fmul.d` | neutral | `fmul.d f13, f16, f16, dyn` |
| 63 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 64 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 65 | `li` | neutral | `li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access` |
| 66 | `lhu` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `lhu x19, 14(x8)` |
| 67 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 68 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 69 | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `div x16, x14, x14` |
| 70 | `li` | `boundary_value:int-zero` | `li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 71 | `c.sw` | neutral | `c.sw x13, 12(x9)` |
| 72 | `li` | neutral | `li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 73 | `sd` | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `sd x20, 3(x11)` |
| 74 | `li` | `boundary_value:int-bitmask` | `li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 75 | `mul` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `mul x14, x13, x14` |
| 76 | `fcvt.s.wu` | neutral | `fcvt.s.wu f15, x20, rne` |
| 77 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 78 | `fmaxm.d` | `boundary_value:fp-qnan` | `fmaxm.d f13, f20, f18` |
| 79 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 80 | `fsgnjx.s` | `boundary_value:fp-zero` | `fsgnjx.s f17, f20, f13` |
| 81 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 82 | `remu` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` | `remu x16, x19, x16` |
| 83 | `fmax.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmax.s f13, f17, f13` |
| 84 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 85 | `srai` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `srai x18, x14, 40` |
| 86 | `fcvt.d.s` | neutral | `fcvt.d.s f19, f16` |
| 87 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 88 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 89 | `fli.s` | `boundary_value:fp-literal-constant` | `fli.s f15, 0.75` |
| 90 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 91 | `li` | `boundary_value:int-zero` | `li x18, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 92 | `rem` | `boundary_value:int-zero` | `rem x18, x20, x18` |
| 93 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x15, 1 # SDModel boundary_value: integer boundary operand` |
| 94 | `sltu` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `sltu x17, x15, x17` |
| 95 | `li` | neutral | `li x2, 2415919053` |
| 96 | `c.ldsp` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` | `c.ldsp x20, 8(sp)` |
| 97 | `li` | `boundary_value:int-zero` | `li x12, 2415919070` |
| 98 | `lhu` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `lhu x17, 11(x12)` |
| 99 | `fminm.d` | `boundary_value:fp-qnan` | `fminm.d f13, f16, f15` |
| 100 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 101 | `fltq.s` | `boundary_value:fp-zero` | `fltq.s x20, f19, f20` |
| 102 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 103 | `fleq.s` | `boundary_value:fp-zero` | `fleq.s x18, f16, f13` |
| 104 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 105 | `fmul.s` | `boundary_value:fp-qnan` | `fmul.s f17, f18, f16, rne` |
| 106 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 107 | `flt.s` | neutral | `flt.s x16, f16, f20` |
| 108 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 109 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup` |
| 110 | `li` | neutral | `li x8, 8388607 # Pseudo instruction for data-sensitive setup` |
| 111 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 112 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 113 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 114 | `fsgnj.s` | `boundary_value:fp-subnormal` | `fsgnj.s f15, f13, f15 # Post data-sensitive cleanup` |
| 115 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 116 | `csrrwi` | `exception_trigger:csr-access` | `csrrwi x18, fflags, 1` |
| 117 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` | `li x14, -9223372036854775808` |
| 118 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `li x17, -1 # SDModel boundary_value: signed division overflow corner` |
| 119 | `remu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `remu x19, x14, x17` |
| 120 | `fcvt.s.d` | `boundary_value:fp-qnan` | `fcvt.s.d f17, f14, rdn` |
| 121 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 122 | `fltq.d` | `boundary_value:fp-qnan` | `fltq.d x16, f17, f15` |
| 123 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 124 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 125 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 126 | `or` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `or x17, x15, x15` |
| 127 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 128 | `fsw` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fsw f15, 9(x8)` |
| 129 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 130 | `c.add` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` | `c.add x15, x13` |
| 131 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 132 | `srai` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `srai x13, x17, 0` |
| 133 | `fsgnjn.d` | `boundary_value:fp-qnan` | `fsgnjn.d f20, f15, f19` |
| 134 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 135 | `li` | `boundary_value:int-zero` | `li x16, 1124832980` |
| 136 | `csrrc` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrc x13, dcsr, x16` |
| 137 | `li` | `boundary_value:int-minus-one` | `li x20, -1 # SDModel boundary_value: integer boundary operand` |
| 138 | `addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `addiw x15, x20, -168` |
| 139 | `fsgnjn.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fsgnjn.s f15, f18, f14` |
| 140 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 141 | `fli.s` | `boundary_value:fp-literal-constant` | `fli.s f20, 2.5` |
| 142 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 143 | `fcvt.d.wu` | `boundary_value:fp-qnan` | `fcvt.d.wu f17, x20` |
| 144 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 145 | `fminm.d` | `boundary_value:fp-qnan` | `fminm.d f13, f15, f19` |
| 146 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 147 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 148 | `fmax.d` | `boundary_value:fp-qnan` | `fmax.d f14, f15, f20` |
| 149 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 150 | `sltu` | neutral | `sltu x13, x13, x16` |
| 151 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 152 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup` |
| 153 | `fsqrt.d` | `boundary_value:fp-snan` | `fsqrt.d f16, f19, dyn # Post data-sensitive cleanup` |
| 154 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 155 | `fsgnjx.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `fsgnjx.d f15, f16, f19` |
| 156 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 157 | `li` | `boundary_value:int-bitmask` | `li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 158 | `slli` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `slli x13, x18, 50` |
| 159 | `sub` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `sub x13, x14, x19` |
| 160 | `li` | `boundary_value:int-bitmask` | `li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 161 | `subw` | `boundary_value:int-bitmask` | `subw x15, x15, x18` |
| 162 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 163 | `flt.d` | `boundary_value:fp-qnan` | `flt.d x18, f18, f20` |
| 164 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 165 | `li` | `boundary_value:int-zero` | `li x19, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 166 | `rem` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `rem x16, x13, x19` |
| 167 | `c.addiw` | neutral | `c.addiw x15, -19` |
| 168 | `c.nop` | neutral | `c.nop` |
| 169 | `c.li` | neutral | `c.li x17, -25` |
| 170 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x20, 1 # SDModel boundary_value: integer boundary operand` |
| 171 | `fcvt.s.lu` | `boundary_value:fp-zero`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fcvt.s.lu f17, x20, rdn` |
| 172 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 173 | `fcvt.w.s` | neutral | `fcvt.w.s x16, f20, rtz` |
| 174 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 175 | `csrrsi` | `exception_trigger:csr-access` | `csrrsi x18, mtval, 10` |
| 176 | `slt` | `boundary_value:int-bitmask` | `slt x14, x16, x16` |
| 177 | `li` | neutral | `li x11, 2415919046` |
| 178 | `c.sw` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.sw x14, 4(x11)` |
| 179 | `fmaxm.s` | `boundary_value:fp-zero` | `fmaxm.s f15, f13, f13` |
| 180 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 181 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 182 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 183 | `fround.d` | `boundary_value:fp-qnan` | `fround.d f13, f13, dyn # Post data-sensitive cleanup` |
| 184 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 185 | `li` | neutral | `li x13, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 186 | `c.andi` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `c.andi x13, 1` |
| 187 | `divw` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `divw x19, x17, x18` |
| 188 | `li` | `boundary_value:int-bitmask` | `li x16, -9223372036854775807` |
| 189 | `csrrc` | `exception_trigger:csr-access` | `csrrc x16, mcause, x16` |
| 190 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand` |
| 191 | `xor` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `xor x18, x19, x15` |
| 192 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 193 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 194 | `flt.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `flt.d x18, f15, f19 # Post data-sensitive cleanup` |
| 195 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 196 | `li` | `boundary_value:int-zero` | `li x14, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 197 | `remuw` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `remuw x20, x17, x14` |
| 198 | `rem` | `boundary_value:int-zero` | `rem x17, x14, x17` |
| 199 | `fmul.s` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `fmul.s f13, f14, f19, rtz` |
| 200 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 201 | `li` | neutral | `li x11, 2415919066` |
| 202 | `c.sd` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.sd x14, 16(x11)` |
| 203 | `li` | neutral | `li x8, 2139095041 # Pseudo instruction for data-sensitive setup` |
| 204 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 205 | `fmv.x.w` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `fmv.x.w x19, f14 # Post data-sensitive cleanup` |
| 206 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 207 | `c.lui` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `c.lui x17, 0x2` |
| 208 | `li` | neutral | `li x2, 2415919068` |
| 209 | `c.swsp` | neutral | `c.swsp x18, 12(sp)` |
| 210 | `c.addi` | neutral | `c.addi x19, -27` |
| 211 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 212 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 213 | `froundnx.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `froundnx.d f13, f20, rup # Post data-sensitive cleanup` |
| 214 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 215 | `li` | neutral | `li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access` |
| 216 | `fsd` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fsd f13, 9(x12)` |
| 217 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 218 | `li` | `boundary_value:int-zero` | `li x17, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 219 | `divuw` | `boundary_value:int-zero` | `divuw x16, x17, x17` |
| 220 | `li` | `boundary_value:int-zero` | `li x17, 4148830977712304418` |
| 221 | `li` | neutral | `li x17, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 222 | `csrrw` | `exception_trigger:csr-access` | `csrrw x18, mtval, x17` |
| 223 | `fnmsub.d` | `boundary_value:fp-qnan` | `fnmsub.d f18, f15, f16, f15, rup` |
| 224 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 225 | `c.li` | neutral | `c.li x20, 11` |
| 226 | `li` | neutral | `li x9, 2415919039` |
| 227 | `c.lw` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.lw x14, 8(x9)` |
| 228 | `mulh` | neutral | `mulh x20, x20, x20` |
| 229 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 230 | `fcvt.s.w` | `boundary_value:fp-zero`<br>`boundary_value:int-zero` | `fcvt.s.w f13, x20, rup` |
| 231 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 232 | `srliw` | `boundary_value:int-zero` | `srliw x20, x20, 19` |
| 233 | `fmv.x.w` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-zero` | `fmv.x.w x20, f19` |
| 234 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 235 | `addi` | neutral | `addi x17, x15, 2009` |
| 236 | `li` | `boundary_value:int-zero` | `li x13, 0 # SDModel boundary_value: integer boundary operand` |
| 237 | `fcvt.s.l` | `boundary_value:int-zero` | `fcvt.s.l f17, x13, rmm` |
| 238 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |

## Transitions

| Index | From | To | From Predicates | To Predicates |
| --- | --- | --- | --- | --- |
| 0 | `li` | `li` | neutral | neutral |
| 1 | `li` | `li` | neutral | neutral |
| 2 | `li` | `li` | neutral | neutral |
| 3 | `li` | `li` | neutral | neutral |
| 4 | `li` | `li` | neutral | neutral |
| 5 | `li` | `li` | neutral | neutral |
| 6 | `li` | `li` | neutral | neutral |
| 7 | `li` | `li` | neutral | neutral |
| 8 | `li` | `fmv.d.x` | neutral | neutral |
| 9 | `fmv.d.x` | `li` | neutral | neutral |
| 10 | `li` | `fmv.d.x` | neutral | neutral |
| 11 | `fmv.d.x` | `li` | neutral | neutral |
| 12 | `li` | `fmv.d.x` | neutral | neutral |
| 13 | `fmv.d.x` | `li` | neutral | neutral |
| 14 | `li` | `fmv.d.x` | neutral | neutral |
| 15 | `fmv.d.x` | `li` | neutral | neutral |
| 16 | `li` | `fmv.d.x` | neutral | neutral |
| 17 | `fmv.d.x` | `li` | neutral | neutral |
| 18 | `li` | `fmv.d.x` | neutral | neutral |
| 19 | `fmv.d.x` | `li` | neutral | neutral |
| 20 | `li` | `fmv.d.x` | neutral | neutral |
| 21 | `fmv.d.x` | `li` | neutral | neutral |
| 22 | `li` | `fmv.d.x` | neutral | neutral |
| 23 | `fmv.d.x` | `li` | neutral | neutral |
| 24 | `li` | `li` | neutral | neutral |
| 25 | `li` | `sd` | neutral | `boundary_value:int-zero` |
| 26 | `sd` | `li` | `boundary_value:int-zero` | neutral |
| 27 | `li` | `sd` | neutral | `boundary_value:int-bitmask` |
| 28 | `sd` | `li` | `boundary_value:int-bitmask` | neutral |
| 29 | `li` | `sd` | neutral | `boundary_value:int-bitmask` |
| 30 | `sd` | `li` | `boundary_value:int-bitmask` | neutral |
| 31 | `li` | `sd` | neutral | neutral |
| 32 | `sd` | `li` | neutral | neutral |
| 33 | `li` | `sd` | neutral | `boundary_value:int-bitmask` |
| 34 | `sd` | `li` | `boundary_value:int-bitmask` | neutral |
| 35 | `li` | `sd` | neutral | neutral |
| 36 | `sd` | `li` | neutral | neutral |
| 37 | `li` | `sd` | neutral | neutral |
| 38 | `sd` | `li` | neutral | neutral |
| 39 | `li` | `sd` | neutral | neutral |
| 40 | `sd` | `li` | neutral | `boundary_value:int-zero` |
| 41 | `li` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 42 | `li` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 43 | `li` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 44 | `li` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 45 | `li` | `li` | `boundary_value:int-zero` | neutral |
| 46 | `li` | `csrrs` | neutral | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 47 | `csrrs` | `fence.i` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `exception_trigger:ordering-cache-or-privileged` |
| 48 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-zero` |
| 49 | `li` | `lb` | `boundary_value:int-zero` | neutral |
| 50 | `lb` | `c.lui` | neutral | neutral |
| 51 | `c.lui` | `mulhsu` | neutral | neutral |
| 52 | `mulhsu` | `fcvt.d.w` | neutral | neutral |
| 53 | `fcvt.d.w` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 54 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 55 | `li` | `c.lw` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 56 | `c.lw` | `fdiv.d` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 57 | `fdiv.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 58 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 59 | `fence.i` | `fmin.s` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 60 | `fmin.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 61 | `csrrs` | `fmul.d` | `exception_trigger:csr-access` | neutral |
| 62 | `fmul.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 63 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 64 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 65 | `li` | `lhu` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 66 | `lhu` | `fence.i` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:ordering-cache-or-privileged` |
| 67 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 68 | `fence.i` | `div` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 69 | `div` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-zero` |
| 70 | `li` | `c.sw` | `boundary_value:int-zero` | neutral |
| 71 | `c.sw` | `li` | neutral | neutral |
| 72 | `li` | `sd` | neutral | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 73 | `sd` | `li` | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:int-bitmask` |
| 74 | `li` | `mul` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 75 | `mul` | `fcvt.s.wu` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 76 | `fcvt.s.wu` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 77 | `csrrs` | `fmaxm.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 78 | `fmaxm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 79 | `csrrs` | `fsgnjx.s` | `exception_trigger:csr-access` | `boundary_value:fp-zero` |
| 80 | `fsgnjx.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 81 | `csrrs` | `remu` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` |
| 82 | `remu` | `fmax.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 83 | `fmax.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 84 | `csrrs` | `srai` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 85 | `srai` | `fcvt.d.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 86 | `fcvt.d.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 87 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 88 | `fence.i` | `fli.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-literal-constant` |
| 89 | `fli.s` | `csrrs` | `boundary_value:fp-literal-constant` | `exception_trigger:csr-access` |
| 90 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 91 | `li` | `rem` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 92 | `rem` | `li` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 93 | `li` | `sltu` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 94 | `sltu` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 95 | `li` | `c.ldsp` | neutral | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` |
| 96 | `c.ldsp` | `li` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` | `boundary_value:int-zero` |
| 97 | `li` | `lhu` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 98 | `lhu` | `fminm.d` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:fp-qnan` |
| 99 | `fminm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 100 | `csrrs` | `fltq.s` | `exception_trigger:csr-access` | `boundary_value:fp-zero` |
| 101 | `fltq.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 102 | `csrrs` | `fleq.s` | `exception_trigger:csr-access` | `boundary_value:fp-zero` |
| 103 | `fleq.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 104 | `csrrs` | `fmul.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 105 | `fmul.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 106 | `csrrs` | `flt.s` | `exception_trigger:csr-access` | neutral |
| 107 | `flt.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 108 | `csrrs` | `csrrw` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 109 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 110 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 111 | `fmv.w.x` | `li` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 112 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 113 | `fmv.w.x` | `fsgnj.s` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 114 | `fsgnj.s` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 115 | `csrrs` | `csrrwi` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 116 | `csrrwi` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` |
| 117 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` |
| 118 | `li` | `remu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 119 | `remu` | `fcvt.s.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 120 | `fcvt.s.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 121 | `csrrs` | `fltq.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 122 | `fltq.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 123 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 124 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 125 | `li` | `or` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 126 | `or` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 127 | `li` | `fsw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 128 | `fsw` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 129 | `csrrs` | `c.add` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` |
| 130 | `c.add` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` | `exception_trigger:ordering-cache-or-privileged` |
| 131 | `fence.i` | `srai` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 132 | `srai` | `fsgnjn.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 133 | `fsgnjn.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 134 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 135 | `li` | `csrrc` | `boundary_value:int-zero` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 136 | `csrrc` | `li` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `boundary_value:int-minus-one` |
| 137 | `li` | `addiw` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 138 | `addiw` | `fsgnjn.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 139 | `fsgnjn.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 140 | `csrrs` | `fli.s` | `exception_trigger:csr-access` | `boundary_value:fp-literal-constant` |
| 141 | `fli.s` | `csrrs` | `boundary_value:fp-literal-constant` | `exception_trigger:csr-access` |
| 142 | `csrrs` | `fcvt.d.wu` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 143 | `fcvt.d.wu` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 144 | `csrrs` | `fminm.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 145 | `fminm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 146 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 147 | `fence.i` | `fmax.d` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan` |
| 148 | `fmax.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 149 | `csrrs` | `sltu` | `exception_trigger:csr-access` | neutral |
| 150 | `sltu` | `li` | neutral | neutral |
| 151 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 152 | `fmv.d.x` | `fsqrt.d` | `boundary_value:fp-qnan` | `boundary_value:fp-snan` |
| 153 | `fsqrt.d` | `csrrs` | `boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 154 | `csrrs` | `fsgnjx.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 155 | `fsgnjx.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 156 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 157 | `li` | `slli` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 158 | `slli` | `sub` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 159 | `sub` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask` |
| 160 | `li` | `subw` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask` |
| 161 | `subw` | `fence.i` | `boundary_value:int-bitmask` | `exception_trigger:ordering-cache-or-privileged` |
| 162 | `fence.i` | `flt.d` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan` |
| 163 | `flt.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 164 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 165 | `li` | `rem` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` |
| 166 | `rem` | `c.addiw` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | neutral |
| 167 | `c.addiw` | `c.nop` | neutral | neutral |
| 168 | `c.nop` | `c.li` | neutral | neutral |
| 169 | `c.li` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 170 | `li` | `fcvt.s.lu` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-zero`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 171 | `fcvt.s.lu` | `csrrs` | `boundary_value:fp-zero`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:csr-access` |
| 172 | `csrrs` | `fcvt.w.s` | `exception_trigger:csr-access` | neutral |
| 173 | `fcvt.w.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 174 | `csrrs` | `csrrsi` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 175 | `csrrsi` | `slt` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 176 | `slt` | `li` | `boundary_value:int-bitmask` | neutral |
| 177 | `li` | `c.sw` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 178 | `c.sw` | `fmaxm.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:fp-zero` |
| 179 | `fmaxm.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 180 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 181 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 182 | `fmv.d.x` | `fround.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 183 | `fround.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 184 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 185 | `li` | `c.andi` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 186 | `c.andi` | `divw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` |
| 187 | `divw` | `li` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `boundary_value:int-bitmask` |
| 188 | `li` | `csrrc` | `boundary_value:int-bitmask` | `exception_trigger:csr-access` |
| 189 | `csrrc` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 190 | `li` | `xor` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 191 | `xor` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | neutral |
| 192 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 193 | `fmv.d.x` | `flt.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 194 | `flt.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 195 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 196 | `li` | `remuw` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` |
| 197 | `remuw` | `rem` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `boundary_value:int-zero` |
| 198 | `rem` | `fmul.s` | `boundary_value:int-zero` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` |
| 199 | `fmul.s` | `csrrs` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 200 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 201 | `li` | `c.sd` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 202 | `c.sd` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 203 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 204 | `fmv.w.x` | `fmv.x.w` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 205 | `fmv.x.w` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `exception_trigger:csr-access` |
| 206 | `csrrs` | `c.lui` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 207 | `c.lui` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | neutral |
| 208 | `li` | `c.swsp` | neutral | neutral |
| 209 | `c.swsp` | `c.addi` | neutral | neutral |
| 210 | `c.addi` | `li` | neutral | neutral |
| 211 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 212 | `fmv.d.x` | `froundnx.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 213 | `froundnx.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 214 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 215 | `li` | `fsd` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 216 | `fsd` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 217 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 218 | `li` | `divuw` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 219 | `divuw` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 220 | `li` | `li` | `boundary_value:int-zero` | neutral |
| 221 | `li` | `csrrw` | neutral | `exception_trigger:csr-access` |
| 222 | `csrrw` | `fnmsub.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 223 | `fnmsub.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 224 | `csrrs` | `c.li` | `exception_trigger:csr-access` | neutral |
| 225 | `c.li` | `li` | neutral | neutral |
| 226 | `li` | `c.lw` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 227 | `c.lw` | `mulh` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 228 | `mulh` | `fence.i` | neutral | `exception_trigger:ordering-cache-or-privileged` |
| 229 | `fence.i` | `fcvt.s.w` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-zero`<br>`boundary_value:int-zero` |
| 230 | `fcvt.s.w` | `csrrs` | `boundary_value:fp-zero`<br>`boundary_value:int-zero` | `exception_trigger:csr-access` |
| 231 | `csrrs` | `srliw` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 232 | `srliw` | `fmv.x.w` | `boundary_value:int-zero` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-zero` |
| 233 | `fmv.x.w` | `csrrs` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-zero` | `exception_trigger:csr-access` |
| 234 | `csrrs` | `addi` | `exception_trigger:csr-access` | neutral |
| 235 | `addi` | `li` | neutral | `boundary_value:int-zero` |
| 236 | `li` | `fcvt.s.l` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 237 | `fcvt.s.l` | `csrrs` | `boundary_value:int-zero` | `exception_trigger:csr-access` |
