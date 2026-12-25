# SDModel Transition Report

| Item | Value |
| --- | --- |
| Reference implementation | Spike |
| States | 249 |
| Transitions | 248 |
| Unique transitions | 178 |

## Instruction States

| Index | Opcode | Predicates | Instruction |
| --- | --- | --- | --- |
| 0 | `li` | neutral | `li x13, 0xaba77ca7c7b2cfcd` |
| 1 | `li` | neutral | `li x14, 0x38dd8cbe7dfb385e` |
| 2 | `li` | neutral | `li x15, 0x5f25ee044e04bac` |
| 3 | `li` | neutral | `li x16, 0x93f7336a29bbefd8` |
| 4 | `li` | neutral | `li x17, 0x1f8bdff068c15e6e` |
| 5 | `li` | neutral | `li x18, 0x1053d4cf4a6e5395` |
| 6 | `li` | neutral | `li x19, 0xc19a97b5c56c0e99` |
| 7 | `li` | neutral | `li x20, 0x4c3e15e878f64c8b` |
| 8 | `li` | neutral | `li x8, 0x848710d732e61ae6` |
| 9 | `fmv.d.x` | neutral | `fmv.d.x f13, x8` |
| 10 | `li` | neutral | `li x8, 0x87ebd1bb5178653c` |
| 11 | `fmv.d.x` | neutral | `fmv.d.x f14, x8` |
| 12 | `li` | neutral | `li x8, 0x7c030c010180fc90` |
| 13 | `fmv.d.x` | neutral | `fmv.d.x f15, x8` |
| 14 | `li` | neutral | `li x8, 0x47eab25058aa7a5e` |
| 15 | `fmv.d.x` | neutral | `fmv.d.x f16, x8` |
| 16 | `li` | neutral | `li x8, 0x51dde490ca3fb8b` |
| 17 | `fmv.d.x` | neutral | `fmv.d.x f17, x8` |
| 18 | `li` | neutral | `li x8, 0xafa6d59b1d36fb1` |
| 19 | `fmv.d.x` | neutral | `fmv.d.x f18, x8` |
| 20 | `li` | neutral | `li x8, 0x5fa885892a4756ee` |
| 21 | `fmv.d.x` | neutral | `fmv.d.x f19, x8` |
| 22 | `li` | neutral | `li x8, 0x6e606856ad93e28d` |
| 23 | `fmv.d.x` | neutral | `fmv.d.x f20, x8` |
| 24 | `li` | neutral | `li x9, 0x8fffffb8` |
| 25 | `li` | neutral | `li x10, 0xccfedc0f60ec5b23` |
| 26 | `sd` | `boundary_value:int-zero` | `sd x10, 0(x9)` |
| 27 | `li` | neutral | `li x10, 0xdbc47c7f1bee1bb9` |
| 28 | `sd` | `boundary_value:int-bitmask` | `sd x10, 8(x9)` |
| 29 | `li` | neutral | `li x10, 0xea9098fc06fd1e74` |
| 30 | `sd` | `boundary_value:int-bitmask` | `sd x10, 16(x9)` |
| 31 | `li` | neutral | `li x10, 0xd3a4e0f96c9e1d33` |
| 32 | `sd` | neutral | `sd x10, 24(x9)` |
| 33 | `li` | neutral | `li x10, 0x8f5e4cc59f950d94` |
| 34 | `sd` | `boundary_value:int-bitmask` | `sd x10, 32(x9)` |
| 35 | `li` | neutral | `li x10, 0xac4bc52e27e6e284` |
| 36 | `sd` | neutral | `sd x10, 40(x9)` |
| 37 | `li` | neutral | `li x10, 0xcc472c93c5db5a86` |
| 38 | `sd` | neutral | `sd x10, 48(x9)` |
| 39 | `li` | neutral | `li x10, 0x99a3952ec26c2883` |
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
| 62 | `fminm.s` | neutral | `fminm.s f20, f17, f14` |
| 63 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 64 | `li` | `boundary_value:int-zero` | `li x19, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 65 | `remuw` | `boundary_value:int-zero` | `remuw x13, x19, x19` |
| 66 | `c.slli` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `c.slli x17, 53` |
| 67 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 68 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 69 | `addw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` | `addw x14, x13, x20` |
| 70 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `li x19, -9223372036854775808` |
| 71 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` | `li x13, -1 # SDModel boundary_value: signed division overflow corner` |
| 72 | `divu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `divu x20, x19, x13` |
| 73 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 74 | `fmv.d.x` | neutral | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 75 | `fcvt.d.s` | `boundary_value:fp-subnormal` | `fcvt.d.s f14, f13 # Post data-sensitive cleanup` |
| 76 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 77 | `srlw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `srlw x20, x13, x17` |
| 78 | `li` | `boundary_value:int-bitmask` | `li x17, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 79 | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `mulw x15, x17, x19` |
| 80 | `sll` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `sll x19, x17, x19` |
| 81 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup` |
| 82 | `li` | neutral | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 83 | `fmv.d.x` | neutral | `fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 84 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 85 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup` |
| 86 | `fnmsub.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fnmsub.d f15, f16, f18, f14, rtz # Post data-sensitive cleanup` |
| 87 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 88 | `li` | `boundary_value:int-minus-one` | `li x17, -1 # SDModel boundary_value: integer boundary operand` |
| 89 | `and` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `and x17, x17, x14` |
| 90 | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `div x14, x18, x17` |
| 91 | `fsgnjn.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fsgnjn.d f20, f15, f18` |
| 92 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 93 | `fcvt.d.l` | `boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fcvt.d.l f18, x17, rmm` |
| 94 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 95 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 96 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 97 | `c.sub` | `boundary_value:int-bitmask` | `c.sub x15, x14` |
| 98 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 99 | `li` | neutral | `li x16, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 100 | `srai` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `srai x13, x16, 8` |
| 101 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 102 | `li` | neutral | `li x2, 2415919041` |
| 103 | `c.ldsp` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` | `c.ldsp x18, 0(sp)` |
| 104 | `fminm.s` | `boundary_value:fp-zero` | `fminm.s f18, f14, f15` |
| 105 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 106 | `addw` | neutral | `addw x13, x13, x13` |
| 107 | `fcvt.lu.d` | `boundary_value:fp-qnan` | `fcvt.lu.d x13, f14, dyn` |
| 108 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 109 | `li` | neutral | `li x2, 2415919042` |
| 110 | `c.sdsp` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `c.sdsp x15, 0(sp)` |
| 111 | `fcvt.l.d` | neutral | `fcvt.l.d x20, f19, dyn` |
| 112 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 113 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 114 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 115 | `fround.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fround.s f20, f16, rmm # Post data-sensitive cleanup` |
| 116 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 117 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 118 | `fmv.x.d` | `boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.x.d x16, f13` |
| 119 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 120 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 121 | `ori` | `boundary_value:int-bitmask` | `ori x17, x13, -464` |
| 122 | `remuw` | neutral | `remuw x16, x16, x15` |
| 123 | `c.or` | `boundary_value:int-bitmask` | `c.or x14, x13` |
| 124 | `c.mv` | `boundary_value:int-bitmask` | `c.mv x14, x15` |
| 125 | `c.add` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `c.add x17, x20` |
| 126 | `c.mv` | `boundary_value:int-bitmask` | `c.mv x19, x13` |
| 127 | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `mulw x16, x19, x14` |
| 128 | `flt.s` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `flt.s x20, f14, f13` |
| 129 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 130 | `fli.s` | `boundary_value:fp-literal-constant` | `fli.s f20, 1.0` |
| 131 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 132 | `fleq.d` | `boundary_value:fp-qnan` | `fleq.d x18, f16, f15` |
| 133 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 134 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 135 | `divw` | neutral | `divw x15, x20, x17` |
| 136 | `fcvt.d.s` | `boundary_value:fp-zero` | `fcvt.d.s f14, f15` |
| 137 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 138 | `li` | neutral | `li x8, 2139095040 # Pseudo instruction for data-sensitive setup` |
| 139 | `fmv.w.x` | neutral | `fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 140 | `li` | neutral | `li x8, 4286578688 # Pseudo instruction for data-sensitive setup` |
| 141 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 142 | `fmax.s` | `boundary_value:fp-infinity` | `fmax.s f14, f17, f14 # Post data-sensitive cleanup` |
| 143 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 144 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup` |
| 145 | `li` | neutral | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 146 | `fmv.d.x` | `boundary_value:fp-snan` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 147 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 148 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 149 | `flt.d` | `boundary_value:fp-subnormal` | `flt.d x20, f13, f17 # Post data-sensitive cleanup` |
| 150 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 151 | `li` | neutral | `li x18, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 152 | `sll` | `boundary_value:int-zero` | `sll x15, x18, x15` |
| 153 | `remu` | `boundary_value:int-zero` | `remu x13, x20, x20` |
| 154 | `remuw` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `remuw x19, x20, x14` |
| 155 | `srlw` | `boundary_value:int-zero` | `srlw x17, x13, x19` |
| 156 | `fcvt.wu.s` | `boundary_value:int-zero` | `fcvt.wu.s x17, f19, dyn` |
| 157 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 158 | `li` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `li x13, -1 # SDModel boundary_value: integer boundary operand` |
| 159 | `or` | `boundary_value:int-minus-one` | `or x18, x13, x17` |
| 160 | `li` | neutral | `li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 161 | `fsw` | `boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fsw f17, 9(x11)` |
| 162 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 163 | `c.lui` | `boundary_value:int-minus-one` | `c.lui x18, 0xffff3` |
| 164 | `fmaxm.s` | `boundary_value:fp-infinity`<br>`boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `fmaxm.s f17, f15, f14` |
| 165 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 166 | `c.addi` | `boundary_value:int-minus-one` | `c.addi x17, -19` |
| 167 | `c.srai` | neutral | `c.srai x14, 60` |
| 168 | `fcvt.w.s` | `boundary_value:fp-qnan` | `fcvt.w.s x18, f13, rtz` |
| 169 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 170 | `subw` | neutral | `subw x18, x19, x16` |
| 171 | `li` | neutral | `li x15, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 172 | `sub` | `boundary_value:int-zero` | `sub x16, x15, x14` |
| 173 | `li` | `boundary_value:int-minus-one` | `li x13, 135` |
| 174 | `csrrc` | `exception_trigger:csr-access` | `csrrc x19, fcsr, x13` |
| 175 | `li` | `boundary_value:int-zero` | `li x14, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 176 | `remu` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `remu x17, x20, x14` |
| 177 | `slti` | `boundary_value:int-zero` | `slti x20, x17, 285` |
| 178 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x16, 1 # SDModel boundary_value: integer boundary operand` |
| 179 | `addw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `addw x19, x16, x19` |
| 180 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup` |
| 181 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 182 | `fmv.d.x` | `boundary_value:fp-subnormal` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 183 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 184 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup` |
| 185 | `fnmadd.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fnmadd.d f19, f13, f18, f15, dyn # Post data-sensitive cleanup` |
| 186 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 187 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 188 | `fmv.w.x` | `boundary_value:fp-infinity`<br>`boundary_value:fp-qnan` | `fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 189 | `flt.s` | `boundary_value:fp-qnan` | `flt.s x17, f14, f16 # Post data-sensitive cleanup` |
| 190 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 191 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 192 | `fcvt.w.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fcvt.w.s x16, f20, dyn` |
| 193 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 194 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x13, 1 # SDModel boundary_value: integer boundary operand` |
| 195 | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `mulw x20, x13, x18` |
| 196 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 197 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 198 | `li` | neutral | `li x8, -4596366724665708010 # Pseudo instruction for data-sensitive setup` |
| 199 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 200 | `fmax.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmax.d f18, f20, f15 # Post data-sensitive cleanup` |
| 201 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 202 | `li` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `li x14, -1 # SDModel boundary_value: integer boundary operand` |
| 203 | `c.addw` | `boundary_value:int-minus-one` | `c.addw x14, x14` |
| 204 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 205 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 206 | `fsgnjn.s` | `boundary_value:fp-qnan` | `fsgnjn.s f13, f17, f13 # Post data-sensitive cleanup` |
| 207 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 208 | `li` | neutral | `li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access` |
| 209 | `c.sdsp` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `c.sdsp x13, 8(sp)` |
| 210 | `fadd.s` | `boundary_value:fp-qnan` | `fadd.s f14, f14, f18, rne` |
| 211 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 212 | `fleq.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fleq.s x16, f20, f13` |
| 213 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 214 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 215 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 216 | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `mulw x19, x17, x16` |
| 217 | `fmsub.d` | `boundary_value:fp-qnan` | `fmsub.d f15, f14, f13, f13, rne` |
| 218 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 219 | `li` | `boundary_value:int-zero` | `li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 220 | `fld` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fld f18, 0(x10)` |
| 221 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 222 | `fsgnj.s` | `boundary_value:fp-qnan` | `fsgnj.s f14, f17, f14` |
| 223 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 224 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 225 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 226 | `fcvt.d.s` | `boundary_value:fp-zero` | `fcvt.d.s f15, f13 # Post data-sensitive cleanup` |
| 227 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 228 | `fcvt.l.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `fcvt.l.d x15, f13, rup` |
| 229 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 230 | `fminm.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fminm.s f20, f16, f15` |
| 231 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 232 | `c.li` | `boundary_value:int-bitmask` | `c.li x13, -13` |
| 233 | `li` | `boundary_value:int-zero` | `li x12, 2415919043` |
| 234 | `c.sw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.sw x15, 16(x12)` |
| 235 | `li` | neutral | `li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 236 | `c.swsp` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `c.swsp x16, 4(sp)` |
| 237 | `fleq.d` | `boundary_value:fp-qnan` | `fleq.d x13, f13, f16` |
| 238 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 239 | `li` | neutral | `li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access` |
| 240 | `lbu` | `boundary_value:int-bitmask` | `lbu x20, 6(x12)` |
| 241 | `fmin.s` | `boundary_value:fp-qnan` | `fmin.s f16, f18, f20` |
| 242 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 243 | `fnmsub.s` | `boundary_value:fp-qnan` | `fnmsub.s f20, f20, f20, f20, rmm` |
| 244 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 245 | `csrrwi` | `exception_trigger:csr-access` | `csrrwi x13, fflags, 26` |
| 246 | `li` | `boundary_value:int-zero` | `li x19, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 247 | `fcvt.d.w` | `boundary_value:fp-qnan` | `fcvt.d.w f17, x19` |
| 248 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |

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
| 61 | `csrrs` | `fminm.s` | `exception_trigger:csr-access` | neutral |
| 62 | `fminm.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 63 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 64 | `li` | `remuw` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 65 | `remuw` | `c.slli` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 66 | `c.slli` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:ordering-cache-or-privileged` |
| 67 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 68 | `li` | `addw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` |
| 69 | `addw` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 70 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` |
| 71 | `li` | `divu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 72 | `divu` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | neutral |
| 73 | `li` | `fmv.d.x` | neutral | neutral |
| 74 | `fmv.d.x` | `fcvt.d.s` | neutral | `boundary_value:fp-subnormal` |
| 75 | `fcvt.d.s` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 76 | `csrrs` | `srlw` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 77 | `srlw` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask` |
| 78 | `li` | `mulw` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 79 | `mulw` | `sll` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 80 | `sll` | `csrrw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:csr-access` |
| 81 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 82 | `li` | `fmv.d.x` | neutral | neutral |
| 83 | `fmv.d.x` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 84 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 85 | `fmv.d.x` | `fnmsub.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 86 | `fnmsub.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 87 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-minus-one` |
| 88 | `li` | `and` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` |
| 89 | `and` | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 90 | `div` | `fsgnjn.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 91 | `fsgnjn.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 92 | `csrrs` | `fcvt.d.l` | `exception_trigger:csr-access` | `boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 93 | `fcvt.d.l` | `csrrs` | `boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:csr-access` |
| 94 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 95 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 96 | `li` | `c.sub` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask` |
| 97 | `c.sub` | `fence.i` | `boundary_value:int-bitmask` | `exception_trigger:ordering-cache-or-privileged` |
| 98 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 99 | `li` | `srai` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 100 | `srai` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:ordering-cache-or-privileged` |
| 101 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 102 | `li` | `c.ldsp` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` |
| 103 | `c.ldsp` | `fminm.s` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` | `boundary_value:fp-zero` |
| 104 | `fminm.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 105 | `csrrs` | `addw` | `exception_trigger:csr-access` | neutral |
| 106 | `addw` | `fcvt.lu.d` | neutral | `boundary_value:fp-qnan` |
| 107 | `fcvt.lu.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 108 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 109 | `li` | `c.sdsp` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` |
| 110 | `c.sdsp` | `fcvt.l.d` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | neutral |
| 111 | `fcvt.l.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 112 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 113 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 114 | `fmv.w.x` | `fround.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 115 | `fround.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 116 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 117 | `fence.i` | `fmv.x.d` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 118 | `fmv.x.d` | `csrrs` | `boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:csr-access` |
| 119 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 120 | `li` | `ori` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:int-bitmask` |
| 121 | `ori` | `remuw` | `boundary_value:int-bitmask` | neutral |
| 122 | `remuw` | `c.or` | neutral | `boundary_value:int-bitmask` |
| 123 | `c.or` | `c.mv` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask` |
| 124 | `c.mv` | `c.add` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 125 | `c.add` | `c.mv` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask` |
| 126 | `c.mv` | `mulw` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 127 | `mulw` | `flt.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` |
| 128 | `flt.s` | `csrrs` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 129 | `csrrs` | `fli.s` | `exception_trigger:csr-access` | `boundary_value:fp-literal-constant` |
| 130 | `fli.s` | `csrrs` | `boundary_value:fp-literal-constant` | `exception_trigger:csr-access` |
| 131 | `csrrs` | `fleq.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 132 | `fleq.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 133 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 134 | `fence.i` | `divw` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 135 | `divw` | `fcvt.d.s` | neutral | `boundary_value:fp-zero` |
| 136 | `fcvt.d.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 137 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 138 | `li` | `fmv.w.x` | neutral | neutral |
| 139 | `fmv.w.x` | `li` | neutral | neutral |
| 140 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 141 | `fmv.w.x` | `fmax.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-infinity` |
| 142 | `fmax.s` | `csrrs` | `boundary_value:fp-infinity` | `exception_trigger:csr-access` |
| 143 | `csrrs` | `csrrw` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 144 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 145 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-snan` |
| 146 | `fmv.d.x` | `li` | `boundary_value:fp-snan` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 147 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 148 | `fmv.d.x` | `flt.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 149 | `flt.d` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 150 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 151 | `li` | `sll` | neutral | `boundary_value:int-zero` |
| 152 | `sll` | `remu` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 153 | `remu` | `remuw` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 154 | `remuw` | `srlw` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 155 | `srlw` | `fcvt.wu.s` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 156 | `fcvt.wu.s` | `csrrs` | `boundary_value:int-zero` | `exception_trigger:csr-access` |
| 157 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 158 | `li` | `or` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 159 | `or` | `li` | `boundary_value:int-minus-one` | neutral |
| 160 | `li` | `fsw` | neutral | `boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 161 | `fsw` | `csrrs` | `boundary_value:fp-subnormal`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 162 | `csrrs` | `c.lui` | `exception_trigger:csr-access` | `boundary_value:int-minus-one` |
| 163 | `c.lui` | `fmaxm.s` | `boundary_value:int-minus-one` | `boundary_value:fp-infinity`<br>`boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` |
| 164 | `fmaxm.s` | `csrrs` | `boundary_value:fp-infinity`<br>`boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 165 | `csrrs` | `c.addi` | `exception_trigger:csr-access` | `boundary_value:int-minus-one` |
| 166 | `c.addi` | `c.srai` | `boundary_value:int-minus-one` | neutral |
| 167 | `c.srai` | `fcvt.w.s` | neutral | `boundary_value:fp-qnan` |
| 168 | `fcvt.w.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 169 | `csrrs` | `subw` | `exception_trigger:csr-access` | neutral |
| 170 | `subw` | `li` | neutral | neutral |
| 171 | `li` | `sub` | neutral | `boundary_value:int-zero` |
| 172 | `sub` | `li` | `boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 173 | `li` | `csrrc` | `boundary_value:int-minus-one` | `exception_trigger:csr-access` |
| 174 | `csrrc` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 175 | `li` | `remu` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` |
| 176 | `remu` | `slti` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `boundary_value:int-zero` |
| 177 | `slti` | `li` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 178 | `li` | `addw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 179 | `addw` | `csrrw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:csr-access` |
| 180 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 181 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 182 | `fmv.d.x` | `li` | `boundary_value:fp-subnormal` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 183 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 184 | `fmv.d.x` | `fnmadd.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 185 | `fnmadd.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 186 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 187 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-infinity`<br>`boundary_value:fp-qnan` |
| 188 | `fmv.w.x` | `flt.s` | `boundary_value:fp-infinity`<br>`boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 189 | `flt.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 190 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 191 | `fence.i` | `fcvt.w.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 192 | `fcvt.w.s` | `csrrs` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:csr-access` |
| 193 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 194 | `li` | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 195 | `mulw` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 196 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 197 | `fmv.d.x` | `li` | `boundary_value:fp-qnan` | neutral |
| 198 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 199 | `fmv.d.x` | `fmax.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 200 | `fmax.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 201 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 202 | `li` | `c.addw` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 203 | `c.addw` | `li` | `boundary_value:int-minus-one` | neutral |
| 204 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan` |
| 205 | `fmv.w.x` | `fsgnjn.s` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 206 | `fsgnjn.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 207 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 208 | `li` | `c.sdsp` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 209 | `c.sdsp` | `fadd.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan` |
| 210 | `fadd.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 211 | `csrrs` | `fleq.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 212 | `fleq.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 213 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 214 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 215 | `li` | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 216 | `mulw` | `fmsub.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 217 | `fmsub.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 218 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 219 | `li` | `fld` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 220 | `fld` | `csrrs` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 221 | `csrrs` | `fsgnj.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 222 | `fsgnj.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 223 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 224 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 225 | `fmv.d.x` | `fcvt.d.s` | `boundary_value:fp-qnan` | `boundary_value:fp-zero` |
| 226 | `fcvt.d.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 227 | `csrrs` | `fcvt.l.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` |
| 228 | `fcvt.l.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `exception_trigger:csr-access` |
| 229 | `csrrs` | `fminm.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 230 | `fminm.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 231 | `csrrs` | `c.li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 232 | `c.li` | `li` | `boundary_value:int-bitmask` | `boundary_value:int-zero` |
| 233 | `li` | `c.sw` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 234 | `c.sw` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 235 | `li` | `c.swsp` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` |
| 236 | `c.swsp` | `fleq.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `boundary_value:fp-qnan` |
| 237 | `fleq.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 238 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 239 | `li` | `lbu` | neutral | `boundary_value:int-bitmask` |
| 240 | `lbu` | `fmin.s` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan` |
| 241 | `fmin.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 242 | `csrrs` | `fnmsub.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 243 | `fnmsub.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 244 | `csrrs` | `csrrwi` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 245 | `csrrwi` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 246 | `li` | `fcvt.d.w` | `boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 247 | `fcvt.d.w` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
