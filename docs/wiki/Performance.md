# Performance Tooling

Col6Forge ships a small performance harness so pipeline changes can be measured instead of guessed.

## `zig build perf-bench`

Profiles the compiler pipeline and writes a JSON record.

| Flag | Meaning |
| --- | --- |
| `--output <path>` | Where to write the JSON result |
| `--iterations <n>` | Measured iterations |
| `--warmup <n>` | Warm-up iterations (not measured) |
| `--timeout <ms>` | Per-case timeout |
| `--case-filter <text>` | Only run cases whose path contains the text |
| `--cache-dir`, `--global-cache-dir` | Override build cache locations |

The pipeline exposes sampling points for `read`, `normalize`, `parse`, `semantic`, `codegen` and the
end-to-end `pipeline` stage; the JSON records per-stage durations so a regression can be attributed
to a stage.

`-ftime-report` / `--time-report` prints the same breakdown for a single compilation to stderr.

## `zig build perf-compare`

Compares a baseline JSON with a candidate JSON and reports regressions.

| Flag | Meaning |
| --- | --- |
| `--base <json>` | Baseline measurement |
| `--candidate <json>` | Candidate measurement |
| `--max-regression-pct <n>` | Allowed slow-down percentage |
| `--allow-missing-base` | Do not fail when the baseline lacks a case |

`zig build perf-regress` is the CI alias.

## `zig build perf-dashboard`

Appends a measurement to a history file and renders a Markdown dashboard.

| Flag | Meaning |
| --- | --- |
| `--history <json>` | History file to update |
| `--candidate <json>` | Measurement to append |
| `--markdown <path>` | Dashboard output |
| `--commit-sha <sha>`, `--label <text>` | Provenance recorded with the run |
| `--max-runs <n>` | History window |

## Recommended workflow

```bash
zig build perf-bench -- --output artifacts/perf-base.json --iterations 5
# ... change the compiler ...
zig build perf-bench -- --output artifacts/perf-cand.json --iterations 5
zig build perf-compare -- --base artifacts/perf-base.json --candidate artifacts/perf-cand.json --max-regression-pct 5
```

Always build with `-j1` when measuring; the compiler build is intentionally serialized to keep
timings and artifacts deterministic.
