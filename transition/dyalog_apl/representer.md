# How Rosetta differs from the original Dyalog APL representer

Dyalog APL had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the Dyalog APL-specific changes:

- **The names chosen by the student no longer matter.** Rosetta renames the functions, operators and variables assigned by the solution, the names in the header of a traditional function, the variables of `:For` loops, labels, namespaces and the members of a namespace in array notation. `⍺`, `⍵`, `∇` and system names such as `⎕IO` keep their names. For example, `Hamming←{different←⍺≠⍵ ⋄ +/different}` and `Distance←{d←⍺≠⍵ ⋄ +/d}` used to get different representations, and now generate the same representation.
- **A `⋄` and a line break between statements are the same.** For example, `F←{x←⍵+1 ⋄ x×2}` on one line and the same dfn with each statement on its own line now generate the same representation.
- **Brackets around one item no longer matter.** For example, `('One for '),⍵` and `'One for ',⍵` now generate the same representation, and so do `x (2) y` and `x 2 y`.
- **Brackets around a whole expression no longer matter.** For example, `x←(1 2 3)` and `x←1 2 3` now generate the same representation, and so do `{(⍵+1)}` and `{⍵+1}`. Brackets around an assignment still count, because `{(x←⍵)}` returns a value and `{x←⍵}` doesn't.
- **Other brackets still count.** APL can't tell whether `(b c)` in `a (b c) d` is a strand, a train or a call until it runs, so `a (b c) d` and `a b c d` get different representations.
- **Brackets around the names of a destructuring assignment no longer matter.** For example, `(lo hi)←⍵` and `lo hi←⍵` now generate the same representation.
- **The way a number is written no longer matters.** APL compares numbers by value, so `1`, `1.0` and `1E0` generate the same representation, and so do `1J2` and `1j2`.
- **`^` and `∧` are the same primitive, and so are `∣` and `|`.**
- **The case of system names and control words no longer matters**, because Dyalog ignores it. For example, `⎕io←0` and `⎕IO←0` now generate the same representation, and so do `:if` and `:If`.
- **`:End` is the same as the full word.** For example, an `:If` closed with `:End` and one closed with `:EndIf` now generate the same representation.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Dyalog reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation kept each of them as written, apart from their spaces.

- A `⋄` between statements: `x←⍵+1 ⋄ x×2` → each statement on its own line.
- Brackets around one item: `x (2) y` → `x 2 y`.
- Brackets around a whole expression that isn't an assignment: `x←(1 2 3)` → `x←1 2 3`.
- Brackets around the names of a destructuring assignment: `(lo hi)←⍵` → `lo hi←⍵`.
- Number syntax: `1.0` → `1`, `1E3` → `1000` and `1j2` → `1J2`.
- The two ways to write And and Residue: `a^b` → `a∧b` and `2∣x` → `2|x`.
- The case of system names: `⎕io` → `⎕IO`.
- The case of control words: `:IF` → `:if`.
- `:End` in place of the full word: `:End` → `:EndIf`.
