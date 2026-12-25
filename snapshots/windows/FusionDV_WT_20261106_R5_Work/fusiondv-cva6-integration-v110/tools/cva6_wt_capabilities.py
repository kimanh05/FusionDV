"""Exploratory mappings from WT sampler predicates to generator capabilities."""
import re

FP_BOUNDARY = re.compile(
    r"cg_(?P<group>[fd])_ext_conv\.cross_conv_opcode_boundary\."
    r"FCVT_(?P<dst>W|WU|L|LU|S|D)_(?P<src>W|WU|L|LU|S|D)_x_"
    r"(?P<edge>zero|min_in_range|max_in_range|just_below_min_or_above_max)"
)
INT = {"W", "WU", "L", "LU"}


def data_candidate(bin_id):
    match = FP_BOUNDARY.fullmatch(bin_id)
    if not match:
        return False
    group, dst, src, edge = match.group("group", "dst", "src", "edge")
    fp = {"f": "S", "d": "D"}[group]
    # Mirror the explicit bnd_mask cases. Int-to-FP never sets bit 3.
    return ((dst in INT and src == fp)
            or (dst == fp and src in INT and edge != "just_below_min_or_above_max"))


def sequence_candidate(bin_id):
    # Cross-format conversion support comes from Cascade's rv32d encoders.
    # The FP boundary overlap is intentional: Cascade already hit related
    # native conversions during WT R2 without operand targeting.
    return (data_candidate(bin_id)
            or re.fullmatch(r"cg_d_ext_conv\.cp_d_conv_opcode\.FCVT_(D_S|S_D)", bin_id) is not None
            or bin_id.startswith(("cg_rv64i_ctrl.", "cg_compressed.cp_instr_len_transition.",
                                  "cg_compressed.cp_halfword_pc.")))


def indexed_predicate(point, expression, index, source):
    """Resolve the three singleton-array ranges in the pinned hole set."""
    if (point, expression) == ("cp_field_pattern", "{[FP_F3_0:FP_F3_7]}"):
        token = f"FP_F3_{index}"
        if index < 8 and token in source and "int'(FP_F3_0) + h.raw[14:12]" in source:
            return token
    ranges = {"cp_pad_pattern": 32, "cp_ftran_pattern": 7}
    if point in ranges:
        width = ranges[point]
        if expression == f"{{[2:{width + 1}]}}" and index < width and f"walk_code(c.wval, {width})" in source:
            return str(2 + index)
    return None


# These requirements are anchored in actual sampler regions. They describe
# prerequisites for a directed test and independent validation.
REVIEW = {
    ("csr_cov.sv", "cp_cache_access_kind"): (
        "CA_RESET_READ", "Read CSR 0x7C0 or 0x7C1 before its first write after reset. "
        "Check reset CSR value and subsequent cache enable state independently."),
    ("csr_cov.sv", "cross_cache_csr_access_kind"): (
        "CA_RESET_READ", "Read the specified cache CSR before its first write after reset. "
        "Check the reset value and cache enable state with a PULP-aware oracle."),
    ("fp_ctrl_cov.sv", "cp_fp_csr"): (
        "c.addr inside", "Access ftran CSR 0x800 with the intended FS state. "
        "Check legality and PULP fprec behavior separately."),
    ("fp_ctrl_cov.sv", "cp_ftran_pattern"): (
        "walk_code(c.wval, 7)", "Issue a legal write to ftran CSR 0x800. "
        "Set the requested seven-bit pattern and verify the PULP fprec CSR independently."),
    ("exception_cov.sv", "cp_tval_contract_scenario"): (
        "tc = TC_NONE", "Drive the matching trap and observe target xTVAL on the post-trap sample. "
        "Validate cause, EPC, privilege and xTVAL independently, including SPEC_STRICT."),
    ("perf_cov.sv", "cp_counter_scenario"): (
        "inh_at_cy", "For mcountinhibit, read cycle/instret twice with a stable relevant inhibit bit. "
        "Compare the relation between reads under a counter-aware oracle."),
    ("memory_map_cov.sv", "cross_boundary_access"): (
        "hits_boundary(a, sz", "Drive the declared physical region and access type with translation disabled. "
        "Validate actual access size/address and device response or precise trap independently."),
    ("memory_map_cov.sv", "cp_access_type"): (
        "acc = A_LRSC", "Drive AMO or LR/SC with valid raw instruction and operands and no data translation. "
        "Validate memory effects and fault behavior using address/size and device or RAM semantics."),
    ("interrupt_cov.sv", "cp_priority_pending_set"): (
        "expected_winner(ps)", "Set the exact pending and enable mask at the interrupt trap. "
        "After-clear labels encode mask snapshots; they alone do not prove the prior clear occurred."),
    ("interrupt_cov.sv", "cp_msip_eligibility_scenario"): (
        "MS_CLEARED_NO_RETRIGGER", "Raise and clear MSIP, then independently check source and retrigger window."),
    ("sv39_cov.sv", "cp_mapping_visibility"): (
        "MV_OLD_BEFORE", "Warm translation, update the PTE and check the pre-fence mapping observation. "
        "Validate architectural constraints and after-fence behavior without assuming a required stale hit."),
    ("sv39_cov.sv", "cp_sfence_scope"): (
        "SFENCE_VMA", "Execute SFENCE.VMA with the exact rs1/rs2 classes; check the scoped translation effects."),
    ("trap_cov.sv", "cp_tval_payload_class"): (
        "tval_class(pt, tval)", "Trigger the matching trap, then check xTVAL and the sampler classification order."),
    ("perf_cov.sv", "cp_hpm_access"): (
        "HA_M_RD", "Select a sampled machine HPM CSR and issue the requested read/write. "
        "Validate CSR legality, implemented counter state and PULP configuration."),
}


def review_open_bin(entry):
    sv = entry["sampler"]
    point = entry["id"].split(".")[1]
    filename = entry["source"].rsplit("/", 1)[-1]
    label = sv["label"]
    regions = sv["sampler_regions"]
    status = "UNKNOWN"
    reason = "Resolve end-to-end stimulus and validate the exact sampler event with a directed replay."
    anchors = []
    constraints = {
        ("exception_cov.sv", "cross_ecall_source_target"): ("impossible", {"S_x_S"}),
        ("compressed_cov.sv", "cross_c_alu_imm"): ("nop_imm", {"c_nop_x_min_legal", "c_nop_x_max_legal"}),
        ("csr_cov.sv", "cross_csr_legality"): ("unimpl_commit", {f"unimplemented_x_{p}_x_commit" for p in "MSU"}),
        ("csr_cov.sv", "cross_status_field_value"): ("mpp_h", {"MPP_x_value_2"}),
        ("atomic_cov.sv", "cross_aq_rl_main_ram"): (
            "not_ram", {f"aqrl_{a:02b}_x_{r}" for a in range(4)
                        for r in ("BootROM_no_AMO_no_LRSC", "MMIO_AMO_no_LRSC", "cache_controlled_LRSC_AMO")}),
    }
    constraint = constraints.get((filename, point))
    if constraint and label in constraint[1] and sv["all_terms_resolved"]:
        anchors = [r for r in sv["cross_constraints"] if r["sv"].startswith(f"ignore_bins {constraint[0]} ")]
        if anchors:
            status = "SAMPLER_NATIVE_MISMATCH"
            reason = "Both component values resolve, but this cross has an explicit ignore rule for the pair. Investigate native instrumentation."
    if (filename, point) == ("compressed_cov.sv", "cross_c_alu_reg") and sv["all_terms_resolved"]:
        terms = set(sv["resolved_terms"].values())
        anchors = [
            r for r in sv["cross_constraints"]
            if r["sv"].startswith("ignore_bins ")
            and all(term.strip("{}") in r["sv"] or
                    any(value == term and f"cp_c_reg_class.{name}" in r["sv"]
                        for name, value in sv["resolved_terms"].items())
                    for term in terms)
        ]
        if anchors:
            status = "SAMPLER_NATIVE_MISMATCH"
            reason = "Pinned compressed-register ignore rule intersects the exact opcode/register-class pair."
    impossible = {
        "cg_privilege.cross_xret_mprv_clear.MRET_to_M_x_required_and_observed":
            ("pend_is_xret && pend_mprv && post != riscv::PRIV_LVL_M",
             "MRET to M makes oblig false. cp_mprv_clear requires oblig."),
        "cg_trap_vector.cross_mode_target_check.Direct_x_PC_equals_BASE_plus_4xcause":
            ("else if (vec_vect && pt.is_irq && hpc == exp_rtl)",
             "Both assignments of TC_BASE_4XCAUSE require vec_vect && pt.is_irq. Direct requires !vec_vect."),
    }
    if entry["id"] in impossible and entry["oracle"] == "UNOBSERVED" and sv["all_terms_resolved"]:
        token, proof = impossible[entry["id"]]
        anchors = [r for r in regions if token in r["sv"]]
        if anchors:
            status, reason = "UNREACHABLE_PROVEN", proof
    if filename == "fence_t_cov.sv":
        token = {"cp_opcode0b": "7'h0B", "cp_field_pattern": "FENCE_T && h.raw_vld",
                 "cp_pad_class": "fence_t_pad[31:0]", "cp_pad_pattern": "walk_code(c.wval, 32)",
                 "cp_ceil_high_zero": "c.rdata[63:33]", "cp_ceil_relation": "cif.ft_ceil_meas",
                 "cp_ceil_trigger": "cif.ft_src_sel", "cp_prefence_activity": "seq_st_wait",
                 "cp_observed_effect": "FT_RST_UARCH"}.get(point)
        anchors = [r for r in regions if token and token in r["sv"]]
        if anchors and sv["all_terms_resolved"]:
            status = "NEEDS_GENERATOR"
            reason = ("Pinned generator contracts lack a directed PULP FENCE_T/custom CSR sequence. "
                      "Validate decode, CSR values or controller transitions with a PULP-aware oracle.")
    if (filename, point) in REVIEW and status == "UNKNOWN":
        token, requirement = REVIEW[filename, point]
        anchors = [r for r in regions if token in r["sv"]]
        if anchors:
            reason = requirement
    oracle = "NEEDS_ORACLE" if entry["oracle"] == "OBSERVED_UNVALIDATED" else "REPLAY_REQUIRED"
    if oracle == "NEEDS_ORACLE" and status == "UNKNOWN" and sv["all_terms_resolved"] and regions:
        status = "NEEDS_ORACLE"
        if not anchors:
            reason = ("Historical raw hit is recorded. Reproduce the exact event with an independent "
                      "reference; commit equality alone does not validate trap or internal state.")
    return dict(status=status, reason=reason, oracle=oracle,
                confidence="SOURCE_REVIEW" if anchors else "INSUFFICIENT_FOR_STIMULUS_CLASS",
                source_lines=[r["line"] for r in anchors],
                executable_backends=list(entry["candidates"]),
                independent_oracle=("WT/Spike scoped commit gate plus exact native hit for eligible "
                                    "non-trap programs" if entry["candidates"] else None))
