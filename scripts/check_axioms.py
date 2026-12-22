"""Extract and validate one Lean axiom report for every audited theorem."""
from __future__ import annotations

from pathlib import Path
import re
import subprocess

STANDARD = frozenset({"propext", "Classical.choice", "Quot.sound"})


def dependencies(name: str, output: str) -> set[str]:
    """Require exactly one result, including the zero-axiom form emitted by Lean."""
    prefix = f"'{name}' "
    reports = [line[len(prefix):] for line in output.splitlines() if line.startswith(prefix)]
    if len(reports) != 1:
        raise SystemExit(f"Expected exactly one axiom report for {name}")
    if reports[0] == "does not depend on any axioms":
        return set()
    row = re.fullmatch(r"depends on axioms: \[([^\]]+)\]", reports[0])
    if not row:
        raise SystemExit(f"Malformed axiom report for {name}")
    deps = {item.strip() for item in row[1].split(",")}
    if not deps <= STANDARD:
        raise SystemExit(f"{name} uses additional axioms {sorted(deps - STANDARD)}")
    return deps


def check(names: list[str], lean: Path, work: Path, env: dict[str, str]) -> None:
    source = "import Solution\n" + "".join(f"#print axioms {name}\n" for name in names)
    (work / "Audit.lean").write_text(source, encoding="utf-8", newline="\n")
    proc = subprocess.run([lean, "-j1", "-DElab.async=false", "Audit.lean"], cwd=work,
                          env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                          encoding="utf-8", errors="replace")
    if proc.returncode or "warning:" in proc.stdout:
        raise SystemExit(proc.stdout)
    for name in names:
        deps = dependencies(name, proc.stdout)
        print(f"AXIOMS {name} [{', '.join(sorted(deps))}]", flush=True)
