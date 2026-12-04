# Running a plugin's eval suite

Eval suites live in `evals/<plugin>/`, outside the plugin folders. Test fixtures are Markdown files (`fixture.md`) with the setup code in a fenced block, and the runner below is kept as Markdown too, because Anthropic's plugin directory accepts no script files from unverified organizations.

The runner copies the plugin and its suite into a temporary folder, turns each `fixture.md` back into `fixture.sh`, runs `claude plugin eval` there, and copies results back to `evals/<plugin>/results/` (gitignored). Runs cost real model usage.

Setup, once: save the code block at the end of this page as an executable command outside this repository, for example `~/.local/bin/scrappy-evals` (and make it executable). Then, from the repository root:

```
scrappy-evals website-storytelling --runs 1 --case 'd-*'
```

Add `--scaffold --allow-tools Write Edit` for the cases that build a test site (f, g, m). The first run asks you to trust the plugin folder; `--trust-plugin` answers for you.

````bash
set -euo pipefail
root="$(git rev-parse --show-toplevel)"
name="${1:?usage: run-evals <plugin> [claude plugin eval options]}"; shift
[[ -d "$root/plugins/$name" ]] || { echo "No plugin at plugins/$name" >&2; exit 1; }
[[ -d "$root/evals/$name" ]] || { echo "No eval suite at evals/$name" >&2; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cp -r "$root/plugins/$name" "$tmp/$name"
rm -rf "$tmp/$name/evals"; cp -r "$root/evals/$name" "$tmp/$name/evals"
find "$tmp/$name/evals" -name fixture.md | while read -r md; do
  { echo '#!/usr/bin/env bash'; sed -n '/^````bash$/,/^````$/{//!p}' "$md"; } > "$(dirname "$md")/fixture.sh"
  chmod +x "$(dirname "$md")/fixture.sh"
done
status=0
claude plugin eval "$tmp/$name" "$@" || status=$?
if [[ -d "$tmp/$name/evals/results" ]]; then
  mkdir -p "$root/evals/$name/results"; cp -r "$tmp/$name/evals/results/." "$root/evals/$name/results/"
fi
exit "$status"
````
