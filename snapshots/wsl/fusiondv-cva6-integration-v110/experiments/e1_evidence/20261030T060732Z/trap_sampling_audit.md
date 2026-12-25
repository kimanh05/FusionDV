# Audit cg_trap_context 215/220

| Coverpoint/cross | Hit | Total |
| --- | --- | --- |
| cp_context_field | 3 | 3 |
| cp_delegation_scenario | 2 | 5 |
| cp_scratch_csr | 2 | 2 |
| cp_scratch_pattern | 66 | 66 |
| cp_target_priv | 2 | 2 |
| cp_tval_payload_class | 2 | 4 |
| cross_scratch_csr_pattern | 132 | 132 |
| cross_target_priv_context_field | 6 | 6 |

Có 200 bin scratch: 66 pattern + 2 CSR + 132 cross. Một test lặp ghi/readback mscratch và sscratch với 0, all-ones, 64 walking-one có thể chạm đủ 200 bin; số test ít không đồng nghĩa ít bin.

Collector: src/cov/trap_cov.sv:59–94, 140–170. Scratch sample khi CSR hợp lệ, không illegal, không read, địa chỉ 0x340/0x140. Giá trị lấy từ cif.csr.wval: đây là quan sát thao tác ghi, không phải tự nó xác nhận readback. Test có csrr/bne riêng để kiểm tra. Context sample kiểm tra epc/cause/tval sau trap; delegation là quan sát destination. Chưa chứng minh độc lập toàn bộ correctness của tín hiệu cif hoặc cross lowering trong Verilator. Không dùng 97.73% để signoff trap.

| Bin còn thiếu |
| --- |
| cg_trap_context.cp_delegation_scenario.S_ECALL_cause9_forced_to_M |
| cg_trap_context.cp_delegation_scenario.U_interrupt_delegated_to_S |
| cg_trap_context.cp_delegation_scenario.U_interrupt_not_delegated_to_M_or_higher_path |
| cg_trap_context.cp_tval_payload_class.PC |
| cg_trap_context.cp_tval_payload_class.zero |
