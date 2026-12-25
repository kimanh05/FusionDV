# SDModel Transition Report

| Item | Value |
| --- | --- |
| Reference implementation | Spike |
| States | 261 |
| Transitions | 260 |
| Unique transitions | 185 |

## Instruction States

| Index | Opcode | Predicates | Instruction |
| --- | --- | --- | --- |
| 0 | `li` | neutral | `li x13, 0x7fffab7946726415` |
| 1 | `li` | neutral | `li x14, 0xb9a91a4bd734d363` |
| 2 | `li` | neutral | `li x15, 0x7ac7647db8a9cbe7` |
| 3 | `li` | neutral | `li x16, 0xe195fbfb748049f2` |
| 4 | `li` | neutral | `li x17, 0x61c96566030f9969` |
| 5 | `li` | neutral | `li x18, 0xf1aa507b7044f39e` |
| 6 | `li` | neutral | `li x19, 0x57b52d937b98d339` |
| 7 | `li` | neutral | `li x20, 0xc61338a5662658e3` |
| 8 | `li` | neutral | `li x8, 0x4e129484c02f3357` |
| 9 | `fmv.d.x` | neutral | `fmv.d.x f13, x8` |
| 10 | `li` | neutral | `li x8, 0xdeb7e32c90b833e7` |
| 11 | `fmv.d.x` | neutral | `fmv.d.x f14, x8` |
| 12 | `li` | neutral | `li x8, 0xa6e8f90bf0809fa1` |
| 13 | `fmv.d.x` | neutral | `fmv.d.x f15, x8` |
| 14 | `li` | neutral | `li x8, 0x2231e493aaf8db34` |
| 15 | `fmv.d.x` | neutral | `fmv.d.x f16, x8` |
| 16 | `li` | neutral | `li x8, 0xb3ff61c523c5e8f2` |
| 17 | `fmv.d.x` | neutral | `fmv.d.x f17, x8` |
| 18 | `li` | neutral | `li x8, 0x88b1c0034c8df08c` |
| 19 | `fmv.d.x` | neutral | `fmv.d.x f18, x8` |
| 20 | `li` | neutral | `li x8, 0xb922c79337634829` |
| 21 | `fmv.d.x` | neutral | `fmv.d.x f19, x8` |
| 22 | `li` | neutral | `li x8, 0xbf81638862b9fd07` |
| 23 | `fmv.d.x` | neutral | `fmv.d.x f20, x8` |
| 24 | `li` | neutral | `li x9, 0x8fffffb8` |
| 25 | `li` | neutral | `li x10, 0x69d59babd433ad30` |
| 26 | `sd` | `boundary_value:int-zero` | `sd x10, 0(x9)` |
| 27 | `li` | neutral | `li x10, 0xaa3770dd511fe2e6` |
| 28 | `sd` | `boundary_value:int-bitmask` | `sd x10, 8(x9)` |
| 29 | `li` | neutral | `li x10, 0x4b1a173ac24c1daf` |
| 30 | `sd` | `boundary_value:int-bitmask` | `sd x10, 16(x9)` |
| 31 | `li` | neutral | `li x10, 0x4b2fff510c538646` |
| 32 | `sd` | neutral | `sd x10, 24(x9)` |
| 33 | `li` | neutral | `li x10, 0x3dd00481fe50eddf` |
| 34 | `sd` | `boundary_value:int-bitmask` | `sd x10, 32(x9)` |
| 35 | `li` | neutral | `li x10, 0x41747a1584912914` |
| 36 | `sd` | neutral | `sd x10, 40(x9)` |
| 37 | `li` | neutral | `li x10, 0x6200f290c28e591b` |
| 38 | `sd` | neutral | `sd x10, 48(x9)` |
| 39 | `li` | neutral | `li x10, 0x7b29dd97c4bfc4f1` |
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
| 62 | `li` | neutral | `li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 63 | `c.lwsp` | `boundary_value:int-zero` | `c.lwsp x20, 0(sp)` |
| 64 | `li` | `boundary_value:int-zero` | `li x18, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 65 | `divuw` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `divuw x13, x19, x18` |
| 66 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 67 | `fmv.d.x` | neutral | `fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 68 | `fcvt.l.d` | `boundary_value:fp-snan` | `fcvt.l.d x16, f15, rmm # Post data-sensitive cleanup` |
| 69 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 70 | `fence` | `exception_trigger:ordering-cache-or-privileged` | `fence or, orw` |
| 71 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup` |
| 72 | `li` | `boundary_value:int-bitmask` | `li x8, 2147483648 # Pseudo instruction for data-sensitive setup` |
| 73 | `fmv.w.x` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask` | `fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 74 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x8, 0 # Pseudo instruction for data-sensitive setup` |
| 75 | `fmv.w.x` | `boundary_value:int-zero` | `fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 76 | `fle.s` | `boundary_value:fp-zero` | `fle.s x19, f15, f13 # Post data-sensitive cleanup` |
| 77 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 78 | `li` | neutral | `li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access` |
| 79 | `lb` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `lb x14, 10(x11)` |
| 80 | `li` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `li x18, -1 # SDModel boundary_value: integer boundary operand` |
| 81 | `or` | `boundary_value:int-minus-one` | `or x13, x18, x19` |
| 82 | `li` | `boundary_value:int-zero` | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 83 | `fmv.d.x` | neutral | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 84 | `fcvt.l.d` | `boundary_value:fp-snan` | `fcvt.l.d x19, f20, rtz # Post data-sensitive cleanup` |
| 85 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 86 | `fmaxm.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `fmaxm.d f20, f16, f13` |
| 87 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 88 | `fmadd.s` | `boundary_value:fp-zero` | `fmadd.s f13, f17, f13, f13, rdn` |
| 89 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 90 | `fmadd.s` | `boundary_value:fp-qnan` | `fmadd.s f17, f13, f14, f19, dyn` |
| 91 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 92 | `divuw` | neutral | `divuw x20, x20, x15` |
| 93 | `slliw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` | `slliw x20, x19, 14` |
| 94 | `rem` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `rem x17, x14, x18` |
| 95 | `li` | neutral | `li x8, 2139095041 # Pseudo instruction for data-sensitive setup` |
| 96 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 97 | `fcvt.w.s` | `boundary_value:fp-snan` | `fcvt.w.s x20, f13, dyn # Post data-sensitive cleanup` |
| 98 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 99 | `fmaxm.s` | `boundary_value:fp-qnan` | `fmaxm.s f17, f19, f18` |
| 100 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 101 | `li` | `boundary_value:int-zero` | `li x12, 2415919051` |
| 102 | `sw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `sw x19, 16(x12)` |
| 103 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 104 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 105 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 106 | `flt.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `flt.d x13, f15, f17 # Post data-sensitive cleanup` |
| 107 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 108 | `slt` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `slt x19, x13, x18` |
| 109 | `c.ebreak` | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` | `c.ebreak` |
| 110 | `li` | neutral | `li x8, 2415919039` |
| 111 | `lh` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `lh x14, 8(x8)` |
| 112 | `srl` | neutral | `srl x16, x16, x16` |
| 113 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand` |
| 114 | `c.addi16sp` | `boundary_value:int-bitmask` | `c.addi16sp sp, 16` |
| 115 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup` |
| 116 | `li` | neutral | `li x8, 166755498 # Pseudo instruction for data-sensitive setup` |
| 117 | `fmv.w.x` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal` | `fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 118 | `li` | neutral | `li x8, 1974363485 # Pseudo instruction for data-sensitive setup` |
| 119 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup` |
| 120 | `fdiv.s` | neutral | `fdiv.s f18, f15, f18, rdn # Post data-sensitive cleanup` |
| 121 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 122 | `slli` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `slli x16, x18, 39` |
| 123 | `mul` | `boundary_value:int-minus-one` | `mul x18, x15, x17` |
| 124 | `remw` | neutral | `remw x16, x16, x14` |
| 125 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 126 | `fmaxm.s` | `boundary_value:fp-zero` | `fmaxm.s f14, f20, f20` |
| 127 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 128 | `c.subw` | `boundary_value:int-zero` | `c.subw x13, x15` |
| 129 | `li` | neutral | `li x14, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 130 | `mul` | neutral | `mul x14, x14, x20` |
| 131 | `fcvt.lu.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` | `fcvt.lu.d x16, f13, rmm` |
| 132 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 133 | `c.slli` | `boundary_value:int-zero` | `c.slli x19, 45` |
| 134 | `li` | neutral | `li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 135 | `c.sw` | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.sw x13, 12(x12)` |
| 136 | `li` | neutral | `li x15, 6725879884230935946` |
| 137 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, mscratch, x15` |
| 138 | `c.li` | neutral | `c.li x20, -23` |
| 139 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 140 | `fsqrt.s` | `boundary_value:fp-snan`<br>`boundary_value:fp-zero` | `fsqrt.s f20, f13, dyn` |
| 141 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 142 | `rem` | `boundary_value:int-zero` | `rem x19, x20, x13` |
| 143 | `froundnx.s` | `boundary_value:fp-qnan` | `froundnx.s f17, f15, rmm` |
| 144 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 145 | `li` | `boundary_value:int-bitmask` | `li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 146 | `fcvt.d.wu` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `fcvt.d.wu f13, x14` |
| 147 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 148 | `c.li` | neutral | `c.li x19, 21` |
| 149 | `mulh` | `boundary_value:int-zero` | `mulh x16, x13, x18` |
| 150 | `c.nop` | neutral | `c.nop` |
| 151 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 152 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 153 | `li` | neutral | `li x8, 2415919035` |
| 154 | `lw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `lw x16, 2(x8)` |
| 155 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 156 | `mulhsu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `mulhsu x18, x17, x15` |
| 157 | `li` | `boundary_value:int-zero` | `li x10, 2415919070` |
| 158 | `c.lw` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.lw x14, 12(x10)` |
| 159 | `fcvt.l.s` | `boundary_value:fp-qnan` | `fcvt.l.s x20, f20, dyn` |
| 160 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 161 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 162 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 163 | `fclass.d` | `boundary_value:fp-qnan` | `fclass.d x15, f14 # Post data-sensitive cleanup` |
| 164 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 165 | `li` | neutral | `li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 166 | `fsd` | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fsd f19, 15(x11)` |
| 167 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 168 | `c.andi` | `boundary_value:int-bitmask` | `c.andi x15, -2` |
| 169 | `li` | neutral | `li x13, 13` |
| 170 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand` |
| 171 | `csrrw` | `exception_trigger:csr-access` | `csrrw x16, fflags, x13` |
| 172 | `slti` | neutral | `slti x17, x16, 1444` |
| 173 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 174 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 175 | `fcvt.w.s` | `boundary_value:fp-qnan` | `fcvt.w.s x14, f17, rdn # Post data-sensitive cleanup` |
| 176 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 177 | `srlw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `srlw x14, x18, x17` |
| 178 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` | `li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 179 | `fcvt.s.wu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `fcvt.s.wu f16, x17, rmm` |
| 180 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 181 | `li` | neutral | `li x20, 3171275624592645161` |
| 182 | `li` | `boundary_value:int-zero` | `li x20, 0 # SDModel boundary_value: integer boundary operand` |
| 183 | `csrrc` | `exception_trigger:csr-access` | `csrrc x18, mscratch, x20` |
| 184 | `c.addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `c.addiw x13, 28` |
| 185 | `fence.tso` | `exception_trigger:ordering-cache-or-privileged` | `fence.tso` |
| 186 | `xori` | neutral | `xori x18, x18, 591` |
| 187 | `fmadd.s` | `boundary_value:fp-zero` | `fmadd.s f15, f16, f16, f18, dyn` |
| 188 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 189 | `remu` | `boundary_value:int-bitmask` | `remu x16, x14, x13` |
| 190 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `li x15, -1 # SDModel boundary_value: integer boundary operand` |
| 191 | `mulh` | `boundary_value:int-minus-one` | `mulh x17, x15, x15` |
| 192 | `fcvt.l.d` | `boundary_value:fp-qnan` | `fcvt.l.d x13, f16, dyn` |
| 193 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 194 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 195 | `fnmsub.d` | neutral | `fnmsub.d f13, f19, f19, f19, rdn` |
| 196 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 197 | `c.andi` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `c.andi x13, -3` |
| 198 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup` |
| 199 | `li` | neutral | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 200 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup` |
| 201 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 202 | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup` |
| 203 | `feq.d` | `boundary_value:fp-subnormal` | `feq.d x13, f18, f19 # Post data-sensitive cleanup` |
| 204 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 205 | `fsub.s` | `boundary_value:fp-qnan` | `fsub.s f20, f13, f13, dyn` |
| 206 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 207 | `li` | neutral | `li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 208 | `c.swsp` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `c.swsp x20, 12(sp)` |
| 209 | `fsub.s` | neutral | `fsub.s f16, f13, f13, rmm` |
| 210 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 211 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 212 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 213 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 2147483648 # Pseudo instruction for data-sensitive setup` |
| 214 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 215 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x8, 0 # Pseudo instruction for data-sensitive setup` |
| 216 | `fmv.w.x` | `boundary_value:int-zero` | `fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 217 | `li` | `boundary_value:int-zero` | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 218 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 219 | `fmsub.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmsub.s f17, f15, f13, f20, rdn # Post data-sensitive cleanup` |
| 220 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 221 | `csrrci` | `exception_trigger:csr-access` | `csrrci x16, fcsr, 6` |
| 222 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `li x17, -9223372036854775808` |
| 223 | `li` | `boundary_value:int-minus-one` | `li x19, -1 # SDModel boundary_value: signed division overflow corner` |
| 224 | `remuw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `remuw x19, x17, x19` |
| 225 | `fsgnjx.s` | `boundary_value:fp-qnan` | `fsgnjx.s f20, f20, f16` |
| 226 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 227 | `csrrci` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrci x13, time, 9` |
| 228 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 229 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 230 | `fsqrt.d` | `boundary_value:fp-qnan` | `fsqrt.d f16, f20, rmm # Post data-sensitive cleanup` |
| 231 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 232 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup` |
| 233 | `li` | neutral | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 234 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 235 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 236 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 237 | `fnmadd.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fnmadd.d f14, f20, f16, f15, rup # Post data-sensitive cleanup` |
| 238 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 239 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 240 | `fmv.d.x` | `boundary_value:fp-subnormal` | `fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 241 | `fmax.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `fmax.d f14, f16, f13 # Post data-sensitive cleanup` |
| 242 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 243 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 244 | `fcvt.lu.d` | `boundary_value:fp-subnormal`<br>`boundary_value:int-zero` | `fcvt.lu.d x19, f20, rne` |
| 245 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 246 | `li` | `boundary_value:int-zero` | `li x18, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 247 | `divuw` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `divuw x16, x19, x18` |
| 248 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 249 | `c.sub` | `boundary_value:int-bitmask` | `c.sub x15, x13` |
| 250 | `fcvt.d.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fcvt.d.s f20, f13` |
| 251 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 252 | `froundnx.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `froundnx.d f18, f13, rup` |
| 253 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 254 | `li` | neutral | `li x11, 2415919055` |
| 255 | `fld` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fld f16, 13(x11)` |
| 256 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 257 | `fcvt.lu.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-minus-one` | `fcvt.lu.d x16, f13, rup` |
| 258 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 259 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup` |
| 260 | `li` | neutral | `li x8, 8388607 # Pseudo instruction for data-sensitive setup` |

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
| 61 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 62 | `li` | `c.lwsp` | neutral | `boundary_value:int-zero` |
| 63 | `c.lwsp` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 64 | `li` | `divuw` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` |
| 65 | `divuw` | `li` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | neutral |
| 66 | `li` | `fmv.d.x` | neutral | neutral |
| 67 | `fmv.d.x` | `fcvt.l.d` | neutral | `boundary_value:fp-snan` |
| 68 | `fcvt.l.d` | `csrrs` | `boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 69 | `csrrs` | `fence` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 70 | `fence` | `csrrw` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:csr-access` |
| 71 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 72 | `li` | `fmv.w.x` | `boundary_value:int-bitmask` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask` |
| 73 | `fmv.w.x` | `li` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 74 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 75 | `fmv.w.x` | `fle.s` | `boundary_value:int-zero` | `boundary_value:fp-zero` |
| 76 | `fle.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 77 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 78 | `li` | `lb` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 79 | `lb` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 80 | `li` | `or` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 81 | `or` | `li` | `boundary_value:int-minus-one` | `boundary_value:int-zero` |
| 82 | `li` | `fmv.d.x` | `boundary_value:int-zero` | neutral |
| 83 | `fmv.d.x` | `fcvt.l.d` | neutral | `boundary_value:fp-snan` |
| 84 | `fcvt.l.d` | `csrrs` | `boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 85 | `csrrs` | `fmaxm.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 86 | `fmaxm.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 87 | `csrrs` | `fmadd.s` | `exception_trigger:csr-access` | `boundary_value:fp-zero` |
| 88 | `fmadd.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 89 | `csrrs` | `fmadd.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 90 | `fmadd.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 91 | `csrrs` | `divuw` | `exception_trigger:csr-access` | neutral |
| 92 | `divuw` | `slliw` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` |
| 93 | `slliw` | `rem` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` |
| 94 | `rem` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | neutral |
| 95 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan` |
| 96 | `fmv.w.x` | `fcvt.w.s` | `boundary_value:fp-qnan` | `boundary_value:fp-snan` |
| 97 | `fcvt.w.s` | `csrrs` | `boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 98 | `csrrs` | `fmaxm.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 99 | `fmaxm.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 100 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 101 | `li` | `sw` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 102 | `sw` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:ordering-cache-or-privileged` |
| 103 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 104 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 105 | `fmv.d.x` | `flt.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 106 | `flt.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 107 | `csrrs` | `slt` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 108 | `slt` | `c.ebreak` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` |
| 109 | `c.ebreak` | `li` | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` | neutral |
| 110 | `li` | `lh` | neutral | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 111 | `lh` | `srl` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 112 | `srl` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 113 | `li` | `c.addi16sp` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask` |
| 114 | `c.addi16sp` | `csrrw` | `boundary_value:int-bitmask` | `exception_trigger:csr-access` |
| 115 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 116 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal` |
| 117 | `fmv.w.x` | `li` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal` | neutral |
| 118 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan` |
| 119 | `fmv.w.x` | `fdiv.s` | `boundary_value:fp-qnan` | neutral |
| 120 | `fdiv.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 121 | `csrrs` | `slli` | `exception_trigger:csr-access` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 122 | `slli` | `mul` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 123 | `mul` | `remw` | `boundary_value:int-minus-one` | neutral |
| 124 | `remw` | `fence.i` | neutral | `exception_trigger:ordering-cache-or-privileged` |
| 125 | `fence.i` | `fmaxm.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-zero` |
| 126 | `fmaxm.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 127 | `csrrs` | `c.subw` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 128 | `c.subw` | `li` | `boundary_value:int-zero` | neutral |
| 129 | `li` | `mul` | neutral | neutral |
| 130 | `mul` | `fcvt.lu.d` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` |
| 131 | `fcvt.lu.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` | `exception_trigger:csr-access` |
| 132 | `csrrs` | `c.slli` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 133 | `c.slli` | `li` | `boundary_value:int-zero` | neutral |
| 134 | `li` | `c.sw` | neutral | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 135 | `c.sw` | `li` | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 136 | `li` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 137 | `csrrs` | `c.li` | `exception_trigger:csr-access` | neutral |
| 138 | `c.li` | `fence.i` | neutral | `exception_trigger:ordering-cache-or-privileged` |
| 139 | `fence.i` | `fsqrt.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-snan`<br>`boundary_value:fp-zero` |
| 140 | `fsqrt.s` | `csrrs` | `boundary_value:fp-snan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 141 | `csrrs` | `rem` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 142 | `rem` | `froundnx.s` | `boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 143 | `froundnx.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 144 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 145 | `li` | `fcvt.d.wu` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` |
| 146 | `fcvt.d.wu` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `exception_trigger:csr-access` |
| 147 | `csrrs` | `c.li` | `exception_trigger:csr-access` | neutral |
| 148 | `c.li` | `mulh` | neutral | `boundary_value:int-zero` |
| 149 | `mulh` | `c.nop` | `boundary_value:int-zero` | neutral |
| 150 | `c.nop` | `fence.i` | neutral | `exception_trigger:ordering-cache-or-privileged` |
| 151 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 152 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 153 | `li` | `lw` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 154 | `lw` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 155 | `li` | `mulhsu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 156 | `mulhsu` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-zero` |
| 157 | `li` | `c.lw` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 158 | `c.lw` | `fcvt.l.s` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:fp-qnan` |
| 159 | `fcvt.l.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 160 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 161 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 162 | `fmv.d.x` | `fclass.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 163 | `fclass.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 164 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 165 | `li` | `fsd` | neutral | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 166 | `fsd` | `csrrs` | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 167 | `csrrs` | `c.andi` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 168 | `c.andi` | `li` | `boundary_value:int-bitmask` | neutral |
| 169 | `li` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 170 | `li` | `csrrw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `exception_trigger:csr-access` |
| 171 | `csrrw` | `slti` | `exception_trigger:csr-access` | neutral |
| 172 | `slti` | `li` | neutral | neutral |
| 173 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 174 | `fmv.w.x` | `fcvt.w.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-qnan` |
| 175 | `fcvt.w.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 176 | `csrrs` | `srlw` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 177 | `srlw` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` |
| 178 | `li` | `fcvt.s.wu` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 179 | `fcvt.s.wu` | `csrrs` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `exception_trigger:csr-access` |
| 180 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 181 | `li` | `li` | neutral | `boundary_value:int-zero` |
| 182 | `li` | `csrrc` | `boundary_value:int-zero` | `exception_trigger:csr-access` |
| 183 | `csrrc` | `c.addiw` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 184 | `c.addiw` | `fence.tso` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `exception_trigger:ordering-cache-or-privileged` |
| 185 | `fence.tso` | `xori` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 186 | `xori` | `fmadd.s` | neutral | `boundary_value:fp-zero` |
| 187 | `fmadd.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 188 | `csrrs` | `remu` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 189 | `remu` | `li` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 190 | `li` | `mulh` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:int-minus-one` |
| 191 | `mulh` | `fcvt.l.d` | `boundary_value:int-minus-one` | `boundary_value:fp-qnan` |
| 192 | `fcvt.l.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 193 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 194 | `fence.i` | `fnmsub.d` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 195 | `fnmsub.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 196 | `csrrs` | `c.andi` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 197 | `c.andi` | `csrrw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `exception_trigger:csr-access` |
| 198 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 199 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 200 | `fmv.d.x` | `li` | `boundary_value:fp-qnan` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 201 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 202 | `fmv.d.x` | `feq.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 203 | `feq.d` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 204 | `csrrs` | `fsub.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 205 | `fsub.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 206 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 207 | `li` | `c.swsp` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` |
| 208 | `c.swsp` | `fsub.s` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | neutral |
| 209 | `fsub.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 210 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 211 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 212 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 213 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` |
| 214 | `fmv.w.x` | `li` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 215 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 216 | `fmv.w.x` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 217 | `li` | `fmv.w.x` | `boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 218 | `fmv.w.x` | `fmsub.s` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 219 | `fmsub.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 220 | `csrrs` | `csrrci` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 221 | `csrrci` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 222 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 223 | `li` | `remuw` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 224 | `remuw` | `fsgnjx.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:fp-qnan` |
| 225 | `fsgnjx.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 226 | `csrrs` | `csrrci` | `exception_trigger:csr-access` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 227 | `csrrci` | `li` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | neutral |
| 228 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 229 | `fmv.d.x` | `fsqrt.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 230 | `fsqrt.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 231 | `csrrs` | `csrrw` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 232 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 233 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 234 | `fmv.d.x` | `li` | `boundary_value:fp-qnan` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 235 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 236 | `fmv.d.x` | `fnmadd.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 237 | `fnmadd.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 238 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 239 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 240 | `fmv.d.x` | `fmax.d` | `boundary_value:fp-subnormal` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 241 | `fmax.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 242 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 243 | `fence.i` | `fcvt.lu.d` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-subnormal`<br>`boundary_value:int-zero` |
| 244 | `fcvt.lu.d` | `csrrs` | `boundary_value:fp-subnormal`<br>`boundary_value:int-zero` | `exception_trigger:csr-access` |
| 245 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 246 | `li` | `divuw` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` |
| 247 | `divuw` | `li` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 248 | `li` | `c.sub` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask` |
| 249 | `c.sub` | `fcvt.d.s` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 250 | `fcvt.d.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 251 | `csrrs` | `froundnx.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 252 | `froundnx.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 253 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 254 | `li` | `fld` | neutral | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 255 | `fld` | `csrrs` | `boundary_value:fp-snan`<br>`boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 256 | `csrrs` | `fcvt.lu.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:int-minus-one` |
| 257 | `fcvt.lu.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-minus-one` | `exception_trigger:csr-access` |
| 258 | `csrrs` | `csrrw` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 259 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
