# How Rosetta differs from the original 8th representer

8th had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the 8th-specific changes:

- **Comments make no difference, including stack-effect comments such as `\ n -- ?`.** Rosetta drops every comment: `\ text`, `-- text`, `SED: text` and `(* text *)`. For example, `: f \ n -- n` followed by `2 n:* ;` and `: f 2 n:* ;` used to get different representations, and now generate the same representation.
- **Rosetta renames every word the solution defines.** It renames every word defined with `:`, `constant` or `var`, wherever it appears, including after `'`. For example, `: double 2 n:* ; ' double w:exec` and `: twice 2 n:* ; ' twice w:exec` now generate the same representation, and `w:exec` keeps its name.
- **`needs` lines make no difference.** Rosetta drops each `needs` line, as an import. For example, `needs types/set` followed by `: f 1 ;` and `: f 1 ;` on its own now generate the same representation.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

8th's reader reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation kept each of them as written, so it gave each pair two representations, apart from `;:` and `; :`, which differ only in a space.

- A definition that starts with `;:` and one that starts with `:` after a `;`: `: f 1 ;: g 2 ;` → `: f 1 ; : g 2 ;`.
- A comma between the items of an array or a map, and a space: `[1, 2]` → `[1 2]`.
- A bare key in a map and the same key as a string: `{ a: 1 }` → `{ "a": 1 }`.
- An escape in a string and the character it stands for: `"a\tb"` → a string with a tab, and `"a\nb"` → a string with a line break.
- Number syntax: `0xff` → `255`, `$ff` → `255`, `1.50` → `1.5` and `1e3` → `1000.0`. 8th keeps integers and decimals apart, so `1.0` and `1` stay apart. A number with a multiplier, such as `1k`, keeps its text.
