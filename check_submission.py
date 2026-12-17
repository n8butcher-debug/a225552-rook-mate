"""Check Submission.lean against the public objects created by replay.py."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

here = Path(__file__).resolve().parent
p = argparse.ArgumentParser(description=__doc__)
p.add_argument("--project", type=Path, default=here / "Rook_Proof_29")
p.add_argument("--objects", type=Path, help="Default: PROJECT/.replay/objects")
args = p.parse_args()
project = args.project.resolve()
objects = (args.objects or (project / ".replay/objects")).resolve()
graph = json.loads((project / "imports.json").read_text())
arts = {}
for name in graph:
    base = objects.joinpath(*name.split("."))
    paths = [str(base) + suffix for suffix in (".olean", ".ir.sig", ".ir")]
    if not Path(paths[0]).is_file():
        raise SystemExit("Missing compiled module " + name + ". Run replay.py first.")
    arts[name] = [[paths[0]], paths[1:]]
env = os.environ.copy()
env["LEAN_PATH"] = os.pathsep.join([str(objects), env.get("LEAN_PATH", "")])
version = subprocess.check_output(["lean", "--version"], cwd=project, text=True).strip()
if "version 4.33.1," not in version:
    raise SystemExit("This proof uses Lean 4.33.1. Found " + version)
print(version, flush=True)
print(f"Loading {len(arts)} project modules.", flush=True)
with tempfile.TemporaryDirectory() as tmp:
    folder = Path(tmp)
    (folder / "Submission.lean").write_bytes((here / "Submission.lean").read_bytes())
    cfg = folder / "setup.json"
    cfg.write_text(json.dumps(dict(name="Submission", isModule=True, importArts=arts,
                                   options={}, plugins=[], dynlibs=[])))
    proc = subprocess.run(["lean", "-j1", "-s65536", "-DwarningAsError=true",
                           "--setup=" + str(cfg), "-o", "Submission.olean", "Submission.lean"],
                          cwd=folder, env=env, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    print(proc.stdout, end="")
    if proc.returncode:
        raise SystemExit(proc.returncode)
    reports = re.findall(r"^'([^']+)' depends on axioms: \[([^\]]*)\]", proc.stdout, re.M)
    expected = {"OMA.solution", "A225552Review.H1", "A225552Review.H2",
                "A225552Review.diagonal", "A225552Review.every_start"}
    if {name for name, _ in reports} != expected:
        raise SystemExit("Missing or unexpected axiom report.")
    for name, dependencies in reports:
        if set(dependencies.split(", ")) - {"propext", "Classical.choice", "Quot.sound"}:
            raise SystemExit("Unexpected dependency of " + name)
    print("PASS. All five declarations checked.")
