#!/usr/bin/env bash
set -euo pipefail

version="${1:-0.16.0}"
platform="x86_64-linux"
[[ "$version" =~ ^[0-9A-Za-z.-]+$ ]] || { echo "invalid Zig version: $version" >&2; exit 1; }

temp_root="${RUNNER_TEMP:-${TMPDIR:-/tmp}}"
install_dir="$temp_root/zig-$version"

if [[ ! -x "$install_dir/zig" ]]; then
  work_dir="$temp_root/zig-install-$version-$platform"
  rm -rf -- "$work_dir" "$install_dir"
  mkdir -p "$work_dir" "$install_dir"
  trap 'rm -rf -- "$work_dir"' EXIT

  index_file="$work_dir/index.json"
  archive_file="$work_dir/zig.tar.xz"
  curl --fail --silent --show-error --location https://ziglang.org/download/index.json --output "$index_file"

  metadata="$(python3 - "$index_file" "$version" "$platform" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as file:
    archive = json.load(file)[sys.argv[2]][sys.argv[3]]
print(f"{archive['tarball']}\t{archive['shasum']}")
PY
)"
  IFS=$'\t' read -r archive_url archive_sha <<<"$metadata"

  curl --fail --silent --show-error --location "$archive_url" --output "$archive_file"
  printf '%s  %s\n' "$archive_sha" "$archive_file" | sha256sum --check --status
  tar -xJf "$archive_file" -C "$install_dir" --strip-components=1
fi

if [[ -n "${GITHUB_PATH:-}" ]]; then
  printf '%s\n' "$install_dir" >>"$GITHUB_PATH"
else
  printf 'Zig installed at %s\n' "$install_dir"
fi
