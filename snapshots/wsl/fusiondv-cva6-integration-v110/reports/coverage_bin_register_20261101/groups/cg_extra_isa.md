## cg_extra_isa — 2 bin chưa hit

### BIN-0211 — `cg_extra_isa.cp_exact_opcode.C_ZEXT_H`

- Trạng thái: Đã có mismatch; chờ review RTL/ISA/config.
- Vì sao/chướng ngại: Opcode ZEXT.H/C.ZEXT.H bị RTL báo illegal trong lượt đã lưu, Spike thực thi được.
- Hướng xử lý: Xác nhận ISA extension/revision và config, kiểm tra decoder. Nếu contract hỗ trợ thì mở lỗi RTL; nếu không, xác nhận NA theo cấu hình. Không đổi expected thành illegal để ép closure.
- Bằng chứng hiện có: extra_isa_corners/zcb_corners; candidate CAND_ZEXT_H_SUPPORT.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv:63`.

### BIN-0212 — `cg_extra_isa.cp_zbb_opcode.ZEXT_H`

- Trạng thái: Đã có mismatch; chờ review RTL/ISA/config.
- Vì sao/chướng ngại: Opcode ZEXT.H/C.ZEXT.H bị RTL báo illegal trong lượt đã lưu, Spike thực thi được.
- Hướng xử lý: Xác nhận ISA extension/revision và config, kiểm tra decoder. Nếu contract hỗ trợ thì mở lỗi RTL; nếu không, xác nhận NA theo cấu hình. Không đổi expected thành illegal để ép closure.
- Bằng chứng hiện có: extra_isa_corners/zcb_corners; candidate CAND_ZEXT_H_SUPPORT.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv:36`.
