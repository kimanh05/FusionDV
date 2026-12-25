import unittest

import cva6_hole_analysis as analysis
import cva6_campaign_wt as wt


class R4HoleAnalysisTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.holes = analysis.inventory()

    def test_exact_universe_and_oracle_queue(self):
        keys, scope, observed, validated = analysis.baseline()
        self.assertEqual((len(scope), len(observed), len(validated)), (2020, 1664, 1621))
        self.assertEqual(set(self.holes), scope - validated)
        summary = analysis.summarize(self.holes)
        self.assertEqual(set(summary["oracle_queue"]), observed - validated)
        self.assertEqual(summary["old_unmapped"], 382)
        for bin_id, hole in self.holes.items():
            self.assertEqual(hole["native_metadata"]["h"], bin_id)
            self.assertIn(hole["native_metadata"]["f"], keys[bin_id])
            self.assertEqual(hole["sampler"]["line"], int(hole["native_metadata"]["l"]))

    def test_fp_overlap_requires_sampler(self):
        bin_id = "cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range"
        entry = self.holes[bin_id]
        self.assertEqual(set(entry["candidates"]), {wt.DATA, wt.SEQUENCE})
        self.assertEqual(entry["oracle"], "OBSERVED_UNVALIDATED")
        self.assertEqual(analysis.candidates({**entry, "source": "src/cov/unrelated.sv"}), [])
        self.assertEqual(analysis.candidates({**entry, "status": "NEEDS_HARNESS"}), [])

    def test_diagnostic_bug_and_sampler_impossibility(self):
        entry = self.holes["cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow"]
        self.assertEqual(entry["status"], "BLOCKED_KNOWN_BUG")
        self.assertEqual(entry["candidates"], [])
        blocked = [h for h in self.holes.values() if h["prior_disposition"] == "SAMPLER_MASK_CANNOT_EMIT"]
        self.assertTrue(blocked)
        self.assertTrue(all(h["status"] == "UNREACHABLE_PROVEN" and not h["candidates"] for h in blocked))
        self.assertFalse(any(wt.STATE in h["candidates"] for h in self.holes.values()))

    def test_ordering_keeps_both_genuine_profile_options(self):
        _, scope, obs, val = analysis.baseline()
        ranked = wt.rank(scope, obs, val, [], holes=self.holes)
        self.assertEqual({c["id"] for c in ranked if c["missing_bin_count"]}, {wt.DATA, wt.SEQUENCE})
        for candidate in ranked:
            if candidate["examples"]:
                self.assertIn(candidate["examples"][0], obs - val)

    def test_singleton_array_values_and_scoped_cross_declarations(self):
        pad = self.holes["cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[31]"]["sampler"]
        self.assertEqual(pad["term_details"][0]["value"], "33")
        self.assertEqual(pad["clock"], "posedge cif.clk")
        cross = self.holes["cg_exception.cross_ecall_source_target.S_x_S"]
        self.assertTrue(cross["sampler"]["all_terms_resolved"])
        self.assertEqual([r["coverpoint"] for r in cross["sampler"]["term_details"]],
                         ["cp_ecall_source", "cp_target_priv"])
        self.assertEqual(cross["requirements"]["status"], "SAMPLER_NATIVE_MISMATCH")
        self.assertFalse(cross["candidates"])

    def test_sampler_proof_does_not_grant_validation(self):
        hole = self.holes["cg_trap_vector.cross_mode_target_check.Direct_x_PC_equals_BASE_plus_4xcause"]
        self.assertEqual(hole["status"], "UNREACHABLE_PROVEN")
        self.assertIn(hole["id"], analysis.inventory())
        self.assertFalse(hole["candidates"])

    def test_raw_only_never_validates(self):
        observed, validated = set(), set()
        self.assertEqual(wt.apply_feedback({"a"}, observed, validated, {"a"}, False), (["a"], []))
        self.assertEqual(wt.apply_feedback({"a"}, observed, validated, {"a"}, True), ([], ["a"]))


if __name__ == "__main__":
    unittest.main()
