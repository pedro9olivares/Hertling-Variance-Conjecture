"""Hash a built Lean theorem's canonical elaborated type."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--driver", required=True, type=Path,
                        help="Trusted Formalization StmtCheckDriver.lean")
    parser.add_argument("--search-prefix", type=Path,
                        help="Directory of separately elaborated project modules")
    parser.add_argument("module", help="Module containing the compiled theorem")
    parser.add_argument("export", help="Fully qualified theorem name")
    args = parser.parse_args()

    sysroot = subprocess.check_output(["lean", "--print-prefix"], text=True).strip()
    search_path = subprocess.check_output(
        ["lake", "env", "printenv", "LEAN_PATH"], text=True
    ).strip().split(os.pathsep)
    if args.search_prefix:
        search_path.insert(0, str(args.search_prefix.resolve()))
    spec = {
        "sysroot": sysroot,
        "searchPath": search_path,
        "imports": [args.module],
        "names": [args.export],
        "projectDirs": [],
        "axioms": False,
    }
    env = os.environ.copy()
    env.pop("LEAN_PATH", None)
    output = subprocess.run(
        [str(Path(sysroot) / "bin" / "lean"), "--stdin", "--run", args.driver.name,
         json.dumps(spec)],
        input=args.driver.read_bytes(), stdout=subprocess.PIPE, env=env, check=True,
    )
    result = json.loads(output.stdout)
    theorem = result["theorems"].get(args.export)
    if not result.get("complete") or not theorem or theorem["kind"] != "theorem":
        raise SystemExit(f"No complete theorem export for {args.export}")
    abi = {field: theorem[field] for field in ("kind", "levels", "type")}
    canonical = json.dumps(abi, ensure_ascii=False, sort_keys=True, separators=(",", ":"))
    print(hashlib.sha256(canonical.encode()).hexdigest())


if __name__ == "__main__":
    main()
