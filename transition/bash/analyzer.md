# How Rosetta differs from the original Bash analyzer

Rosetta analyses one Bash exercise, reverse-string, which is the only exercise with a rule in the original analyzer.
Its two comments keep their keys and their type, `actionable`.
Every other exercise gets `bash.general.boilerplate_comment`, as it did with the original analyzer. For example, a two-fer solution that still has the stub's `# *** PLEASE REMOVE THESE COMMENTS BEFORE SUBMITTING YOUR SOLUTION ***` line gets this comment.

## Every exercise

### Changes

There is one comment that students no longer get:

- `bash.shellcheck.generic` is gone, because students can run ShellCheck themselves. For example, `echo $1 | rev` used to get it for ShellCheck's SC2086, which asks for quotes around `$1`. Now it gets only `bash.reverse-string.uses_rev`.

## Reverse-string

### Fixes

`bash.reverse-string.uses_rev` now reads the code, and finds the word `rev` anywhere in it, as a command or as any argument: in a pipe, with a herestring, inside `$(...)`, or given to another command, as in `xargs -n 1 rev`. It also finds `rev` by its path (`/usr/bin/rev`), and a variable set to `rev` in the script and then run (`$cmd`, `${cmd}` or `"$cmd"`). A variable called `rev`, as in `rev=""` or `$rev`, doesn't count. The original analyzer ran the script once with the input `input`, with a fake `rev` first on the `PATH`, so it only caught a `rev` reached by that run.

This means it now fires on more solutions. For example, this solution used to get no comment, because `input` is shorter than 1,000 characters, and now gets `bash.reverse-string.uses_rev`:

```bash
if (( ${#1} > 1000 )); then
  echo "$1" | rev
else
  for (( i = ${#1} - 1; i >= 0; i-- )); do out+=${1:i:1}; done
  echo "$out"
fi
```

### Regressions

`bash.reverse-string.uses_rev` also fires on fewer solutions, because it misses a `rev` if its name only appears when the script runs. It misses a `rev` run by `eval`, and a `rev` named by a variable built from pieces, such as `cmd=r; cmd+=ev`. The original analyzer caught these, because it ran the script. For example, `eval "rev <<< $1"` used to get `bash.reverse-string.uses_rev`, and now gets no comment.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#analyzer) for full details):

- Comments that only fire on failing code are removed.
- Exemplar celebrations are removed. The website will do these for every track.
- Linter output is no longer passed on.
- A solution can get several comments. An essential comment ends the analysis.
- Every comment has a type.
- Only the main file is analysed, and a file that doesn't parse gets `parse_error`.
