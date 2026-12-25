# Nhánh A — COV-014, 31/10/2026 (UTC+7)

Kết quả: **PASS_DIRECTED**. Assembly mới gồm 26 trường hợp; giữ nguyên test cũ, collector, binary và baseline E1. Không merge coverage vào E1.

| Bước | Kết quả |
|---|---|
| GCC RV64IM | PASS |
| Spike độc lập | exit 0, selfcheck PASS |
| CVA6 pulp-v1.0.0 RTL | exit 0, tohost PASS, 754 cycles |
| Trace diff | 196/196 record trùng thứ tự; không có khác biệt |
| Monitor | 0 deviation |
| COV-014 bắt buộc | 36/36 bin HIT |
| COV-014 native | 36/44 bin HIT |
| Native toàn test | 127/2275 bin HIT; đây là riêng test, không phải cumulative E1 |

Trace diff so privilege, PC, instruction, writeback thanh ghi khác x0 và retired store từ entry đến store tohost. Không khẳng định equivalence CSR/trap hoặc toàn bộ microarchitecture.

Test bao gồm normal và divide-by-zero cho cả DIV/DIVU/REM/REMU/DIVW/DIVUW/REMW/REMUW; MIN_INT/-1 cho DIV/REM/DIVW/REMW; thêm W operand có upper32 khác 0 để kiểm tra low32 zero/overflow và sign extension. Mỗi kết quả đều có branch selfcheck; lỗi ghi case ID vào tohost.

Collector `m_ext_cov.sv` lấy operand qua dispatch table theo trans_id, đối chiếu PC khi build retire record, yêu cầu valid và ops_vld. W corner dùng low32; overflow chỉ được coverpoint signed sample. Mỗi retirement được sample hai lần cho hai operand; counter không đại diện số instruction. Source ignore unsigned overflow cross, nhưng binary hiện tại vẫn xuất 8 native unsigned cross bin chưa HIT. Giữ nguyên cả 8 bin và mẫu số 2275; không waiver hoặc tự sửa collector. 36 mandatory = 8 opcode + 2 divisor flags + 2 signed-overflow flags + 16 opcode/divisor cross + 8 signed opcode/overflow cross.

Lần chạy đầu `../COV014_A_20261030T193333` được giữ nguyên: selfcheck PASS nhưng trace chèn debug harness nên không đạt diff. Lần chính dùng `+debug_disable=1`, không lọc bỏ record debug để ép match.

`protected_before.json` và `protected_after.json` ghi SHA256 của test cũ, collector, binary, E1_FL_verified và toàn bộ file cũ trong experiments/e1_python_directed, experiments/e1_evidence (trừ Python cache). Không file nào thay đổi. Chứng cứ lệnh, hash ASM/ELF và kết quả ở `results.json`; trace chuẩn hóa ở `dut_records.json`, `spike_records.json`; native coverage ở `rtl/logs/round1b/coverage_smoke.dat`.

Tái chạy từ workspace trong WSL: `python3 cov014_branch_a.py`. Mỗi lần tạo thư mục riêng. Collector và baseline không được build lại hoặc cập nhật.
