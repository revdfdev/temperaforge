import sys
import unittest
from pathlib import Path

import importlib.util
from importlib.machinery import SourceFileLoader

BIN = Path(__file__).resolve().parents[1] / "bin"
loader = SourceFileLoader("quality_check", str(BIN / "quality-check"))
spec = importlib.util.spec_from_loader(loader.name, loader)
quality_check = importlib.util.module_from_spec(spec)
loader.exec_module(quality_check)


def report():
    return {
        "schema_version": 1,
        "change": "example",
        "risk": "normal",
        "requirements": [
            {
                "id": "AC-1",
                "statement": "The expected behaviour is covered",
                "status": "verified",
                "evidence": [
                    {"kind": "test", "reference": "test_example", "result": "passed"}
                ],
            }
        ],
        "checks": [
            {"id": "CHK-1", "command": "python -m unittest", "status": "pass", "result": "exit 0"}
        ],
        "findings": [],
        "outcome": "pass",
    }


class QualityCheckTests(unittest.TestCase):
    def test_accepts_complete_report(self):
        self.assertEqual(quality_check.validate(report()), "pass")

    def test_rejects_verified_requirement_without_evidence(self):
        value = report()
        value["requirements"][0]["evidence"] = []
        with self.assertRaisesRegex(quality_check.ReportError, "needs evidence"):
            quality_check.validate(value)

    def test_rejects_duplicate_requirement_ids(self):
        value = report()
        value["requirements"].append(dict(value["requirements"][0]))
        with self.assertRaisesRegex(quality_check.ReportError, "duplicate requirement id"):
            quality_check.validate(value)

    def test_failed_check_requires_fail_outcome(self):
        value = report()
        value["checks"][0].update(status="fail", result="exit 1")
        value["outcome"] = "pass"
        with self.assertRaisesRegex(quality_check.ReportError, "expected 'fail'"):
            quality_check.validate(value)

    def test_open_blocker_requires_fail_outcome(self):
        value = report()
        value["findings"].append({
            "id": "F-1", "description": "Data loss risk",
            "severity": "blocker", "status": "open"
        })
        value["outcome"] = "pass"
        with self.assertRaisesRegex(quality_check.ReportError, "expected 'fail'"):
            quality_check.validate(value)

    def test_partial_requirement_is_conditional(self):
        value = report()
        value["requirements"][0].update(status="partial")
        value["outcome"] = "conditional"
        self.assertEqual(quality_check.validate(value), "conditional")

    def test_all_checks_unrun_and_no_evidence_is_not_verified(self):
        value = report()
        value["requirements"][0].update(status="not_verified", evidence=[])
        value["checks"][0].update(status="not_run", result="Environment unavailable")
        value["outcome"] = "not_verified"
        self.assertEqual(quality_check.validate(value), "not_verified")

    def test_failed_requirement_requires_fail_outcome(self):
        value = report()
        value["requirements"][0].update(status="failed")
        value["outcome"] = "fail"
        self.assertEqual(quality_check.validate(value), "fail")

    def test_resolved_finding_requires_evidence(self):
        value = report()
        value["findings"].append({
            "id": "F-1", "description": "Incorrect retry behaviour",
            "severity": "high", "status": "resolved"
        })
        value["outcome"] = "pass"
        with self.assertRaisesRegex(quality_check.ReportError, "findings\\[1\\].evidence"):
            quality_check.validate(value)


if __name__ == "__main__":
    unittest.main()
