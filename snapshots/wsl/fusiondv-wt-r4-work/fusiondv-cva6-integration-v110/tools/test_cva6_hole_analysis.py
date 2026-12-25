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

    def test_raw_only_never_validates(self):
        observed, validated = set(), set()
        self.assertEqual(wt.apply_feedback({"a"}, observed, validated, {"a"}, False), (["a"], []))
        self.assertEqual(wt.apply_feedback({"a"}, observed, validated, {"a"}, True), ([], ["a"]))


if __name__ == "__main__":
    unittest.main()
