# Điều tra trace từng bin raw HIT chưa có PASS — 02/11/2026

Đã truy đủ 120/120 bin về coverage per-run. Nguồn historical raw được phân biệt với run ứng viên ngoài snapshot: SHA của e0_baseline_manifest.json/input_files được kiểm, cùng kết quả audit A/E1/E0 cũ. bin_run_edges.tsv giữ mọi cạnh bin→run tìm thấy, không dùng các run ngoài snapshot để nhận là nguồn gốc raw. per_bin.tsv có đúng một dòng cho mỗi bin, seed, ELF khi tìm được, status, first mismatch, deviation và action. Có thể có nhiều nguồn cho một bin; original_test là nguồn đại diện, không phải nguồn duy nhất.

Raw lịch sử giữ 1516/2275 = 66,64%; prior strict∪semantic giữ 1397/2275 = 61,41%; replay thêm 0 bin unique. Updated union 1397/2275. Không sửa RTL/sampler/test/baseline/known issues. FCVT.W.D(-2^31) NV tiếp tục quarantine; không có waiver mới. Không tuyên bố full architectural signoff.

| Nhóm | Raw HIT chưa gate | Chưa có trace đôi | Run mismatch/failure | Có replay bị loại |
|---|---:|---:|---:|---:|
| cg_compressed | 1 | 0 | 0 | 1 |
| cg_d_ext_arith | 10 | 3 | 0 | 7 |
| cg_d_ext_conv | 11 | 3 | 0 | 8 |
| cg_d_ext_fma | 7 | 2 | 0 | 5 |
| cg_d_ext_misc | 12 | 0 | 0 | 12 |
| cg_debug | 11 | 0 | 2 | 9 |
| cg_exception | 5 | 0 | 0 | 5 |
| cg_f_ext_arith | 14 | 4 | 0 | 10 |
| cg_f_ext_conv | 13 | 1 | 0 | 12 |
| cg_f_ext_fma | 7 | 2 | 0 | 5 |
| cg_f_ext_misc | 16 | 3 | 0 | 13 |
| cg_memory_map | 2 | 0 | 0 | 2 |
| cg_rv64i_alu | 9 | 3 | 0 | 6 |
| cg_rv64i_mem | 2 | 2 | 0 | 0 |

Các cột là phân loại độc quyền theo thứ tự có replay, có paired trace, thiếu paired trace. “Có replay bị loại” chỉ nói run không đủ gate, không chứng minh bin sai RTL. proven_bin_rtl_failure = 0 nghĩa chưa chứng minh nguyên nhân ở mức bin trong vòng này; không phủ nhận known issues. Các failure/mismatch/timeout/thiếu termination có thể đồng thời tồn tại giữa các nguồn của cùng bin, xem đầy đủ cạnh thay vì suy từ nguồn đại diện.

## Replay mới bằng ELF cũ

Ba test FP random seed 2026105131/32/33, nguyên ELF .o và SHA từ elf.sha256. Đây là test không chủ đích debug; command mới +debug_disable=1. Spike install/bin/spike, --isa=rv64gcb_zbc tương ứng profile B/Zbc đã dùng audit trước. Không tái sinh hoặc sửa assembly. ELF tohost lấy bằng nm: không giả định 0x80004000 (FP này là 0x80005000). Giữ mọi commit kể cả debug PC thấp đến FIRST tohost; so PC/opcode/priv/GPR/FPR bằng parser strict cũ. Không thêm semantic allowlist hay chỉnh checker nền; không bỏ mismatch. Command, return code, binary/ELF/log SHA, checks và coverage mới trong replays/*/result.json.

| Seed | First tohost RTL/Spike | Gate không đạt | First mismatch |
|---|---|---|---|
| 2026105131 | [1, 1] | ordered,zero_monitors | `{"index":296,"rtl":[2147484680,1510371539,3,{"f1":2294196107242622843}],"spike":[2147484680,1510371539,3,{"f1":2294196107242622844}]}` |
| 2026105132 | [1, 1] | ordered,zero_monitors | `{"index":385,"rtl":[2147484984,1476490451,3,{"f9":18446744069414584320}],"spike":[2147484984,1476490451,3,{"f9":18446744071557873664}]}` |
| 2026105133 | [1, 1] | ordered,zero_monitors | `{"index":501,"rtl":[2147485382,1477408595,3,{"f14":18446744069414584320}],"spike":[2147485382,1477408595,3,{"f14":18446744071557873664}]}` |

Mọi native hit của run bị loại không được cộng. DEV_074_ECALL_TVAL là sự kiện monitor theo contract của dự án; không tự suy nó là nguyên nhân first trace mismatch, không gán mọi bin FP thành RTL bug. Theo dõi riêng first mismatch, self-check và monitor.

### Phân tích first mismatch đã thực hiện

fp_first_mismatch_analysis.json và replays/*/elf.disasm lưu toán hạng hai bên trước first mismatch, lệnh và ngữ cảnh. Seed 2026105131: PC 0x80000408, opcode 0x5a0670d3, FSQRT.D f1,f12; f12 hai bên cùng 0x00007fefffffffff. Test đã ghi frm=4 bằng CSRWI ở PC 0x80000256; rm=7 chọn dynamic RMM. RTL f1=0x1fd69f345147cf7b, Spike=0x1fd69f345147cf7c. Phép kiểm phân số nhị phân chính xác chứng minh hai kết quả kề nhau, căn nằm giữa hai kết quả và trên midpoint; kết quả gần nhất RMM là phía Spike (không phải tie). Đây là sai lệch trace có expected độc lập, chưa xác định tầng RTL/FPU gây sai.

Seed 2026105132: PC 0x80000538, FSQRT.S f9,f2, f2=0x00007ff800000000. Seed 2026105133: PC 0x800006c6, FSQRT.S f14,f30, f30=0x0000fff000000000. Cả hai nguồn upper32 không bằng 0xffffffff nên không phải single hợp lệ NaN-boxed. RTL cho 0xffffffff00000000 (single +zero), Spike cho 0xffffffff7fc00000 (canonical NaN). Đây không chỉ là khác payload NaN. ISA D yêu cầu thao tác narrow coi input boxing sai là canonical NaN; F mặc định trả canonical NaN. Nguồn chính thức: https://riscv.github.io/riscv-unified-db/manual/html/isa/isa_20240411/chapters/d-st-ext.html và https://docs.riscv.org/reference/isa/unpriv/f-st-ext.html. Không thêm allowlist cho hai sai lệch này. Chưa có waveform hoặc reproducer rút gọn mới để xác định logic gốc; giữ trạng thái confirmed trace mismatch, suspected FPU/boxing behavior.

95 bin thuộc phân loại replay_rejected là bin có raw HIT ở ít nhất một nguồn lịch sử được replay; không có nghĩa 95 bin đều HIT lại trong replay, hay đều gây FSQRT sai. Trường hit trong per_bin.tsv/replays ghi riêng coverage mới. 23 bin còn thiếu paired trace theo phân loại ưu tiên này; 2 bin chỉ có run mismatch/failure khác. Tất cả 120 bin đều có provenance raw đã xác minh, không có bin thiếu nguồn historical.

## Debug và mô hình coverage

cg_debug có raw 11/40 nhưng gated 0/40. Trace mode 2 ở 0x800 trong test ISA thường là bằng chứng divergence/debug entry; bằng chứng DTM ở audit strict cũ còn giữ trong latest_audit. Không coi mọi debug entry là lỗi RTL. debug_cov.sv cho thấy external_halt/prior_priv/DCSR/DPC/DRET có thể được kích bởi DTM khởi tạo. Một số bin region fault/saved-state có fallback scenario-mode khi !SPEC_STRICT và phát DEV; HIT tên fault không tự chứng minh CPU đã fault đúng. Đã lưu bản nguồn debug_cov.sv. Test debug thật cần stimulus DMI và oracle phù hợp, tuyệt đối không tắt debug để đóng các bin này.

## Ưu tiên xử lý

1. FP: tách first divergence của ba replay thành reproducer nhỏ mới; đối chiếu operands/FPR/fflags từ source và disassembly; giữ ELF gốc. Không che mismatch bằng waiver.
2. Các bin chỉ có coverage raw chưa paired trace: chạy đúng ELF/seed, lưu symbol tohost, native coverage của cùng run, monitor và compare receipt. Không gọi nhóm này FAIL.
3. Debug: xây ca debug chủ đích, kiểm halt/resume/DCSR/DPC và prior privilege cùng stimulus reference; giữ bộ non-debug riêng.
4. Bin còn mismatch ở run khác: ưu tiên ALU/memory/exception, giữ first mismatch và termination riêng; chưa có instruction-to-bin sampling timestamp nên chưa kết luận causal ở mức bin.

## Giới hạn và tái lập

Quét coverage_smoke.dat dưới experiments; không quét mọi archive nén hoặc ngoài cây này. Thiếu ELF hoặc seed thì ghi rõ, không đoán. Không có timestamp sample-to-commit để chứng minh bin xuất hiện trước mismatch: provenance hiện ở mức run. Parser chỉ kiểm phần trace có định dạng audit; không chứng minh CSR/memory ẩn toàn hệ. Không có checker change nên không tạo waiver/regression mới; parser cũ được tái sử dụng nguyên hàm AST. Hash toàn bộ input đã đọc được kiểm lại cuối vòng. updated_bin_membership.tsv giữ raw, strict, semantic, prior gate và new gate riêng trên đúng 2275 tên bin. source script được sao vào tool/; output_sha256.json khóa báo cáo/log.
