#!/usr/bin/env python3
"""Unified build selector for VGA Planets (DOS BASIC PDS 7.1 + Win16 VB3 WinPlan).

Usage:
  python3 build.py [--version dos|win|all] [ARGS...]

Examples:
  python3 build.py                          # builds DOS (default, 100% byte-exact)
  python3 build.py --version dos NAMERACE   # builds a single DOS program
  python3 build.py --version win        # builds WinPlan (Win16 VB3)
  python3 build.py --version all            # builds DOS first, then WinPlan

Note: DOS (Microsoft BASIC PDS 7.1) and WinPlan (Microsoft Visual Basic 3.0) are
distinct languages/UI models and live under dos/ and win/ respectively.
"""
import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def run_sub(subdir: str, extra: list[str]) -> int:
    script = ROOT / subdir / "build.py"
    print(f"=== Building VGA Planets ({subdir}) ===", flush=True)
    return subprocess.run([sys.executable, str(script), *extra], cwd=script.parent).returncode


def main() -> int:
    parser = argparse.ArgumentParser(add_help=True)
    parser.add_argument(
        "--version", "-v",
        choices=("dos", "win", "all"),
        default="dos",
        help="Which VGA Planets target to build (default: dos).",
    )
    args, extra = parser.parse_known_args()
    if args.version == "all":
        rc1 = run_sub("dos", extra)
        rc2 = run_sub("win", extra)
        return rc1 or rc2
    return run_sub(args.version, extra)


if __name__ == "__main__":
    raise SystemExit(main())
