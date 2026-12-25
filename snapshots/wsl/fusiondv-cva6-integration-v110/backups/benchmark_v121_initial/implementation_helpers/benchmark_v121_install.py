from pathlib import Path
import ast,json,hashlib
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
# Separate worker preserves legacy adapter and its frozen provenance pins.
s=(R/'tools/cva6_dut_adapter_v116.py').read_text()
start=s.index('        import cva6_execution_runner_v114 as generator')
end=s.index("        result['generator_action']",start)
s=s[:start]+'''        import cva6_benchmark_v121 as bench
        import cva6_generators_v116 as generators
        selected=json.loads(plan.read_text())
        bench.validate_plan(selected, args.round)
        validation=generators.validate_manifest(runner,selected)
'''+s[end:]
s=s.replace("fusion / 'experiments/cva6_closure' / args.round", "runner.parent / 'dut' / args.round")
(R/'tools/cva6_benchmark_worker_v121.py').write_text(s)
