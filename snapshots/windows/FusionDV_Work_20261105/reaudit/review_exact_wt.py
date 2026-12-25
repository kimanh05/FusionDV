"""Attach exact native-bin decisions to the current WT source evidence."""
from pathlib import Path
import sys

from audit import C, OUT, rows, sha, write


def finding(bin_id, reason):
    group, cross, leaf = bin_id.split('.', 2)
    if reason.startswith('OUT_OF_SCOPE_CUSTOM'):
        source = 'src/cov/csr_cov.sv' if reason.endswith('CSR') else 'src/cov/fence_t_cov.sv'
        return 'outside_directed_scope', source, 'User excluded custom CSR/FENCE.T from directed runs. Frozen native policy still includes this exact bin.'
    if reason == 'IMPOSSIBLE_COMPRESSED_OPERAND_FORM':
        op, cls = leaf.split('_x_', 1)
        refs = 'src/cov/compressed_cov.sv:85-118; src/cov/cva6_cov_pkg.sv:539-660; core/compressed_decoder.sv'
        if cross == 'cross_c_alu_reg':
            reg = {'c_addi16sp': 'constant x2', 'c_nop': 'h[11:7], constrained to zero by c_decode',
                   'c_lui': 'h[11:7], with x2 classified as C_ADDI16SP'}.get(op, 'compact register x8..x15')
            return 'proven_sampler_unreachable', refs, f'{op} collector rd = {reg}. It cannot enter {cls}.'
        if op in {'c_addi4spn', 'c_addi16sp', 'c_lui'}:
            return 'proven_sampler_unreachable', refs, f'{op} with zero immediate is rejected by RTL decoder and cannot reach the commit-only ALU sampler.'
        return 'retained_unproven_hint_path', refs, f'{op} zero reaches the immediate classifier as CI_ZERO if retired. The collector does not gate on zero_legal. A shift hint needs a raw-encoding probe.'
    if reason in {'INAPPLICABLE_FMV', 'INAPPLICABLE_NO_INT', 'INAPPLICABLE_I2F_OOR'}:
        source = 'src/cov/f_ext_cov.sv:150-177,209-216' if group == 'cg_f_ext_conv' else 'src/cov/d_ext_cov.sv:130-158,190-199'
        op, boundary = leaf.split('_x_', 1)
        predicate = 'bnd_mask default leaves all bits zero' if reason != 'INAPPLICABLE_I2F_OOR' else 'the opcode branch only sets bits 0–2, leaving out-of-range bit 3 zero'
        return 'proven_sampler_unreachable', source, f'{op} × {boundary}: {predicate}. Boundary sampling is guarded by bm[k].'
    if reason in {'INAPPLICABLE_ATOMIC_ON_BOOTROM', 'INAPPLICABLE_NOT_RAM'}:
        return 'harness_or_model_limit', 'src/cov/atomic_cov.sv:53-71,113-130; src/cov/memory_map_cov.sv:126-140', 'RTL covergroup declares an ignore clause for this pair. An access attempt and downstream atomic support are distinct. Frozen native key remains included pending reconciliation of cross metadata and collection.'
    if reason == 'INAPPLICABLE_IMPOSSIBLE':
        return 'proven_wt_delegation_mask', 'src/cov/exception_cov.sv:74-76,128-169; core/csr_regfile.sv:1360-1379,1716-1754', f'{leaf}: medeleg cannot set cause 9 or 11, M traps also bypass delegation. The post-trap sampler can only see the WT M target for this source.'
    if reason == 'INAPPLICABLE_M_SRC_DELEG':
        return 'proven_wt_delegation_mask', 'src/cov/interrupt_cov.sv:180-208; core/csr_regfile.sv:1384-1393,1716-1754', f'{leaf}: mideleg admits only SSIP/STIP/SEIP in WT. GD_SIP_VISIBLE explicitly requires the delegation bit, GD_TAKE_S requires the actual S target.'
    if reason == 'INAPPLICABLE_MPP_H':
        return 'possible_dut_or_model_issue', 'src/cov/csr_cov.sv:158-166; core/csr_regfile.sv:1339,1824,2027-2040', 'Sampler takes mstatus.mpp at MRET. MSTATUS write has a whole-value assignment. RVH=0 alone does not prove value 2 is rejected on all RTL paths.'
    if reason == 'INAPPLICABLE_UNIMPL_COMMIT':
        return 'possible_classifier_gap', 'src/cov/cva6_cov_pkg.sv:767-788; src/cov/cva6_cov_top.sv:280-298; src/cov/csr_cov.sv:57-65,125-151', 'CSRC_UNIMPL is the complement of a hand-maintained whitelist. Commit is derived from commit_ack_i[0]. Prove equivalence to CSR decode for this privilege before excluding.'
    raise ValueError((bin_id, reason))


def main():
    source = rows(OUT / 'audit_479.tsv')
    assert len(source) == 479 and len({r['bin'] for r in source}) == 479
    policy = {r['bin']: r['decision'] for r in rows(OUT / 'frozen_policy.tsv')}
    output = []
    for row in source:
        if row['classification'] == 'SUSPECT/UNPROVEN':
            category, refs, rationale = finding(row['bin'], row['old_reason'])
        elif row['classification'] == 'TESTBENCH_LIMIT_ONLY':
            category, refs, rationale = 'harness_limitation', row['refs'], row['condition']
        else:
            continue
        path = Path(row['native_source'].rsplit(':', 2)[0])
        assert path.is_relative_to(C) and sha(path) == row['source_sha256']
        assert policy[row['bin']] == 'include'
        output.append(dict(bin=row['bin'], old_reason=row['old_reason'], category=category,
            frozen_decision='include', observed_seed=row['observed_count'], validated_seed=row['validated_count'],
            native_source=row['native_source'], source_sha256=row['source_sha256'], evidence=refs, rationale=rationale))
    assert len(output) == 280
    write(Path(sys.argv[1]), output)


if __name__ == '__main__':
    main()
