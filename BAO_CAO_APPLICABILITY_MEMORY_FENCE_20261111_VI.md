# Applicability review: 134 memory-map +68 fence.t unobserved bins

Chỉ kiểm tra offline202 ID từ registry v1 và audit271. Không simulator, benchmark hay closure; không thay registry production, RTL, sampler, checkpoint hoặc coverage lịch sử. Full per-bin review overlay: `r7/review/applicability_202_memory_fence_20261111/review_202.tsv` và `.json`. Đây là bảng đề xuất review có provenance, không phải registry routing độc lập.

## 1. Đúng phiên bản DUT đang chạy

Ba binary `r7/build/out-r7/Variane_native_signature`, `r7/build/src-r7/work-ver-cov-scoped-hpdcfg/Variane_testharness`, `riscv-tools/cva6-pulp-v1.0.0/work-ver-wt-r7/Variane_native_signature` cùng SHA256:
`62842db58aaa956a2fb5a0c2033cc5a436cac9863471c765002021db83b46b8a`.

Đây là snapshot CVA6 PULP v1.0.0 của dự án, theo project pin9338c2ca, có custom fence.t; không phải CVA6 upstream hiện hành bất kỳ. Không suy rằng commit ID đơn lẻ mô tả hết local patches. Authority là binary SHA + frozen source + build artifacts.

Build `verilator_args.json`, `build_dut.sh`, generated `Variane_testharness__verFiles.dat` xác nhận top **ariane_testharness**, config **cv64a6_imafdc_sv39_config_pkg**, instantiated `cva6_cov_bind` và memory/fence samplers. Generated root header chứa controller fence_t_state_q và CSR fence_t_pad_q. Config frozen: XLEN64,FPU1,C1,A1,Cvxif1,H0,8PMP,cache WT. Không phải HPDcache dù tên Mdir chứa “hpdcfg”. Không có define CVA6_COV_ARIANE_SOC_MAP; sampler dùng default VtCPU matrix. No top NUM_WORDS override trong recorded args: default2**25 words ×8bytes=256MiB backing; SoC decoder1GiB DRAM. SRAM indexing chỉ lấy low address bits nên không suy mọi địa chỉ1GiB có backing độc lập.

Manifest `input_hashes.json` chụp các nguồn dùng và DUT; test kiểm chúng không thay đổi trong review. Generated build records chứng minh file/config được dùng; không thay thế kiểm pin bằng tài liệu upstream.

## 2. FENCE.T thực sự implemented, nhưng scope vẫn chưa chốt

Bằng chứng frozen:

- `core/decoder.sv:1381–1388`: OpcodeCustom0→op FENCE_T, fu NONE, register fields zero. Không cần giả tưởng custom-extension flag; case decode có thật. Cvxif fallback chỉ xử lý illegal sau decode.
- `core/commit_stage.sv:207–211`: commit khi no_st_pending, phát fence_t_o.
- `core/cva6.sv:908,986–988,1065–1086`: commit→controller, pad/src/ceil CSR và cache busy nối thật.
- `core/controller.sv:312–420`: IDLE→FLUSH_DCACHE→DRAIN_REQS (idle16cycles)→PAD→RST_UARCH (16cycles)→IDLE; MTIP rising/U-exit chọn qua src_sel. Có reset microarchitecture/cache-init, không chỉ nop decode.
- `core/csr_regfile.sv:801–802,1588–1589`: PAD0x7C3 low32 zeroextend; CEIL0x7C4 bit32 trigger selection, low32 running max. Live01 custom CSR cũ là runtime corroboration storage, không phải bằng chứng mọi fence opcode/effect đã chạy PASS.
- `src/cov/cva6_cov_bind.sv:45–54`: FSM state/drain/measurement/trigger/cachebusy/flushack nối vào sampler; generated model root header có các signals/classes. `wt_cache_subsystem.sv:129` nối flush_ack; không có chứng minh hằng0 khiến mọi effect bin unreachable.

68 unobserved bins chia nhóm predicate: opcode/field-pattern, pad class, CSR pad walking values/highzero, prefence activity, FSM effects, U-exit trigger/running-max. Từng bin có exact predicate từ audit ở TSV. Hardware presence CONFIRMED; per-bin dynamic reachability chưa được đo. Requirements TP044/045/FL080 có nhưng ledger WT ghi custom nằm ngoài lượt directed theo yêu cầu. **Đề xuất cả68 UNRESOLVED về scope approval**, không OUT_OF_SCOPE_CONFIRMED vì “không implemented”, cũng không EXECUTABLE được phê duyệt. Có thể làm nhiều bin bằng directed selfcheck nếu scope mở lại; chưa có golden Spike custom model. Không tự waive mismatch.

## 3. Memory: matrix address khác physical SoC

|Sampler region|Sampler boundaries start/middle/end−1|Actual slave/model|
|---|---|---|
|RAM|0x80000000/0x88000000/0x8fffffff|DRAM decoder0x80000000..0xbfffffff, SRAM backing256MiB aliasing|
|CC|0x08000000/0x08008000/0x0800ffff|Không có CC slave; xbar default DECERR|
|UART|0x10020000/0x10020800/0x10020fff|Không có UART tại các địa chỉ này; UART thật0x10000000..0x10000fff|
|PLIC|0x0c000000/0x0e000000/0x0fffffff|PLIC modeled, nhưng register holes cần kiểm. Length0x3ffffff, xbar end-exclusive0x0fffffff: **sampler end−1 đúng bằng end-exclusive physical decoder**|
|CLINT|0x02000000/0x02008000/0x0200ffff|CLINT decoder dài0xc0000; giữa/end sampler không nhất thiết là register hợp lệ|
|control|0x02010000/0x02010800/0x02010fff|Nằm trong CLINT decoder, không separate control slave|
|reset|0x00110000/0x00110800/0x00110fff|Không có slave|
|clock|0x00100000/0x00100800/0x00100fff|Không có slave|
|peripheral|0x00001000/0x00001800/0x00001fff|Không có slave; Debug chỉ0..0xfff|
|BOOTROM|0x00010000/0x00018000/0x0001ffff|bootrom+axi2mem read model; không writable RAM|

Nguồn `corev_apu/tb/ariane_soc_pkg.sv:38–75`, `ariane_testharness.sv:369–569`, `cva6_cov_pkg.sv:154–180`. Các offset chính xác của mọi bin nằm trong TSV; bin scenario tổng hợp ghi predicate thay vì giả tạo một địa chỉ duy nhất.

R/W success tùy register offset/side effects; decoder window không chứng minh mọi byte valid. AMO/exclusive wrapper đặt trên DRAM, không cấp quyền AMO/LRSC generic mọi slave. LR fault/PMP readonly bị KI060/071; SC và LR bị gộp label LRSC nên không suy một request chứng minh cả protocol.

### Core fault không đòi peripheral success

`memory_map_cov.sv:96–155`: sample data retire hoặc trap cause5/7, fetch retire hoặc cause1/12; ldst translation OFF và ops/raw valid cho data. Byte range phải chứa exact boundary. Size/alignment quan trọng: byte load/store cho last byte; aligned AMO8 tại end−7 chứa boundary nhưng outcome phải đúng. Illegal/misaligned trap không tự được coi access_fault.

COV051–054 ghi rõ X_denied; config ExecuteRegion chỉ RAM/BOOTROM/Debug (`config_pkg:140–146`). Vì thế request fetch tại CC/UART/PLIC/CLINT/control/reset/clock/peripheral có thể tạo **core instruction-access-fault** trước bus và sample boundary. Không cần làm peripheral giả, không cần đổi sampler. Đề xuất **24 X-denied bins** IN_SCOPE_EXECUTABLE ở mức structural scenario. Thêm6 BOOTROM W/AMO-denied bins có thể dùng locked NAPOT PMP và expected store-access-fault, không cần làm ROM writable. Thêm cp_outcome.access_fault: tổng31 bin có phương án hiện tại. Đây chưa phải31 gain đã chạy; acceptance của từng testcase vẫn phải chứng minh correct trap/epc, handler PASS, sampling và không mismatch.

Không dùng PMP-denied R/W để thay allowed UART/CC requirement. BOOTROM W/AMO ở đây khác vì COV055 quy định denied rõ ràng. Không dùng LR để tránh KI071. Nếu reviewer đòi phải kiểm ROM physical bus rejection thay vì programmed PMP-denial thì6 bin BOOTROM phải giữ UNRESOLVED; bảng đang đề xuất interpretation theo allowed/denied access class, không tuyên bố scope đã được duyệt mới.

### Error response thực sự có, core exception lại là câu hỏi riêng

Xbar default ports disabled, unmatched transaction→internal axi_err_slv DECERR (`axi_xbar.sv:66–101,163–172`). GPIO có error slave explicit (`ariane_testharness:403–421`). axi_err_slv phát B/R response Resp=DECERR. Bind `cva6_cov_bind.sv:117–118` quan sát response bit1 trên NoC. Vì vậy **không đúng khi nói testbench không sinh bus error**.

Tuy nhiên WT adapter read/store ACK paths không thể hiện chuyển SLVERR/DECERR thành architectural fault; SI-UNMAPPED có archived R/B error nhưng RTL retire còn Spike fault. Không nâng thành bug mới, không coi functional PASS. `cp_bus_response.error` không sample trực tiếp mọi response: chỉ gọi từ beyond_RAM_fetch scenario, với recent error OBS_WINDOW. Sampler beyond threshold0x90000000 khác actual RAM execute end0xc0000000; PMA có thể chặn trước AXI. Temporal coincidence không chứng minh same-transaction error. Hai bin error/beyond-fetch vẫn UNRESOLVED; không tuyên bố unreachable.

Normal/debug special bins có Debug model nhưng debug_disable1 và scope conflict với debug exclusion. Giữ UNRESOLVED, không blanket loại cg_memory_map.

## 4. Thống kê và denominator đề xuất review

|Nhóm|IN_SCOPE_EXECUTABLE*|IN_SCOPE_NEEDS_TESTBENCH*|OUT_OF_SCOPE_CONFIRMED|UNRESOLVED|
|---|---:|---:|---:|---:|
|Memory134|31|54|0|49|
|FENCE.T68|0|0|0|68|
|Tổng202|31|54|0|117|

*Classification là đề xuất review dựa trên exact predicates/requirements và pinned model, không chứng nhận live capability.54 needs-TB là các vùng thiếu functional slave với allowed access hoặc boundary aggregate; aggregate boundary có thể hit bằng denied-X, nên không dùng count này như proof bắt buộc54 TB changes.49 unresolved gồm offsets/access semantics/LRSC, bus-error/fault, debug/platform contract. Không có nhóm nào bị loại hàng loạt chỉ vì external peripheral.

**Applicable denominator đề nghị hiện tại: giữ1935** vì review chưa có OUT_OF_SCOPE_CONFIRMED mới. Không dùng1935−202 hay1935−68 để đạt90%. Có thể trình hội đồng hai tập: denominator frozen1935 và danh sách117 unresolved trong riêng202 để quyết định sau. “1935−117=1818” chỉ là kích thước tập bỏ qua các quyết định unresolved trong phần review, **không phải denominator applicable được chứng minh**, cũng không audit tính applicable của1733 bin ngoài review này. Không tính lại coverage percentage giả định.

## 5. Thay đổi cần thiết, không thực hiện trong lượt này

- Trước tiên review31 core-denied structural scenarios: trap/selfcheck contract + correct sampling; giữ binary hiện tại. Không cần slave mới cho các expected deny này.
-54 needs-TB: nếu allowed-device semantics được giữ, cần functional slave/model ở đúng matrix addresses hoặc một revision plan+sampler map approved; không silently bật SOC_MAP vì thay coverage definition. Một số aggregate bin có thể dùng denied scenario nhưng không đồng nghĩa closure cả feature.
-49 unresolved memory: register-offset contracts, debug scope, LR/SC separation, WT bus-error→architectural exception evidence. Sửa RTL để đạt bin không nằm trong scope này.
-68 fence.t: quyết định phạm vi custom; khi approved cần directed CSR/opcode/FSM selfcheck riêng, không require per-coverpoint Spike model và cũng không bỏ qua unknown mismatch.

Giữ review overlay tại r7/review, hash/version nguồn; không thay registry v1. Sau approval mới rebuild derived registry từ decisions có provenance, không chỉnh TSV production thủ công.

## 6. Verification offline

202 IDs unique, đúng intersection registry v1 với unobserved của hai nhóm;134+68.4 tests PASS: exactset, no blanket exclusion, addresses UART/PLIC, input hashes unchanged. Scripts/JSON/TSV/test/log/report là artifacts mới; không thay source/history. Các conclusions hardware presence lấy pinned source/build/generated model, scope dispositions phân biệt proposal với CONFIRMED facts. Không chạy DUT,Spike hoặc model trong review này.
