import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import fusiondv_riscvdv_pyflow as adapter


class TestPyflowAdapter(unittest.TestCase):
    def test_make_command_targets_exact_repository(self):
        root = Path('/tmp/riscvdv')
        cmd = adapter.make_command(root, Path('/tmp/dvoutput'), 42, 'riscv_arithmetic_basic_test', 'rv64imc')
        self.assertEqual(cmd[0], sys.executable)
        self.assertEqual(cmd[1], '/tmp/riscvdv/run.py')
        self.assertEqual(cmd[cmd.index('--seed') + 1], '42')
        self.assertEqual(cmd[cmd.index('--steps') + 1], 'gen')
        self.assertIn('pyflow', cmd)

    def test_invalid_test_rejected(self):
        with self.assertRaises(ValueError):
            adapter.make_command(Path('/tmp'), Path('/tmp'), 5, 'something_else', 'rv64imc')

    def test_preflight_reports_missing_without_claiming_generation(self):
        with tempfile.TemporaryDirectory() as tmp:
            result = adapter.check_environment(Path(tmp))
            self.assertEqual(result['status'], 'MISSING_PREREQUISITES')
            self.assertFalse(result['checks']['riscvdv_repo'])
            self.assertNotIn('GENERATED', result['status'])

    def test_generating_requires_real_new_file(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            repo = root / 'fake_repo'; repo.mkdir()
            (repo/'run.py').write_text('''import sys\nfrom pathlib import Path\nargs=sys.argv\nout=Path(args[args.index("--output")+1]); (out/"asm_test").mkdir(parents=True,exist_ok=True)\n(out/"asm_test"/"generated_0.S").write_text(".section .text\\n_start: addi a0,x0,1\\n")\n''')
            (repo/'yaml').mkdir(); (repo/'yaml'/'simulator.yaml').write_text('tool: pyflow')
            (repo/'pygen'/'pygen_src').mkdir(parents=True)
            fake_checks = {k: True for k in adapter.check_environment(repo)['checks']}
            with patch.object(adapter, 'check_environment', return_value={'checks': fake_checks}):
                result = adapter.run_pyflow(repo, root/'outputs', 42, 'riscv_arithmetic_basic_test', 'rv64imc')
            self.assertEqual(result['status'], 'GENERATED')
            self.assertEqual(result['assembly_count'], 1)
            self.assertTrue(Path(result['assemblies'][0]['path']).is_file())
            self.assertEqual(len(result['assemblies'][0]['sha256']), 64)

    def test_exit_zero_but_no_assembly_is_error(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            repo = root/'fake_repo'; repo.mkdir()
            (repo/'run.py').write_text('pass\n')
            fake_checks = {"riscvdv_repo":True,"riscvdv_pyflow_config":True,"riscvdv_pygen":True,
                           "PyYAML_module":True,"bitstring_module":True,"pyvsc_vsc_module":True}
            with patch.object(adapter, 'check_environment', return_value={'checks': fake_checks}):
                result = adapter.run_pyflow(repo, root/'outputs', 5, 'riscv_arithmetic_basic_test', 'rv64imc')
            self.assertEqual(result['status'], 'ERROR')
            self.assertEqual(result['assembly_count'], 0)


if __name__ == '__main__':
    unittest.main()
