#!/usr/bin/env bash
# Run a plugin's eval suite. Suites live in evals/<plugin>/ (outside the plugin folder),
# because Anthropic's directory rejects scripts inside plugins from unverified organizations.
# This copies the plugin and its suite into a temporary folder and runs `claude plugin eval` there.
#
# usage: scripts/eval.sh <plugin> [claude plugin eval options...]
#   e.g. scripts/eval.sh website-storytelling --runs 1 --case 'd-*'
# Runs cost real model usage. Results are copied back to evals/<plugin>/results/.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
name="${1:?usage: scripts/eval.sh <plugin> [options]}"; shift
[[ -d "$root/plugins/$name" ]] || { echo "No plugin at plugins/$name" >&2; exit 1; }
[[ -d "$root/evals/$name" ]] || { echo "No eval suite at evals/$name" >&2; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cp -r "$root/plugins/$name" "$tmp/$name"
rm -rf "$tmp/$name/evals"; cp -r "$root/evals/$name" "$tmp/$name/evals"
status=0
claude plugin eval "$tmp/$name" "$@" || status=$?
if [[ -d "$tmp/$name/evals/results" ]]; then
  mkdir -p "$root/evals/$name/results"; cp -r "$tmp/$name/evals/results/." "$root/evals/$name/results/"
fi
exit "$status"
