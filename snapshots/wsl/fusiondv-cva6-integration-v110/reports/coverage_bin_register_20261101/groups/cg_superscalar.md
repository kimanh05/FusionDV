## cg_superscalar — 1 bin chưa hit

### BIN-0726 — `cg_superscalar.cp_issue_count.issue_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Issue interface hiện tại là scalar; issue_2 được khai báo NA.
- Hướng xử lý: Xác nhận NA theo cấu hình hiện tại; chỉ áp dụng mục tiêu này cho thiết kế có issue width 2.
- Bằng chứng hiện có: superscalar_cov.sv: issue_2 NA; current scalar issue/ack interface cannot issue two
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv:18`.
