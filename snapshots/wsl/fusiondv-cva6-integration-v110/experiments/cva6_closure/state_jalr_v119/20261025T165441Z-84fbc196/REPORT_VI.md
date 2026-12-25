# FusionDV CVA6 STATE — kết quả thực thi v119

Đã chạy trong WSL `/home/kiman/fusiondv-cva6-integration-v110`, ngày 25/10/2026. Không merge coverage, không sửa RTL DUT hoặc luồng DATA/SEQUENCE.

## Kết quả

- Target native: `cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_1`; trước chạy MISS trong baseline và union 13 run.
- Formal dùng nguyên bản `core/branch_unit.sv`, package/type shim tối thiểu, bound 2 bước. Đây là proxy tổ hợp, không phải full-core STATE/BMC temporal proof.
- Witness: base `0x80000101`, immediate `256`; tổng `0x80000201`, RTL xóa bit 0 thành `0x80000200`.
- ELF: `jalr ra,256(t0)` tại PC `0x8000000c`; RVFI xác nhận base, immediate, PC retire tiếp theo `0x80000200`, link `0x80000010`. ELF tự kiểm tra link và báo SUCCESS. Không có event deviation được simulator báo trong run.
- Native target HIT **1**. Isolated coverage **89/2275**.
- **3** bin mới so với official baseline: target trên, `cg_rv64i_ctrl.cp_rd_class.x1`, `cg_rv64i_ctrl.cross_jump_opcode_rd_class.JALR_x_x1`.
- **2** bin mới so với union 682: target và cross JALR_x_x1. Tập bằng chứng audit mở rộng **684/2275 = 30,07%**, chưa đăng ký ledger. Ledger chính vẫn **682/2275**.
- Official baseline vẫn **506/2275**, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba` trước và sau chạy.
- **11/11** tests v118 + v119 PASS. Reverification: `EVIDENCE_REVERIFIED`.

## Bằng chứng và mã mới

Run cuối: `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/state_jalr_v119/20261025T165441Z-84fbc196/`.

Trong run có `result.json` (source/tool/artifact SHA256), `ledger_before.json`, `harness.sv`, `build.ys`, `model.smt2`, `cover.log`, `witness.yw`, `witness.vcd`, `program.S`, `program.elf`, `disassembly.log`, `dut.log`, trace RVFI và `logs/round1b/coverage_smoke.dat`. `reverification.log` là kết quả kiểm tra độc lập sau run.

Mã mới: `tools/cva6_state_jalr_v119.py`, `tools/cva6_state_verify_v119.py`, `tools/test_cva6_state_v119.py`. Backup v118 tại `backups/state_jalr_v119/`. Các run thử/sửa elaboration vẫn được giữ riêng, không cộng trùng gain.

Mapping nguồn: `src/cov/cva6_cov_top.sv` capture operand/imm theo transaction và tính `r.vaddr = de.opa + de.imm`; `src/cov/rv64i_ctrl_cov.sv` lấy mẫu khi retire hợp lệ, `ops_vld`, mnemonic JALR và `r.vaddr[0]`. `core/branch_unit.sv` tính tổng rồi xóa bit 0 của JALR. Native bin và RVFI xác nhận điều kiện input/target/link trên full DUT; không suy diễn rằng toàn bộ trạng thái nội bộ trùng witness.

Không chọn divider: 8 bin còn MISS của cg_m_ext đều thuộc unsigned/signed-overflow cross; coverpoint có iff chỉ cho signed opcode và nguồn có ignore_bins unsigned. Chưa sửa mẫu số hoặc miễn trừ những bin đó.

## Guard và blocker

STATE giữ `execution_ready=false`, adapter v118 vẫn `STATE_UNAVAILABLE`, agent allowlist vẫn từ chối STATE. `witness_to_dut=INPUT_TARGET_LINK_CORRELATED_RVFI_AND_NATIVE_BIN` chỉ áp dụng cho audit v119. Chưa nối execution STATE vào Agent/campaign vì chưa có full-core internal branch-state trace và handoff được kiểm chứng; proxy tổ hợp không chứng minh một chuỗi trạng thái full-core được tái tạo. Chưa tuyên bố architectural equivalence hoặc CVA6-native BMCFuzz.

Bước kỹ thuật còn thiếu: thêm trace có giới hạn cho branch-valid, transaction ID, operand/imm, resolved target và retire tương ứng; pin bản simulator đã instrument; kiểm chứng correlation trước khi cho phép profile STATE vào agent và đăng ký ledger. Không cần random campaign hoặc debug FP.

## Lệnh kiểm chứng lại ngay

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/cva6_state_verify_v119.py experiments/cva6_closure/state_jalr_v119/20261025T165441Z-84fbc196/result.json
PYTHONPATH=tools python3 -m unittest tools.test_cva6_state_v118 tools.test_cva6_state_v119 -v
```

Lệnh tạo một audit mới có giới hạn: `python3 tools/cva6_state_jalr_v119.py`. Đây là rerun cùng target; không kỳ vọng gain mới khi so với tập audit đã mở rộng.
