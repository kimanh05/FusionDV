# Kiểm tra riêng các nhóm thiếu PASS evidence — 04/11/2026

Đã chạy thật **100 ELF khác nhau**, tối đa2 worker trên đúng scoped RTL archive/harness đã pin. Cả100 DUT completion và Spike exit0;37 whole-trace PASS,63 bị loại vì mismatch. Không lấy simulator SUCCESS thay validation PASS.

Bộ matrix có1085 phép FP được kiểm cả result và fflags:1029 khớp,56 mismatch. Đã tách **56/56 ca mismatch** thành ELF chỉ có một phép FP và tất cả tái hiện. Đây là56 tổ hợp input/rounding, thuộc5 nhóm vấn đề; không phải56 bug độc lập. Hai control FDIV bổ sung có20 ca đều MATCH. Có test memory riêng kiểm giá trị sau SH/LHU/LH/LD tại offset6.

## Trả lời từng nhóm trong ảnh

| Group | PASS-gated trước | Sau test mới | Kết luận trên ca đã chạy |
|---|---:|---:|---|
| cg_f_ext_misc | 0/16 | 16/16 | Misc matrix khớp result/fflags,9 opcode ×9 operand classes |
| cg_d_ext_misc | 4/16 | 16/16 | Misc matrix khớp result/fflags,9 opcode ×9 operand classes |
| cg_f_ext_arith | 11/25 | 25/25 | Có ca PASS đủ bin nhưng DIV/SQRT vẫn có lỗi ở input/rounding khác |
| cg_d_ext_arith | 15/25 | 25/25 | Có ca PASS đủ bin nhưng DIV/SQRT vẫn có lỗi ở input/rounding khác |
| cg_f_ext_fma | 3/10 | 10/10 | FMA matrix khớp cả4 opcode ×5 rounding modes, có fused-cancellation case |
| cg_d_ext_fma | 3/10 | 10/10 | FMA matrix khớp cả4 opcode ×5 rounding modes, có fused-cancellation case |
| cg_rv64i_mem | 41/43 | 43/43 | Hai bin offset6 có paired trace PASS và kiểm store/load value |

**Coverage có PASS evidence đủ bin không có nghĩa opcode đúng với mọi input.** FDIV/FSQRT có control PASS, đồng thời những ca lỗi vẫn giữ FAIL và không merge. Misc/FMA từng thiếu gate không có nghĩa chúng sai; test riêng lần này đã cung cấp bằng chứng dương cho các ca đã chạy.

## Năm nhóm mismatch và giải thích từ source

1. **RDN/RUP bị đảo mã trong đường DIV/SQRT —10 ca.** `fpnew_pkg.sv` định nghĩa RDN=2, RUP=3; `fpnew_divsqrt_multi.sv:285` truyền thẳng rounding mode, trong khi `defs_div_sqrt_mvp.sv:20–21` dùng PLUSINF=2, MINUSINF=3. Ví dụ minSubnormal/2 với RDN: RTL trả minSubnormal, Spike trả0; với RUP thì ngược lại. Cả .S/.D tái hiện.
2. **RMM không có nhánh xử lý —4 ca.** `norm_div_sqrt_mvp.sv:406–419` chỉ xử lý0..3, rm4 rơi vào default roundUp=0. FSQRT.D input0x00007fefffffffff, dynamic frm4: RTL0x1fd69f345147cf7b, Spike0x1fd69f345147cf7c; reproducer mới tái hiện đúng case cũ. Cả FP64 sqrt2/RMM và division halfway được lưu.
3. **Set thừa OF trên input infinity —30 ca.** FDIV(±inf,1) và FSQRT(+inf) có numeric result khớp nhưng RTL fflags=0x04, Spike0. Nhánh infinity ở `norm_div_sqrt_mvp.sv:164` gán Exp_OF_S=1 và dòng468 xuất trực tiếp thành OF.
4. **Set thừa UF khi kết quả subnormal nhưng exact —10 ca.** minSubnormal/1 trả cùng bits minSubnormal; RTL fflags=0x02, Spike0. Nhánh denormal gán Exp_UF_S=1, không gate theo inexact khi xuất flags.
5. **Không xử lý input NaN-boxing sai ở FSQRT.S —2 ca.** Inputs0x00007ff800000000 và0x0000fff000000000: RTL0xffffffff00000000 (+0), Spike0xffffffff7fc00000 (canonical NaN), flags đều0. `is_boxed_i` chỉ được khai báo mà không dùng trong `fpnew_divsqrt_multi.sv`; dữ liệu operand được truyền thẳng xuống unit. Hai reproducer chỉ có một phép tính đều tái hiện, không có ECALL/debug gây nhiễu.

Đây là giải thích source phù hợp trực tiếp với reproducer, chưa có waveform hoặc bản sửa RTL để tuyên bố fix/root-cause signoff. Không sửa RTL/vendor, không sửa expected và không thêm waiver.

Đối chiếu chuẩn: [F extension — rounding modes](https://docs.riscv.org/reference/isa/unpriv/f-st-ext.html), [underflow cần tiny và inexact](https://docs.riscv.org/reference/isa/_attachments/riscv-unprivileged.pdf), [D extension — NaN boxing](https://docs.riscv.org/reference/isa/v20260120/unpriv/d-st-ext.html#_nan_boxing_of_narrower_values). RDN=010, RUP=011, RMM=100. Các NaN-boxing/rounding checks chỉ áp cho các phép tương ứng, không blanket-mask FPR hay flags.

## Coverage và provenance

Chỉ37 whole-trace PASS ELFs được đưa vào union mới. Native model giữ2219 bin,6 native ignore, không áp thêm exclusions. Bảy nhóm mục tiêu có145/145 bin có bằng chứng PASS, tăng68 bin so với tập validated cũ. Toàn bộ union validated mới1257/2219 raw,1257/2213 native-applicable; đây là phần mở rộng sau E0. E0 frozen856/2275 và hash đã chốt không đổi; không merge universe2275 với2219.

`validated_merged.dat` là native data mới, giữ counters và metadata. 63 rejected ELFs gồm7 matrix/repro và56 isolated mismatches; không có coverage của các ELF này trong union validated mới. Những ca output khớp nằm trong matrix FAIL cũng không được tự cộng vào PASS coverage; các control PASS là ELF độc lập, các failure gốc vẫn lưu đủ.

Gate bắt đầu entry, giữ mọi commit kể cả PC thấp sau entry và dừng FIRST write tohost (phải bằng1). So exact PC/opcode/privilege/GPR/FPR; explicit csrr fflags sau mỗi phép, clear fflags trước phép tiếp theo; không đọc timing counters. Không thay trace mismatch bằng self-check. Test memory có oracle giá trị độc lập. Đây chưa phải full CSR/memory/PTE/trap signoff.

## Bằng chứng và tái lập

- `program_results.tsv`:100 program, gate, hash ELF và run directory.
- `case_results.tsv/json`:1085 ca trong matrix gốc, result và fflags hai phía.
- `isolated_results.json`:56 negative repro và2 positive control.
- `failure_families.json`, `*_evidence.json`: source excerpt có số dòng/SHA, đại diện first mismatch và disassembly reproducer.
- `final_summary.json`: counters và coverage theo group.
- Trong WSL: `tests/*/test.S`, ELF, compile log; `runs/*/attempt-*/` chứa full logs, native coverage và `strict_result.json`.

```bash
python3 ~/fusiondv-cva6-integration-v110/tools/mentor_fp_check_20261104.py
python3 ~/fusiondv-cva6-integration-v110/tools/mentor_fp_check_20261104.py --isolate
python3 ~/fusiondv-cva6-integration-v110/tools/mentor_fp_report_20261104.py
```

Pinned baseline/binary/archive, tested ELFs và checkpoint evidence đã kiểm SHA lại sau chạy: không đổi. Source generator/report mới và tests mới chỉ nằm trong report riêng; các kết quả trước giữ nguyên.
