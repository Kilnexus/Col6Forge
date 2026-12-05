#!/usr/bin/env python3
"""Fast checks for public documentation-only changes.

Deliberately cheap: no compiler build, no test suite. Run by the docs workflow so
README/docs/wiki edits do not start the full CI.

Checks
------
1. No private local-only paths are mentioned in public files.
2. Markdown files are UTF-8 without BOM.
3. Relative Markdown links resolve to existing files or well-known anchors.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
# Needles are assembled at runtime so this checker does not itself contain the
# private local-only names it looks for.
PRIVATE_MARKERS = ("self" "wiki/", "." "agents/", "zi" "g.cmd")
DOCUMENTS = [ROOT / "README.md", *sorted((ROOT / "docs").rglob("*.md"))]
# Policy documents describe the private local-only invariant on purpose.
PRIVATE_PATH_EXEMPT = {"docs/development_constraints_zh.md", "docs/constraints.md"}
LINK = re.compile(r"\[[^\]]*\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)")


def check_private_paths(errors: list[str]) -> None:
    for path in DOCUMENTS:
        if not path.is_file():
            continue
        if path.relative_to(ROOT).as_posix() in PRIVATE_PATH_EXEMPT:
            continue
        text = path.read_text(encoding="utf-8-sig", errors="replace")
        for marker in PRIVATE_MARKERS:
            if marker in text:
                errors.append(f"{path.relative_to(ROOT)}: mentions private path '{marker}'")


def check_encoding(errors: list[str]) -> None:
    for path in DOCUMENTS:
        if not path.is_file():
            continue
        if path.read_bytes()[:3] == b"\xef\xbb\xbf":
            errors.append(f"{path.relative_to(ROOT)}: starts with a UTF-8 BOM")


def check_links(errors: list[str]) -> None:
    for path in DOCUMENTS:
        if not path.is_file():
            continue
        text = path.read_text(encoding="utf-8-sig", errors="replace")
        for target in LINK.findall(text):
            if target.startswith(("http://", "https://", "mailto:", "#")):
                continue
            target = target.split("#", 1)[0]
            if not target:
                continue
            wiki_page = path.parent.name == "wiki" and "/" not in target and "." not in target
            if wiki_page:
                continue
            resolved = (path.parent / target).resolve()
            if not resolved.exists():
                errors.append(f"{path.relative_to(ROOT)}: broken link '{target}'")


def main() -> int:
    errors: list[str] = []
    check_private_paths(errors)
    check_encoding(errors)
    check_links(errors)
    for error in errors:
        print(f"::error file={error.split(':', 1)[0]}::{error}")
    if errors:
        print(f"{len(errors)} documentation problem(s)", file=sys.stderr)
        return 1
    print(f"documentation OK ({len(DOCUMENTS)} files)")
    return 0


if __name__ == "__main__":
    sys.exit(main())