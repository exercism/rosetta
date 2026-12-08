# How Rosetta differs from the original Euphoria representer

Euphoria had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the Euphoria-specific changes:

- **Rosetta renames every name the solution defines.** It renames routines, types, parameters, variables, constants, enum members, loop variables and the namespace a file declares. For example, `function double(integer n) return n * 2 end function` and `function twice(integer m) return m * 2 end function` now generate the same representation. The names a student picks make no difference to how the solution works.
- **`include` lines make no difference.** Rosetta drops them, with or without `public`, `export` or `global`, as imports. For example, `public include std/math.e` followed by `constant A = 1`, and `constant A = 1` on its own, now generate the same representation. A solution that passes its tests has already loaded what it needs, so its `include` lines say nothing about its approach.
- **The `$` that may end a list of constants or enum members makes no difference.** For example, `constant A = 1, B = 2, $` and `constant A = 1, B = 2` now generate the same representation. Euphoria reads the `$` as an optional end marker.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Euphoria's parser reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation kept each of them as written.

- Quote style: `` `a\d` `` → `"a\\d"`, and `"""ab"""` → `"ab"`, for a raw string on one line. A character such as `'a'` stays apart from a string such as `"a"`.
- An escape in a string: `"a\"b"` → `` `a"b` ``.
- Number syntax: `#1F` → `31`, `0x1F` → `31`, `0b101` → `5`, `0t17` → `15`, `0d9` → `9`, `1_000` → `1000` and `.50` → `0.5`. `1` and `1.0` stay apart.
- Brackets that only group: `(a * b) + c` → `a * b + c`.
- A trailing comma in a sequence: `{1, 2,}` → `{1, 2}`.
- The `$` at the end of a list of constants or enum members: `constant A = 1, B = 2, $` → `constant A = 1, B = 2`.
- An include's path in quotes: `include "std/math.e"` → `include std/math.e`.
