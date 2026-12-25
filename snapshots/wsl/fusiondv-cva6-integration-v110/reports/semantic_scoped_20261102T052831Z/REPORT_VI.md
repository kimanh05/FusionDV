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
  "negative_checks": 35,
  "prior_verified_input_entries": 1698,
  "inputs_unchanged": true
}

Ba ca dùng lại nguyên bằng chứng replay debug_disable của audit 01/11; không chạy mô phỏng mới. Mỗi trace được parse lại toàn bộ theo thứ tự từ entry đến FIRST write tohost; opcode lấy từ disassembly ELF SHA exact. Strict vẫn REJECT cả ba; PASS_SEMANTIC_SCOPED chỉ cho gate mới. Không sửa baseline, sampler, RTL hoặc test. FCVT NV quarantine không có trong allowlist và không được cộng.

Counter: hai điểm mcycle M-mode, 16 NOP; delta modulo64 hữu hạn theo maxcycles, đối chiếu delta RTL với tracer chu kỳ độc lập, Spike với mô hình increment theo retire. Không compare tuyệt đối giữa CPU. Branch bgeu được kiểm, x5/x6 bị ghi đè bởi minstret trước các sử dụng sau. minstret và mọi GPR/FPR khác vẫn so exact. Không có counter/inhibit write trong program; reset mcountinhibit=0 theo nguồn RTL. Không tuyên bố kiểm chứng mọi trạng thái inhibit hoặc counter privilege filtering không được test này kích thích.

SFENCE: interpreter fail-closed chạy riêng từng trace, kiểm toàn bộ PC/opcode/privilege/ALU/GPR/branch, sự kiện store/data/address, PTE ba tầng, payload A/B, satp Sv39 ASID0x1234, MPRV/MPP=S, PMP, PTE V/R/W/A/D và G=0. PTE leaf đổi A sang B là store64 aligned; trước fence chỉ cho lịch sử mapping của epoch hiện tại. Bốn fence 00/VA0/0ASID/VAASID phải subsume mapping; sau fence load/store B, readback store B. Chỉ bốn BNE trên đường B có thể thêm, phải được interpreter chứng minh, không xóa tùy ý trace.

Giới hạn: mô hình suy ra tác dụng CSR write và PTE từ instruction/store commit; không có RVFI CSR side-effect hoặc bus/page-walk dump để chứng minh mọi phần cứng ẩn. Trap/memory toàn hệ chưa signoff. Full accepted=0. Counter chỉ chứng minh hai sample và use trong test, không chứng minh liên tục mọi cycle.

Nguồn ISA đã đọc: [Machine 20240411](https://riscv.github.io/riscv-unified-db/manual/html/isa/isa_20240411/chapters/machine.html), [Supervisor 20240411](https://riscv.github.io/riscv-unified-db/manual/html/isa/isa_20240411/chapters/supervisor.html). SFENCE cho phép mapping đã hợp lệ từ fence subsuming gần nhất; fence mới phải bỏ mapping cũ trong phạm vi VA/ASID. mcycle là counter64 phụ thuộc chu kỳ, mcountinhibit.CY điều khiển tăng; mcounteren không cấm M-mode đọc mcycle.

Xem manifest.json (allowlist per test/PC/opcode), evidence/*.json (mọi load/fence/store và delta), negative_regressions.json, bins.tsv (membership union không cộng trùng), inputs_sha256.json, assembly_inventory.json.
