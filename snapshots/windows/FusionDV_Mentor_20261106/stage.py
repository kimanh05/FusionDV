from pathlib import Path
import json, os, shutil, subprocess, sys

src = Path.home() / "fusiondv-cva6-integration-v110"
tools = Path.home() / "riscv-tools"
root = Path(sys.argv[1])
fusion = root / src.name
dut = tools / "cva6-pulp-v1.0.0"
output = root / "riscv-tools" / dut.name

def copy(a, b):
    b.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(a, b)

def tree(a, b):
    shutil.copytree(a, b, dirs_exist_ok=True,
                    ignore=shutil.ignore_patterns("__pycache__", "*.bak*", "*.pyc", ".git"))

for directory, patterns in {
    "tools": ("cva6_*.py", "cascade_cva6_handoff_v1.py", "fusiondv_experience_memory_v1.py",
              "test_*.py", "README*.md", "c70_checkpoint_20261105.py"),
    "configs": ("cva6_*.json", "coverage_goals.json"),
    "tests": ("*.py",),
    "docs": ("*.md",),
}.items():
    for pattern in patterns:
        for path in (src / directory).glob(pattern):
            copy(path, fusion / directory / path.name)
tree(src / "src", fusion / "src")
copy(src / "fusiondv.py", fusion / "fusiondv.py")
copy(src / "REPORT_STATE_V120_VI.md", fusion / "REPORT_STATE_V120_VI.md")
for rel in ("coverage_matrix_89.tsv", "known_issues_v1.json",
            "round1f/drvfuzz_cva6_isa_limited.log"):
    path = Path("experiments/cva6_closure") / rel
    copy(src / path, fusion / path)
for rel in ("src/cov",):
    tree(dut / rel, output / rel)
for rel in ("core/branch_unit.sv", "core/include/ariane_pkg.sv", "LICENSE", "Makefile.coverage.local",
            "work-ver-cov/Variane_testharness", "logs/round1g/coverage_round1g_merged.dat",
            "logs/round1g/bridge/round1g_coverage.json", "tests/round1e/cva6_verilator_bridge.py"):
    copy(dut / rel, output / rel)
(output / "logs/round1b").mkdir(parents=True)
# Restore the four original pinned inputs in the isolated copy only.
for name, backup in {
    "tests/round1e/cva6_verilator_bridge.py": "tests/round1e/scope_accounting_backup_20261104/cva6_verilator_bridge.py",
    "src/cov/pmp_cov.sv": "src/cov/pmp_cov.sv.bak_20261104_053245",
    "src/cov/atomic_cov.sv": "src/cov/atomic_cov.sv.bak_20261104_025234",
    "src/cov/cva6_cov_top.sv": "src/cov/cva6_cov_top.sv.bak_20261104_053707",
}.items():
    copy(dut / backup, output / name)

for config in ("cva6_sequence_cascade_v117", "cva6_runner_profiles_v114"):
    value = json.loads((src / "configs" / (config + ".json")).read_text())
    paths = list(value.get("pins", ())) + [value[k] for k in ("binary", "config") if k in value]
    for name in paths:
        p = Path(name)
        if p.is_relative_to(tools):
            copy(p, root / "riscv-tools" / p.relative_to(tools))
for pattern in ("LICENSE*", "README*"):
    for dirname in ("cascade-meta", "DRVFuzz-cva6-rv64imafdc/DRVFuzz"):
        for p in (tools / dirname).glob(pattern):
            if p.is_file():
                copy(p, root / "riscv-tools" / dirname / p.name)
drv = tools / "DRVFuzz-cva6-rv64imafdc/DRVFuzz"
for rel in ("src", "scripts", "riscv_impls_bins"):
    tree(drv / rel, root / "riscv-tools" / drv.relative_to(tools) / rel)
for rel in ("Cargo.toml", "Cargo.lock", "readme.md"):
    copy(drv / rel, root / "riscv-tools" / drv.relative_to(tools) / rel)
copy(dut / "tests/round1/ariane_tb_cov.cpp", output / "tests/round1/ariane_tb_cov.cpp")
for path in (tools / "cascade-venv/lib/python3.12/site-packages").iterdir():
    dest = root / "riscv-tools/cascade-site-packages" / path.name
    if path.is_dir():
        tree(path, dest)
    elif path.is_file():
        copy(path, dest)
python = root / "riscv-tools/cascade-venv/bin/python3"
python.parent.mkdir(parents=True)
python.write_text("""#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")/../.." && pwd)"
export PYTHONPATH="$here/cascade-site-packages${PYTHONPATH:+:$PYTHONPATH}"
exec /usr/bin/python3 "$@"
""".replace(r"\$", "$"))
python.chmod(0o755)
evidence = root / "evidence"
copy(src / "experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1/e0_observed_plus_validated_arch.dat",
     evidence / "E0_frozen.dat")
for name in ("observed.dat", "validated.dat", "summary.json"):
    copy(src / "reports/directed_selfcheck_final_20261105" / name, evidence / "wt" / name)
for campaign in ("campaign_8cd8e6ee1610", "campaign_98268a02e6e8"):
    for name in ("result.json", "final_summary.json", "source_hashes.json"):
        p = src / "experiments/cva6_closure" / campaign / name
        if p.exists():
            copy(p, evidence / campaign / name)
for name in ("C70_traditional_20261105.zip", "blind_c70_inputs.zip", "benchmark_protocol.json",
             "directed_selfcheck_summary.json", "BAO_CAO_SELF_CHECK_VI.md", "summary.json",
             "reaudit/protected_sha256.json", "reaudit/followup_wt/hpd_smoke.json",
             "reaudit/followup_wt/verified_summary.json", "reaudit/followup_wt/wt_evidence.tar.gz",
             "reaudit/followup_wt/hpd_smoke_evidence.tar.gz", "reaudit/followup_wt/BAO_CAO_TIEP_TUC_WT_VI.md"):
    copy(Path.cwd() / "FusionDV_Work_20261105" / name, evidence / name)
for name, source in (("cva6-git.txt", ["git", "rev-parse", "HEAD"]),
                     ("cva6-submodules.txt", ["git", "submodule", "status", "--recursive"]),
                     ("cva6-status.txt", ["git", "status", "--short"])):
    (evidence / name).write_text(subprocess.check_output(source, cwd=dut, text=True))
for name in ("release_edit.py",):
    subprocess.run([sys.executable, str(Path(__file__).with_name(name)), str(root)], check=True)

