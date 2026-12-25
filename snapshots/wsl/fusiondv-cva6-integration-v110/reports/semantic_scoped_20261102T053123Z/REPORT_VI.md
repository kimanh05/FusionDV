# Semantic-scoped CVA6–Spike

{
  "strict_only": 1195,
  "semantic_scoped_unique": 382,
  "combined_union_unique": 1397,
  "semantic_added_unique": 202,
  "denominator": 2275,
  "strict_percent": 52.53,
  "combined_percent": 61.41,
  "raw_snapshot": 1516,
  "full_accepted": 0,
  "E0_strict": "201/201",
  "Assembly_strict": "36/36",
  "E1_strict": "29/32",
  "E1_semantic_additional": 3,
  "negative_checks": 44,
  "prior_verified_input_entries": 1698,
  "inputs_unchanged": true
}

Ba ca dùng lại nguyên bằng chứng replay debug_disable của audit 01/11; không chạy mô phỏng mới. Mỗi trace được parse lại toàn bộ theo thứ tự từ entry đến FIRST write tohost; opcode lấy từ disassembly ELF SHA exact. Strict vẫn REJECT cả ba; PASS_SEMANTIC_SCOPED chỉ cho gate mới. Không sửa baseline, sampler, RTL hoặc test. FCVT NV quarantine không có trong allowlist và không được cộng.

Counter: hai điểm mcycle M-mode, 16 NOP; delta modulo64 hữu hạn theo maxcycles, đối chiếu delta RTL với tracer chu kỳ độc lập, Spike với mô hình increment theo retire. Không compare tuyệt đối giữa CPU. Branch bgeu được kiểm, x5/x6 bị ghi đè bởi minstret trước các sử dụng sau. minstret và mọi GPR/FPR khác vẫn so exact. Không có counter/inhibit write trong program; reset mcountinhibit=0 theo nguồn RTL. Không tuyên bố kiểm chứng mọi trạng thái inhibit hoặc counter privilege filtering không được test này kích thích.

SFENCE: interpreter fail-closed chạy riêng từng trace, kiểm toàn bộ PC/opcode/privilege/ALU/GPR/branch, sự kiện store/data/address, PTE ba tầng, payload A/B, satp Sv39 ASID0x1234, MPRV/MPP=S, PMP, PTE V/R/W/A/D và G=0. PTE leaf đổi A sang B là store64 aligned; trước fence chỉ cho lịch sử mapping của epoch hiện tại. Bốn fence 00/VA0/0ASID/VAASID phải subsume mapping; sau fence load/store B, readback store B. Chỉ bốn BNE trên đường B có thể thêm, phải được interpreter chứng minh, không xóa tùy ý trace.

Giới hạn: mô hình suy ra tác dụng CSR write và PTE từ instruction/store commit; không có RVFI CSR side-effect hoặc bus/page-walk dump để chứng minh mọi phần cứng ẩn. Trap/memory toàn hệ chưa signoff. Full accepted=0. Counter chỉ chứng minh hai sample và use trong test, không chứng minh liên tục mọi cycle.

Nguồn ISA đã đọc: [Machine 20240411](https://riscv.github.io/riscv-unified-db/manual/html/isa/isa_20240411/chapters/machine.html), [Supervisor 20240411](https://riscv.github.io/riscv-unified-db/manual/html/isa/isa_20240411/chapters/supervisor.html). SFENCE cho phép mapping đã hợp lệ từ fence subsuming gần nhất; fence mới phải bỏ mapping cũ trong phạm vi VA/ASID. mcycle là counter64 phụ thuộc chu kỳ, mcountinhibit.CY điều khiển tăng; mcounteren không cấm M-mode đọc mcycle.

Xem manifest.json (allowlist per test/PC/opcode), evidence/*.json (mọi load/fence/store và delta), negative_regressions.json, bins.tsv (membership union không cộng trùng), inputs_sha256.json, assembly_inventory.json.

## Trạng thái từng ca

| ID | Test | Trạng thái semantic | Strict | First tohost RTL/Spike | Commit RTL/Spike |
|---|---|---|---|---|---|
| 34 | 34_E1_fl_trap_000_scratch_misaligned | PASS_SEMANTIC_SCOPED | REJECT exact | [1, 1] | 1027/1027 |
| 36 | 36_E1_fl_trap_000_scratch_misaligned | PASS_SEMANTIC_SCOPED | REJECT exact | [1, 1] | 1027/1027 |
| 43 | 43_E1_fl_vm_001_sfence_mapping | PASS_SEMANTIC_SCOPED | REJECT exact | [1, 1] | 321/325 |

Strict-only = 1195/2275 (52,53%); semantic-scoped có 382 bin unique; union strict ∪ semantic = 1397/2275 (61,41%), thêm 202 bin unique, không cộng 382 trực tiếp vào 1195. E1 giữ 29/32 strict, cộng 3 ca semantic riêng. E0 201/201 và Assembly 36/36 strict được kế thừa từ audit đã xác minh hash. Raw snapshot 1516/2275 giữ nguyên. Full accepted=0.

44 regression âm đều xác nhận từ chối; 18 regression dương tổng hợp xác nhận offset counter độc lập và đủ 16 tổ hợp chọn A/B trước fence. Dữ liệu tổng hợp không tính coverage. Đã xác minh 1698 input hash của audit cũ và toàn bộ output hash audit cũ trước khi phân tích lại. Không có mô phỏng mới: đủ trace debug-disabled, exact ELF và coverage của replay cũ, được kiểm SHA trước khi dùng.

Hướng dẫn: `HUONG_DAN_DOC_ASSEMBLY_VI.md`; inventory đầy đủ có 47 file .S. Tái lập checker: `python3 /home/kiman/fusiondv-cva6-integration-v110/reports/semantic_scoped_20261102T053123Z/tool/semantic_scoped_audit.py`. Checker tạo thư mục timestamp mới; các failure trong khi phân tích làm checker dừng trước khi cấp PASS. Báo cáo đầu 052831Z là checkpoint trước khóa hash/mở rộng regression; dùng kết quả cuối 053123Z này.
