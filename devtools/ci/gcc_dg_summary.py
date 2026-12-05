#!/usr/bin/env python3
"""Summarise the gcc-dg ledger into CI pass-rate data.

Reads the JSON written by `zig build gcc-dg-verify -- --report <path>` and emits
three artefacts:

* a shields.io endpoint document (``shields.json``) for README/wiki badges;
* a richer ``ci-status.json`` consumed by the wiki and dashboards;
* a Markdown block on stdout (also appended to $GITHUB_STEP_SUMMARY by CI).

Definitions:

* ``accounted``      every scanned source, matching the ledger's no-skip promise;
* ``runnable``       accounted minus cases that need an unimplemented capability;
* ``pass_rate``      ``ok / runnable`` - the compiler's pass rate on the cases it
                     claims to support;
* ``coverage``       ``runnable / accounted`` - how much of the suite is claimed;
* ``not_supported``  cases gated behind an unimplemented capability.
"""

from __future__ import annotations

import argparse
import json
import os
import sys
from datetime import datetime, timezone


def load(path: str) -> dict:
    with open(path, encoding="utf-8-sig") as handle:
        return json.load(handle)


def category_counts(report: dict) -> dict[str, int]:
    return {entry["category"]: int(entry["count"]) for entry in report.get("categories", [])}


def requirement_breakdown(report: dict) -> dict[str, int]:
    counts: dict[str, int] = {}
    for case in report.get("cases", []):
        if case.get("category") != "not_supported":
            continue
        requirement = case.get("requirement") or "unspecified"
        counts[requirement] = counts.get(requirement, 0) + 1
    return dict(sorted(counts.items(), key=lambda item: -item[1]))


def percent(numerator: int, denominator: int) -> float:
    return 0.0 if denominator == 0 else round(100.0 * numerator / denominator, 2)


def build_status(report: dict) -> dict:
    categories = category_counts(report)
    suite = report.get("suite", {})
    accounted = sum(categories.values()) or int(suite.get("scanned_sources", 0))
    not_supported = categories.get("not_supported", 0)
    runnable = accounted - not_supported
    passed = categories.get("ok", 0)
    failed = runnable - passed
    requirements = requirement_breakdown(report)
    status = {
        "schema": 1,
        "generated_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "commit": os.environ.get("GITHUB_SHA", "")[:12],
        "run_url": (
            f"https://github.com/{os.environ['GITHUB_REPOSITORY']}/actions/runs/{os.environ['GITHUB_RUN_ID']}"
            if os.environ.get("GITHUB_REPOSITORY") and os.environ.get("GITHUB_RUN_ID")
            else ""
        ),
        "accounted": accounted,
        "runnable": runnable,
        "passed": passed,
        "failed": failed,
        "not_supported": not_supported,
        "skipped": int(suite.get("skipped", 0)),
        "pass_rate_pct": percent(passed, runnable),
        "coverage_pct": percent(runnable, accounted),
        "categories": categories,
        "not_supported_by_requirement": requirements,
    }
    return status


def shields_document(status: dict) -> dict:
    rate = status["pass_rate_pct"]
    color = "brightgreen" if rate >= 95 else "green" if rate >= 85 else "yellow" if rate >= 70 else "orange" if rate >= 50 else "red"
    return {
        "schemaVersion": 1,
        "label": "gcc-dg pass rate",
        "message": f"{rate:.2f}% ({status['passed']}/{status['runnable']})",
        "color": color,
    }


def markdown(status: dict) -> str:
    lines = [
        "### gfortran.dg ledger",
        "",
        "| Metric | Value |",
        "| --- | ---: |",
        f"| accounted sources | {status['accounted']} |",
        f"| runnable | {status['runnable']} |",
        f"| passed | {status['passed']} |",
        f"| failed | {status['failed']} |",
        f"| not supported yet | {status['not_supported']} |",
        f"| skipped | {status['skipped']} |",
        f"| **pass rate (runnable)** | **{status['pass_rate_pct']:.2f}%** |",
        f"| coverage of the suite | {status['coverage_pct']:.2f}% |",
        "",
    ]
    if status["not_supported_by_requirement"]:
        lines += ["| Missing capability | Cases |", "| --- | ---: |"]
        for name, count in status["not_supported_by_requirement"].items():
            lines.append(f"| {name} | {count} |")
        lines.append("")
    categories = status["categories"]
    if categories:
        lines += ["| Category | Count |", "| --- | ---: |"]
        for name in ("ok", "wrong_reject", "missed_reject", "diag_mismatch", "backend_failure", "not_supported", "infra"):
            if name in categories:
                lines.append(f"| {name} | {categories[name]} |")
        lines.append("")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--report", required=True, help="gcc-dg ledger JSON")
    parser.add_argument("--status-json", help="write the detailed status document here")
    parser.add_argument("--shields-json", help="write the shields.io endpoint document here")
    parser.add_argument("--markdown", help="write the Markdown summary here")
    args = parser.parse_args()

    status = build_status(load(args.report))
    text = markdown(status)

    if args.status_json:
        with open(args.status_json, "w", encoding="utf-8") as handle:
            json.dump(status, handle, indent=2, sort_keys=True)
            handle.write("\n")
    if args.shields_json:
        with open(args.shields_json, "w", encoding="utf-8") as handle:
            json.dump(shields_document(status), handle, indent=2, sort_keys=True)
            handle.write("\n")
    if args.markdown:
        with open(args.markdown, "w", encoding="utf-8") as handle:
            handle.write(text + "\n")

    print(text)
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary:
        with open(summary, "a", encoding="utf-8") as handle:
            handle.write(text + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())