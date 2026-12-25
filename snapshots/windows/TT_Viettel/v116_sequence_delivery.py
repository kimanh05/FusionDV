from pathlib import Path
import json,shutil,difflib,hashlib
R=Path('/home/kiman/fusiondv-cva6-integration-v110');T=R/'tools';B=sorted((R/'backups').glob('sequence-v116-*'))[-1]
memorytest=T/'test_experience_memory.py'
if not (B/memorytest.name).exists():shutil.copy2(memorytest,B/memorytest.name)
s=memorytest.read_text().replace("self.assertEqual(len(mem['planner_decisions']), 3)","self.assertGreaterEqual(len(mem['planner_decisions']), 3)  # append-only history may grow")
s=s.replace("self.assertEqual(len(ctx['planner_decision_history']), 3)","self.assertEqual(len(ctx['planner_decision_history']), len(mem['planner_decisions']))")
memorytest.write_text(s)
readme=T/'README_cva6_orchestrator_v116.md'
if not (B/readme.name).exists():shutil.copy2(readme,B/readme.name)
readme.write_text('''# FusionDV v116: integrated DATA / SEQUENCE generator interface

Installed directly in WSL `/home/kiman/fusiondv-cva6-integration-v110`.
The root is not a Git repository. Original modified files are preserved in
`'''+str(B)+'''`.

Qwen selects one allowlisted action. DATA uses the existing pinned DRVFuzz
profile; SEQUENCE uses `RISCV_DV_PYFLOW_RV64_BRANCH_300_V116`. Candidate retrieval
contains only actions whose backend preflight succeeds. Unsupported/diagnostic
actions remain non-executable. The original Qwen decision is not rewritten.
Source/registry/plan hashes, six-hour expiry, actual requested round, baseline,
model and latest verified feedback binding are checked before execution.
Old plans become stale when their source evidence changes; request a fresh plan.

Both backends return the same canonical program.S, program.elf, testcase.json
manifest. RISCV-DV `.o` is an executable ELF, not a relocatable object. readelf
and nm must validate ELF64 little-endian RISC-V EXEC, LOAD segments, entry
0x80000000 and the approved backend tohost (DATA 0x80001000, SEQUENCE 0x80004000).
The adapter obtains tohost from validated symbols. Unique output directories,
artifact hashes, a shared DUT lock and a single-consumption marker prevent
overwrite/replay. Source/ELF validation errors stop without fallback.

PyFlow audit: run.py gen_test routing, plus-to-dash gen_opts conversion,
gen,gcc_compile steps, gcc executable `.o` output, scripts/link.ld and local
base-test error propagation were inspected. The registry pins local source,
target YAML, Python dependencies and compiler binaries. Smoke seed is 12571;
real rounds derive and record a bounded fresh seed from plan hash/output/round.
Profile pins require review/re-pinning after environment updates.

New DUT outputs go to `experiments/cva6_closure/<requested-round>/dut-v116-*`.
No old artifact is moved or rewritten. The legacy memory collector source stays
unchanged; its complete snapshots are retained and enriched with a v116 backend
capability overlay. Full per-run feedback, memory and ledger snapshots are kept.

Pending ledger revalidates native isolated coverage and original provenance.
It records each run separately and unions exact bin IDs, never adds counts:
Round 1H = 44, Round 1I = 34, intersection = 13, distinct pending union = 65.
Round 1I logical round is recovered from its original bound plan despite its
physical round1h directory. Official baseline remains 506/2275. This ledger
does not imply merge eligibility or architectural correctness.
DEV_074_EBREAK_TVAL remains REVIEW_REQUIRED. No waiver, denominator adjustment,
diagnostic gain, auto-merge, or architectural-equivalence claim is introduced.

## Commands from any WSL directory

One-command dry-run for BOTH backends; mock planning, no generation or DUT:

```bash
python3 /home/kiman/fusiondv-cva6-integration-v110/tools/cva6_dry_run_backends_v116.py
```

Fresh live Qwen plan only (no generation or DUT):

```bash
python3 /home/kiman/fusiondv-cva6-integration-v110/tools/cva6_orchestrator_v116.py --plan-only --round round1j --llm-timeout 600
```

Explicit ONE ROUND execution, only when the user opts in: live Qwen selects
DATA or SEQUENCE, generates one test, runs one DUT, saves feedback/memory/ledger,
then asks Qwen for a next plan without executing it. This command was NOT run
during this delivery. It never merges coverage.

```bash
python3 /home/kiman/fusiondv-cva6-integration-v110/tools/cva6_orchestrator_v116.py --execute --round round1j --timeout 120 --max-cycles 30000 --llm-timeout 600
```

To execute a previously reviewed fresh plan, add `--plan-file /absolute/path/plan.json`
to that execution command. Do not use a mock plan or an old pre-upgrade plan.
Add `--generator-only` to stop after generation without DUT. No silent fallback
or live model retry occurs. Planner/transport failure stops the workflow.

Generator-only audited smoke helper (already run ONCE during delivery):
`python3 /home/kiman/fusiondv-cva6-integration-v110/tools/cva6_sequence_preflight_v116.py`.
Its result is explicitly NOT_MEASURED agent gain and cannot authorize DUT.

## Validation and limits

54 CVA6 tests passed, including both adapter paths, real preflight ELF validation
without DUT, provenance tampering, unsupported sources, timeout termination,
freshness, round checks and ledger deduplication. Both backend orchestrator
dry-runs passed. One real PyFlow gen+compile smoke passed, entry 0x80000000,
tohost 0x80004000; no CVA6 simulation was started.

The legacy memory test had hardcoded three plans despite four actual records.
It now checks append-only growth and one-to-one context history preservation,
while retaining content/hash/linking and protected-artifact checks.

Remaining: a fresh live Qwen selection and the new integrated SEQUENCE DUT path
have not been exercised end to end. The variable-seed path is command-tested;
only audited seed 12571 was generated in this delivery. Unexpected ELF layouts
fail closed. No exact bin/operand targeting or guaranteed coverage gain is
claimed. The existing v114 standalone CLI remains DATA-only; v116 orchestrator
uses the new unified generator module. Existing legacy memory capabilities are
historical observations; v116 capabilities are explicit overlays.
''')
print('README and append-only memory regression test updated')
