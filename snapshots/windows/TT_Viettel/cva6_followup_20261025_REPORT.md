# Parser + FP follow-up — 2026-10-25

Repository: `/home/kiman/fusiondv-cva6-integration-v110`. Không Git. Backup trước sửa: `backups/deviation_parser_20261025T140435Z/manifest.json` (bao gồm test cũ). Diff: `changes.patch`.

## Kết quả thực thi

- **83 tests tools + 5 tests Cascade PASS (88 tổng)**; `tests.log`. Các thông báo CLI rejection/lock-busy là negative tests mong đợi.
- DUT standalone **completion PASS**, 414 cycles; Spike returncode 0. **Differential validation FAIL**, tái hiện đúng 2 sai khác FP trong 34 commit có thứ tự. Xem `dut_result.json`, `spike_result.json`, `differential_result.json`, `dut.log`, `spike.log`, `dut_sandbox/trace_rvfi_hart_00.dasm`.
- Original campaign logs/result/coverage/trace/bridge và baseline đều khớp SHA audit (`original_integrity.json`). Baseline **506/2275**, coverage merge **NOT_RUN**, candidates vẫn **NOT_VERIFIED**. Không sửa upstream CVA6 hoặc original ELF.
- Reverified feedback của 2 campaign gốc vẫn REVIEW_REQUIRED; sequence có summary 0 chuyển thành NO_MATCH_IN_LOG_NOT_ISA_PROOF. Các bản mới nằm trong thư mục này, không ghi đè feedback/history gốc. Hash/count provenance được kiểm tra bằng hàm thật.

## File sửa

1. `tools/cva6_dut_worker_v115.py`, `tools/cva6_dut_adapter_v116.py`: dùng parser chung; lưu digest log và pin source parser trong inputs trước DUT.
2. `tools/cva6_feedback_plan_v115.py`: parse lại log, kiểm digest nếu worker mới có lưu, giữ differential failure metadata và provenance cũ; thêm source parser vào provenance feedback mới.
3. `tools/test_cva6_feedback_plan_v115.py`: negative tests sửa log sau khi pin digest và xóa event khỏi legacy log khi result vẫn giữ diagnostic lines.
4. Mới `tools/cva6_deviation.py`, `tools/test_cva6_deviation.py`: phân biệt event, total summary, per-ID tally; summary malformed/duplicate/conflict, ordinal conflict, unrecognized monitor line và mismatch/assert/fatal/error đều giữ review. Fixture 0/1/n events, conflicting/tampering và structured differential failures. Raw diagnostic lines vẫn được giữ. Summary 0 không chứng minh ISA equivalence.
5. Mới `tools/cva6_differential_gate.py`, `tools/test_cva6_differential_gate.py`: gate độc lập, không gắn tự động vào orchestrator/coverage. Exact ordered PC/raw/GPR/FPR trong cửa sổ khai báo, x0 bỏ qua; không normalize payload NaN, không ghép theo PC để che mất divergence. Trap input phải có ordered pc/cause/tval; thiếu trap evidence => INCONCLUSIVE nếu commits không lệch; commits lệch => FAIL dù thiếu trap evidence. Empty/missing/provenance failure => FAIL. PASS_SCOPED chỉ có nghĩa phạm vi đã khai báo, không whole architectural equivalence. Tests gồm pass scoped, mismatch, missing/truncated streams, missing provenance/traps, trap mismatch, parser format.

Gate còn là prototype với normalized trap records được caller cung cấp: **chưa có decoder RVFI/Spike trap đủ chứng cứ**, chưa hỗ trợ multi-hart/interrupt/memory/CSR equivalence. Không tự coi vắng dòng trap là trap stream rỗng. Chưa đưa vào admission/promotion; BMC STATE giữ lộ trình riêng.

## FP evidence

`fp_repro.S` + `link.ld` tạo ELF mới, tohost 0x80001000; fmv.d.x giữ nguyên full 64-bit operands, bật FS trước FP, clear fcsr riêng trước mỗi ca. Build command/log ở `build.json`, disassembly ở `fp_repro.disasm`. Không cần trap handler success để che exception; đọc lại CSR qua GPR ngay sau phép toán.

| Ca | Original PC | Repro PC | DUT | Spike |
|---|---|---|---|---|
| FSQRT.S f18,f20,RUP; f20=ffffffff5ed56107 | 800003ae | 8000001c | ffffffff4f2543d5 | ffffffff4f2543d6 |
| FDIV.S f19,f17,f16,dyn; f17=7ff8000000000000, f16=da01c5028b3fdb00 | 800003c6 | 80000058 | ffffffff80000000 | ffffffff7fc00000 |

FSQRT rm=3 static RUP; frm=0 không override rounding tĩnh. Repro cả hai phía đọc fcsr=1, frm=0, fflags=1 (NX). Rational check gốc bracket căn giữa hai float kề nhau; RUP phải chọn phía trên. Mismatch tồn tại ngay cả khi bắt đầu fflags=0, không phụ thuộc sticky NX sẵn có.

FDIV rm=7 dynamic, frm=0 (RNE); cả hai đọc fcsr=0, frm=0, fflags=0 sau ca riêng. Hai source đều không NaN-boxed cho single precision (upper32 không all ones). Theo D extension, computational operation phải coi input đó là canonical NaN; `-0` khác canonical qNaN về loại giá trị, không chỉ payload. Chưa kết luận lỗi boxing ở stage/module cụ thể; cần đối chiếu build configuration/source-to-binary và internal signals trước root cause. Repro không khảo sát tất cả rounding modes/boxing combinations.

CSR snapshot của original Spike trước cả hai PC cho frm=0, sticky fflags=1 (`original_fp_csr.json`); đây là bằng chứng ISS, không thay thế bằng chứng CSR DUT gốc. Repro bổ sung DUT CSR qua commit GPR.

FCVT.LU.S original 8000049a vẫn được xem sai khác lan truyền: hai input f18 từ sqrt đã lệch và hai output integer original là a543d500/a543d600. Không tuyên bố có lỗi converter độc lập; chưa thêm ca conversion riêng.

Nguồn ISA chính thức đã đối chiếu:
- https://docs.riscv.org/reference/isa/unpriv/f-st-ext.html (RUP, dynamic rounding, canonical NaN/flags)
- https://docs.riscv.org/reference/isa/unpriv/d-st-ext.html (NaN boxing; FMV.D.X giữ bit)

## Chạy lại trong WSL / VS Code terminal

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 -m unittest discover -s tools -p 'test_cva6*.py'
python3 -m unittest discover -s tests -p 'test_cascade_v117.py'
python3 experiments/cva6_closure/parser_fp_followup_20261025/run_fp_repro.py
```

Runner dùng pinned ELF/DUT/Spike/baseline (`replay_pins.json`), lock/process check, timeout 20s ISS/90s DUT, max-cycles=3000. Mỗi lần tạo thư mục replay mới; cwd DUT tách riêng, không ghi shared traces/coverage của upstream. Expected result: returncodes [0,0], differential FAIL với 2 differences. Assertion success nghĩa **reproduction succeeded**, không DUT arithmetic pass. Nếu pin drift/lock busy phải dừng; không tự cập nhật pins hoặc xóa lock. Một lần chạy replay đầu bị lỗi Python path type ở bước hậu xử lý sau DUT; logs được giữ nguyên, runner đã sửa. Một replay kế tiếp timeout DUT ở giới hạn 30s (returncode -9), giữ nguyên artifact FAIL, không giả kết quả; tăng wall timeout lên 90s, max-cycles vẫn 3000. Replay cuối `replay_20261025T141728Z/result.json` chạy PASS về reproducer assertion: returncodes [0,0], 34/34 commits, đúng 2 differences; differential status vẫn FAIL.

BMC STATE: chưa thực thi ở lần này; cần CVA6 state mapping/harness, reset assumptions, properties/bounds, solver pins và counterexample replay riêng trước khi nối planner.

Provenance migration: legacy run chưa có digest toàn bộ dut.log không thể được bảo vệ retroactively bằng parser mới; kiểm các hash audit đã pin và diagnostic lines đã lưu, không hạ review khi evidence bị xóa. New worker lưu digest log. Thay source parser làm đổi feedback digest; stale plan/resume phải được tạo lại qua planner, không bypass guard.
