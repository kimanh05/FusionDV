# WSL integration, 2026-10-29

Installed from the user's Drive file E1_CVA6_Python_Directed_Generator_v2.zip
(file ID 1Y5tZjiv8nOXU87mEsE-HYFZ4ao3TTKYa).

The original runner is preserved as run_e1.py.drive_v2_original.
Local fixes: enforce E0=856/2275; require valid, matching coverage before
accepting candidate bins; return a nonzero exit status for failed tests or
baseline hash changes; use Asia/Saigon UTC+7 for output timestamps.

Run in Ubuntu:

```bash
~/riscv-tools/dvvenv/bin/python ~/fusiondv-cva6-integration-v110/tools/e1_directed_starter/run_e1.py --families csr,memory,illegal,atomic,branch --count 2 --seed 20261029 --execute
```

Each run creates a unique folder in experiments/e1_python_directed containing
the manifest, generated Assembly, ELF, linker script, individual tool logs,
native RTL coverage, inventory.csv, and summary.json. No coverage is merged.
The .tohost linker section is explicitly fixed at 0x80004000 and checked with nm.

PASS means embedded self-checks completed independently in Spike and RTL.
Spike exit 0 is recorded, but no RTL/Spike instruction trace or signature
comparison is performed. New bins remain E1 candidates; E0 is never rewritten.
No PyFlow, Questa, Xcelium, or commercial simulator license is needed.
