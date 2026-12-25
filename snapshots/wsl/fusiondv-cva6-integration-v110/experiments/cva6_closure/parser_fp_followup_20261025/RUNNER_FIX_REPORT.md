# Runner missing-trace fix
Original artifact: replay_20261025T153625Z was inspected first. dut.log is zero bytes; spike.log is 203222 bytes; dut_sandbox contains only empty logs/round1b. No result.json or saved exit codes exist. Original runner proceeded past subprocess.run to unconditional read_text despite a potentially nonzero DUT exit. Thus the Python exception is conclusively an unchecked missing output; the preceding DUT termination cause cannot be reconstructed from this artifact.

No trace with modification time in the failure window was found under experiments/cva6_closure. This is a scoped search, not proof that no trace exists anywhere. Same pinned simulator/ELF, isolated cwd, +tohost_addr=0x80001000 and --max-cycles=3000 work in both prior success and new replay. No competing DUT was observed before new invocation. Existing nonblocking flock and pgrep guard retained; lock file not removed. These guards cannot prove historical concurrency absence or prevent uncooperative external launches. Current dmesg search found no OOM/killed-process/segfault evidence. Historical timeout, signal and launch failures remain unproven because original returncodes were lost.

Backup: run_fp_repro.py.bak.20261025T154039698183Z
Changed: run_fp_repro.py
Added: test_run_fp_repro.py, runner_regression_tests.log, runner_fix.patch, RUNNER_FIX_REPORT.md
Runner is import-safe, returns explicit exit code, checkpoints result.json atomically, retains logs, records stage command/cwd/elapsed/rc/failure reason, checks missing/empty trace before parsing, and stops on Spike/DUT failure. Timeout wrapper limits unchanged: ISS 20s, DUT 90s, kill grace 5s, Python outer 110s. Outer timeout kills its own process group and waits, under lock. Pin checks and baseline verification retained. Reproduction requires pins, completion marker, 34/34 commits, exact FP signatures and differential FAIL. Reproduction success never means architectural equivalence.

Seven final regression tests PASS: missing trace, DUT failed, GNU timeout, Spike failed, successful reproduction using prior saved fixture, missing executable, actual outer-timeout process termination. Log: runner_regression_tests.log.
One real bounded invocation: replay_20261025T154126649094817Z.
Returncodes [0,0]; 34/34 commits; differences index 8 FSQRT.S f18 ffffffff4f2543d5 versus ffffffff4f2543d6, index 26 FDIV.S f19 ffffffff80000000 versus ffffffff7fc00000. DUT completion 414 cycles, stage elapsed 38.508s. Differential FAIL, reproduction REPRODUCED. Final postprocessing hardening was regression-tested against saved successful fixture; no second simulator invocation was needed.
Pinned baseline SHA256 unchanged: 7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba. Official baseline 506/2275 retained; no coverage merge, no upstream RTL changes, no artifact deletion.

Commands (from /home/kiman/fusiondv-cva6-integration-v110):
python3 -m unittest discover -s experiments/cva6_closure/parser_fp_followup_20261025 -p test_run_fp_repro.py -v
python3 experiments/cva6_closure/parser_fp_followup_20261025/run_fp_repro.py
