#!/usr/bin/env python3
"""Build the shipped oracle table from the reviewed class table plus documented overrides."""
import json
import re
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
INT = r"(W|WU|L|LU)"
OVERRIDES = [
    dict(pattern=rf"cg_[fd]_ext_conv\.cross_conv_opcode_boundary\.FCVT_{INT}_[SD]_x_.*", add=["FPR_RESULT"], remove=[],
         reason="The class comes from the FP source operand, so the FP write stream must prove that operand."),
    dict(pattern=rf"cg_[fd]_ext_conv\.cross_conv_opcode_boundary\.FCVT_[SD]_{INT}_x_.*", add=["GPR_RESULT"], remove=[],
         reason="The class comes from the integer source operand, so the GPR write stream must prove that operand."),
    dict(pattern=r"cg_[fd]_ext_conv\.cp_boundary_class\..*", add=["FPR_RESULT", "GPR_RESULT"], remove=[],
         reason="Reached from both conversion directions, so both operand streams must be proven."),
    dict(pattern=r"cg_sv39\.cp_sv39_translation_scenario\.noncanonical_VA_fault", add=["TRAP_TVAL"], remove=[],
         reason="sv39_cov.sv samples noncanon(cif.trap.tval), so the bin reads tval."),
    dict(pattern=r"cg_interrupt\..*no_take.*", add=["GPR_RESULT", "MIP_READ"], remove=[],
         reason="The event is pending state, and INTERRUPT is vacuous when nothing is taken."),
    dict(pattern=r"cg_interrupt\.cp_irq_source\..*", add=["MIP_READ"], remove=[],
         reason="The bin needs the source to be seen pending or taken in a compared way."),
    dict(pattern=r"cg_perf\.cp_counter_scenario\.(mcycle_read|S_cycle_mcounteren1_allow|U_cycle_both_gates1_allow)",
         add=[], remove=["MICROARCH"],
         reason="perf_cov.sv tests access legality, privilege and enable gates, not the counter value."),
    dict(pattern=r"cg_perf\.cp_hpm_access\.lower_priv_allow_when_gates1", add=[], remove=["MICROARCH"],
         reason="perf_cov.sv tests access legality, privilege and enable gates, not the counter value."),
    dict(pattern=r"cg_perf\.cp_hpm_index\.hpm\[[0-5]\]", add=[], remove=["MICROARCH"],
         reason="The index comes from the CSR address, not from a counter value."),
    dict(pattern=r"cg_perf\.cp_hpm_scenario\.hpm\[[0-5]\]_x_lower_priv_allow_when_gates1", add=[], remove=["MICROARCH"],
         reason="perf_cov.sv tests access legality, privilege and enable gates, not the counter value."),
    dict(pattern=r"cg_perf\.cp_hpm_scenario\.hpm\[[3-5]\]_x_machine_write", add=[], remove=["MICROARCH"],
         reason="The write value is compared against Spike, and the bin needs no counter value."),
    dict(pattern=r"cg_memory_map\.cp_boundary_address\.(BOOTROM_start|CLINT_start|CLINT_middle|CLINT_end_minus_1|PLIC_start)",
         add=["LOAD_MEM", "STORE_MEM"], remove=["MICROARCH"],
         reason="Address, kind and response are compared; Spike and the DUT agree on these registers in the corpus."),
    dict(pattern=r"cg_memory_map\.cp_region\.(CLINT|PLIC)", add=["LOAD_MEM", "STORE_MEM"], remove=["MICROARCH"],
         reason="Address, kind and response are compared; Spike and the DUT agree on these registers in the corpus."),
    dict(pattern=r"cg_memory_map\.cross_boundary_access\.(BOOTROM_start|CLINT_start|CLINT_middle|CLINT_end_minus_1|PLIC_start)_x_R",
         add=["LOAD_MEM", "GPR_RESULT"], remove=["MICROARCH"],
         reason="A read is compared through the load address and the value reaching rd."),
    dict(pattern=r"cg_memory_map\.cross_boundary_access\.(CLINT_start|CLINT_middle|CLINT_end_minus_1|PLIC_start)_x_W",
         add=["STORE_MEM"], remove=["MICROARCH"],
         reason="A write is compared through the store address and data."),
]
BASELINE_DROPS = {
    "cg_memory_map.cross_boundary_access.RAM_start_x_X":
        "Every run fetches 0x80000000 once and that fetch is the first compared commit, so it is inside the window.",
}
STALE_RATIONALE = (("ignores src[63:32]", "reads the operand through f32_unbox"), ("no box check", "NaN-unboxed by patch 0002"),
                   ("zero is falsely reachable", "only a boxed zero reaches this bin"), ("false-credit paths", "boxing-sensitive paths"))


def main():
    table = json.loads((R / "r7/provenance/oracle_classes.json").read_text())
    applied = []
    for rule in OVERRIDES:
        matched = [key for key in table["bins"] if re.fullmatch(rule["pattern"], key)]
        if not matched:
            raise SystemExit(f"Override matches nothing: {rule['pattern']}")
        for key in matched:
            table["bins"][key] = sorted((set(table["bins"][key]) | set(rule["add"])) - set(rule["remove"]))
        applied.append(dict(rule, bins=len(matched)))
    for rule in table["rules"]:
        for old, new in STALE_RATIONALE:
            rule["rationale"] = rule["rationale"].replace(old, new)
    table["r7_overrides"] = applied
    out = R / "fusiondv-cva6-integration-v110/configs"
    (out / "wt_oracle_classes.json").write_text(json.dumps(table, indent=0, sort_keys=True))
    baseline = json.loads((R / "r7/boot_baseline/hits.json").read_text())
    for key in BASELINE_DROPS:
        baseline.pop(key)
    (out / "wt_boot_baseline.json").write_text(json.dumps(dict(sorted(baseline.items())), indent=0))
    for row in applied:
        print(row["bins"], row["pattern"][:70], "+", row["add"], "-", row["remove"])


if __name__ == "__main__":
    main()
