# How Rosetta differs from the original Erlang representer

Erlang had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the Erlang-specific changes:

- **Rosetta renames every name the solution defines.** It renames the module, functions, variables, records and their fields, types and macros. A predefined macro such as `?MODULE` keeps its name, and so does `_`. For example, `-record(p, {n}).` with `f(#p{n = N}) -> N.` and `-record(q, {m}).` with `f(#q{m = M}) -> M.` now generate the same representation. The names a student picks make no difference to how the solution works.
- **`-behavior` and `-behaviour` are the same.** For example, `-behavior(gen_server).` and `-behaviour(gen_server).` now generate the same representation. Erlang accepts both versions of the word for the same attribute.
- **`-export` and `-export_type` count**, because they aren't imports. Rosetta drops only `-import`, `-include` and `-include_lib`. The export list decides which functions other modules can call, and a mentor might comment on a module that exports its helpers.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Erlang's parser reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation kept each of them as written.

- Quote style: `'ok'` → `ok`.
- An escape and the character it stands for: `"a\sb"` → `"a b"`, and `"a\'b"` → `"a'b"`. Rosetta reads `\n`, `\t`, `\s`, `\\`, `\"` and `\'`, and any other escape stays as written.
- Strings next to each other: `"a" "b"` → `"ab"`.
- Number syntax: `1_000` → `1000`, `16#FF` → `255`, `2#11` → `3`, `1.50` → `1.5` and `1.0e3` → `1000.0`. `1` and `1.0` stay apart, because Erlang reads `1.0` as a float.
- Brackets that only group: `(A * B) + C` → `A * B + C`.
- The two versions of `-behaviour`: `-behavior(gen_server).` → `-behaviour(gen_server).`.
