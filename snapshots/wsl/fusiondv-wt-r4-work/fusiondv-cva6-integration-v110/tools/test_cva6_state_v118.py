import copy,unittest
import cva6_state_bmc_v118 as b
from cva6_state_replay_v118 import operands
class StateContract(unittest.TestCase):
    def test_unavailable_even_with_valid_pins(self):
        result=b.preflight()
        self.assertFalse(result['execution_ready'])
        self.assertEqual(result['candidate_bins'],[])
        self.assertEqual(result['witness_to_dut'],'NOT_PROVEN')
    def test_drift_rejected(self):
        import json
        cfg=json.loads(b.PROFILE.read_text()); key=next(iter(cfg['pins']))
        cfg['pins'][key]='0'*64
        with self.assertRaisesRegex(ValueError,'pin mismatch'): b.preflight(cfg)
    def test_operand_reconstruction(self):
        self.assertEqual(operands('$var wire 64 n1 operand_a $end\n$var wire 64 n2 operand_b $end\nb10000 n1\nb10 n2'),(16,2))
    def test_unstable_rejected(self):
        with self.assertRaisesRegex(ValueError,'unstable'):
            operands('$var wire 64 n1 operand_a $end\nb10000 n1\nb10001 n1')
    def test_agent_allowlist_closed(self):
        import cva6_generators_v116 as g
        path,cfg=g.profile(b.ACTION)
        self.assertEqual(cfg['id'],'CVA6_JALR_PROXY_BMC_V120')
        self.assertFalse(cfg['full_core_bmc'])
        self.assertFalse(b.preflight()['execution_ready'])
if __name__=='__main__': unittest.main()
