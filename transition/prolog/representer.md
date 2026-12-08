# How Rosetta differs from the original Prolog representer

Prolog had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the Prolog-specific changes:

- **The names chosen by the student no longer matter.** Every predicate defined by a fact, a rule or a grammar rule gets a placeholder wherever its name appears, and so does every variable. `_` keeps its name, because each `_` is a different variable. For example, `leap(Year) :- 0 is Year mod 4.` and `is_leap(Y) :- 0 is Y mod 4.` used to get different representations, and now generate the same representation.
- **Brackets around goals no longer matter.** For example, `f(X) :- (X > 1 -> true ; false).` and `f(X) :- X > 1 -> true ; false.` now generate the same representation.
- **Quotes that an atom doesn't need no longer matter.** For example, `X = 'ok'` and `X = ok` now generate the same representation.
- **Strings written in different ways are the same.** Rosetta reads the `\n`, `\t`, `\\`, `\"`, `\'` and `` \` `` escapes, and a quote written twice as one quote. Any other escape stays as written. For example, `X = "say ""hi"""` and `X = "say \"hi\""` now generate the same representation.
- **A list with a list as its tail is the same as the one list.** For example, `X = [a|[b, c]]` and `X = [a, b, c]` now generate the same representation, and so do `[a|[]]` and `[a]`.
- **Numbers written in different ways are the same**, including character codes. For example, `X = 1_000` and `X = 1000` now generate the same representation, and so do `0x1F` and `31`, and `0'a` and `97`. `1` and `1.0` are still different, because Prolog reads `1.0` as a float.
- **`:- use_module(...)` and `:- ensure_loaded(...)` make no difference**, as imports. The module declaration still counts, because it isn't an import, so `:- module(leap, [leap/1]).` and `:- module(leap, [leap/1, other/0]).` above the same code get different representations.
- **`-1` and `- 1` are now different**, because `-1` is a number and `- 1` is the term `-(1)`. The basic representation deleted the space, so it gave them one representation.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Prolog's reader reads each of these pairs as the same term, so Rosetta gives them one representation.

- Quote style: `'ok'` → `ok`.
- An escape and the character it stands for: `"a\tb"` → a string with a tab, and `"say ""hi"""` → `"say \"hi\""`.
- A list with a list as its tail: `[a|[b, c]]` → `[a, b, c]`, and `[a|[]]` → `[a]`.
- The spacing inside an empty list or braces: `[ ]` → `[]`, and `{ }` → `{}`.
- Number syntax: `1_000` → `1000`, `0x1F` → `31`, `0b11` → `3`, `0o7` → `7`, `1.0e3` → `1000.0`, `0'a` → `97` and `0' ` → `32`.
- Brackets that only group: `(X > 1 -> true ; false)` → `X > 1 -> true ; false`, and `-(1)` → `- 1`.
