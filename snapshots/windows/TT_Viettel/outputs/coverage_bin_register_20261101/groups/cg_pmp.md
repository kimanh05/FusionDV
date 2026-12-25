## cg_pmp — 29 bin chưa hit

### BIN-0680 — `cg_pmp.cp_addr_register.pmpaddr[10]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0681 — `cg_pmp.cp_addr_register.pmpaddr[11]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0682 — `cg_pmp.cp_addr_register.pmpaddr[12]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0683 — `cg_pmp.cp_addr_register.pmpaddr[13]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0684 — `cg_pmp.cp_addr_register.pmpaddr[14]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0685 — `cg_pmp.cp_addr_register.pmpaddr[15]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0686 — `cg_pmp.cp_addr_register.pmpaddr[8]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0687 — `cg_pmp.cp_addr_register.pmpaddr[9]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0688 — `cg_pmp.cp_cfg_register.pmpcfg2_entries8_15`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:44`.

### BIN-0689 — `cg_pmp.cp_fault_combination.PMP_deny_plus_memory_map_deny_selects_access_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp PMP_deny_plus_memory_map_deny_selects_access_fault. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89`.

### BIN-0690 — `cg_pmp.cp_fault_combination.misaligned_plus_access_fault_selects_misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp misaligned_plus_access_fault_selects_misaligned. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89`.

### BIN-0691 — `cg_pmp.cp_fault_combination.misaligned_plus_page_fault_selects_misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp misaligned_plus_page_fault_selects_misaligned. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89`.

### BIN-0692 — `cg_pmp.cp_fault_combination.page_fault_plus_access_fault_selects_page_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp page_fault_plus_access_fault_selects_page_fault. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89`.

### BIN-0693 — `cg_pmp.cp_na4_attempt_outcome.A_field_unchanged`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu PMP OFF/NA4 WARL với grain và số entry thực, dùng readback trước/sau để phân biệt reference với DUT. Giữ bin MISS đến khi expectation được chốt.
- Bằng chứng hiện có: pmp_napot_lock/pmp_na4_warl: khác biệt WARL đã lưu; chưa promote.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:58`.

### BIN-0694 — `cg_pmp.cp_na4_attempt_outcome.no_trap`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu PMP OFF/NA4 WARL với grain và số entry thực, dùng readback trước/sau để phân biệt reference với DUT. Giữ bin MISS đến khi expectation được chốt.
- Bằng chứng hiện có: pmp_napot_lock/pmp_na4_warl: khác biệt WARL đã lưu; chưa promote.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:58`.

### BIN-0695 — `cg_pmp.cp_na4_attempt_outcome.write_attempted`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu PMP OFF/NA4 WARL với grain và số entry thực, dùng readback trước/sau để phân biệt reference với DUT. Giữ bin MISS đến khi expectation được chốt.
- Bằng chứng hiện có: pmp_napot_lock/pmp_na4_warl: khác biệt WARL đã lưu; chưa promote.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:58`.

### BIN-0696 — `cg_pmp.cp_pmp_entry.entry[10]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0697 — `cg_pmp.cp_pmp_entry.entry[11]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0698 — `cg_pmp.cp_pmp_entry.entry[12]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0699 — `cg_pmp.cp_pmp_entry.entry[13]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0700 — `cg_pmp.cp_pmp_entry.entry[14]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0701 — `cg_pmp.cp_pmp_entry.entry[15]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0702 — `cg_pmp.cp_pmp_entry.entry[8]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0703 — `cg_pmp.cp_pmp_entry.entry[9]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0704 — `cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo LR với quyền/alignment/translation đúng tên bin, dùng trap handler kiểm tra cause, tval và privilege; tách PMP với page permissions để khoanh vùng. Ghi mismatch nếu LR bị phân loại như store.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:72`.
- Lưu ý báo mentor: COV-017/071 và/hoặc COV-060 do người dùng báo; cần tái hiện từng tình huống.

### BIN-0705 — `cg_pmp.cp_pmp_priority_lock_scenario.locked_TOR_protects_lower_bound`

- Trạng thái: Đã có mismatch; chờ review RTL/ISA/config.
- Vì sao/chướng ngại: Locked TOR không giữ previous pmpaddr lower bound như reference trong test tái hiện.
- Hướng xử lý: Review guard khóa TOR ở csr_regfile, giữ test confirm, sửa rồi replay. Không đưa coverage từ run FAIL vào union.
- Bằng chứng hiện có: pmp_tor_lower_bound_confirm_20261101; candidate CAND_PMP_TOR_LOWER_LOCK.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:81`.

### BIN-0706 — `cg_pmp.cp_selected_fault.access_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp access_fault. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:95`.

### BIN-0707 — `cg_pmp.cp_selected_fault.misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp misaligned. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:95`.

### BIN-0708 — `cg_pmp.cp_selected_fault.page_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp page_fault. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:95`.
