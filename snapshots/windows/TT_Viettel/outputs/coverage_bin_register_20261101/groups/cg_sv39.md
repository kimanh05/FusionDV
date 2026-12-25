## cg_sv39 — 1 bin chưa hit

### BIN-0727 — `cg_sv39.cp_sv39_translation_scenario.noncanonical_VA_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tách noncanonical fetch/load/store; setup Sv39/PMP hợp lệ, handler kiểm tra cause/EPC/tval. Fetch có thể hit scenario dù data-side còn lỗi; nếu hit fetch phải ghi rõ chưa đóng lỗi load/store.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv:65`.
- Lưu ý báo mentor: COV-065: người dùng báo noncanonical VA chỉ fault ở fetch.
