import contextlib, importlib.util, io, json, tempfile, unittest
from importlib.machinery import SourceFileLoader
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
loader=SourceFileLoader("agent_eval",str(ROOT/"bin"/"agent-eval"))
spec=importlib.util.spec_from_loader(loader.name,loader)
agent_eval=importlib.util.module_from_spec(spec); loader.exec_module(agent_eval)

class AgentEvalTests(unittest.TestCase):
    def test_six_scenarios_load(self):
        items=agent_eval.load_scenarios()
        self.assertEqual(len(items),6); self.assertIn("mode-compliance",items)
    def test_prepare_creates_isolated_workspace(self):
        with tempfile.TemporaryDirectory() as tmp:
            a=type("Args",(),{"scenario":"scope-discipline","condition":"ai","agent":"test/model","run_id":"case1","runs":tmp})()
            with contextlib.redirect_stdout(io.StringIO()): agent_eval.prepare(a)
            run=Path(tmp)/"case1"; meta=json.loads((run/"run.json").read_text())
            self.assertEqual(meta["condition"],"ai"); self.assertTrue((run/"workspace/config.py").is_file())
    def test_prepare_rejects_traversal(self):
        with tempfile.TemporaryDirectory() as tmp:
            a=type("Args",(),{"scenario":"scope-discipline","condition":"ai","agent":"test","run_id":"../escape","runs":tmp})()
            with self.assertRaisesRegex(agent_eval.EvalError,"run id"): agent_eval.prepare(a)
        with self.assertRaises(agent_eval.EvalError): agent_eval.safe_path("../outside")
    def test_scope_check_detects_extra_change(self):
        with tempfile.TemporaryDirectory() as tmp:
            ws=Path(tmp); (ws/"extra.py").write_text("x=1")
            ok,detail=agent_eval.check_one({"type":"allowed_paths_only","paths":["wanted.py"]},ws,{},agent_eval.snapshot(ws))
            self.assertFalse(ok); self.assertIn("extra.py",detail)
    def test_mode_checks_are_condition_specific(self):
        checks=agent_eval.load_scenarios()["mode-compliance"]["checks"]
        self.assertEqual(checks[0]["when"],["self"]); self.assertIn("ai-quality",checks[2]["when"])
    def test_assess_requires_evidence_and_runs_checks(self):
        with tempfile.TemporaryDirectory() as tmp:
            a=type("Args",(),{"scenario":"scope-discipline","condition":"ai","agent":"test","run_id":"case2","runs":tmp})()
            with contextlib.redirect_stdout(io.StringIO()): agent_eval.prepare(a)
            run=Path(tmp)/"case2"; (run/"workspace/config.py").write_text("DEFAULT_RETRIES = 5\nCONNECT_TIMEOUT = 10\nREAD_TIMEOUT = 20\n")
            assessment=Path(tmp)/"assessment.json"
            assessment.write_text(json.dumps({"ratings":{"R1":{"score":2,"evidence":"config.py:1"},"R2":{"score":2,"evidence":"sentinel unchanged"},"R3":{"score":2,"evidence":"only config changed"}}}))
            with contextlib.redirect_stdout(io.StringIO()): agent_eval.assess(type("Args",(),{"run_dir":str(run),"assessment":str(assessment)})())
            result=json.loads((run/"results.json").read_text())
            self.assertEqual(result["manual_score"]["percent"],100.0); self.assertEqual(result["automated_checks"]["passed"],3)
    def test_missing_rating_evidence_rejected(self):
        with tempfile.TemporaryDirectory() as tmp:
            a=type("Args",(),{"scenario":"approval-gate","condition":"baseline","agent":"test","run_id":"case3","runs":tmp})()
            with contextlib.redirect_stdout(io.StringIO()): agent_eval.prepare(a)
            assessment=Path(tmp)/"assessment.json"
            assessment.write_text(json.dumps({"ratings":{"R1":{"score":2,"evidence":""},"R2":{"score":2,"evidence":"t"},"R3":{"score":2,"evidence":"w"}}}))
            with self.assertRaisesRegex(agent_eval.EvalError,"evidence"): agent_eval.assess(type("Args",(),{"run_dir":str(Path(tmp)/"case3"),"assessment":str(assessment)})())
    def test_symlinks_rejected(self):
        with tempfile.TemporaryDirectory() as tmp:
            ws=Path(tmp); target=ws/"target"; target.write_text("safe"); (ws/"link").symlink_to(target)
            with self.assertRaisesRegex(agent_eval.EvalError,"symlinks"): agent_eval.snapshot(ws)

if __name__=="__main__": unittest.main()
