# How Rosetta differs from the original J representer

J had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the J-specific changes:

- **The names chosen by the student no longer matter.** Rosetta renames the names assigned by the solution, including each name in a string on the left of an assignment (`'lo hi' =. y`), the names of `for_name.` loops with their `name_index`, and labels. The arguments and operands of a definition (`x`, `y`, `u`, `v`, `m` and `n`) keep their names. For example, `distance =: {{ +/ d =. x ~: y }}` and `hamming =: {{ +/ different =. x ~: y }}` used to get different representations, and now generate the same representation.
- **Brackets around one item no longer matter.** For example, `f (2) y` and `f 2 y` now generate the same representation, and so do `('you') , y` and `'you' , y`. Brackets on the left of an assignment still count, because `(x) =: 1` assigns to the names held in `x`.
- **Brackets around a whole sentence no longer matter.** For example, `mean =: (+/ % #)` and `mean =: +/ % #` now generate the same representation, and so do `if. (y = 1) do.` and `if. y = 1 do.`. Brackets around an assignment still count.
- **Other brackets still count.** For example, `(+/ % #) y` makes a train, and `+/ % # y` doesn't. A list of numbers is one word in J, so `13!:8 (55)` and `13!:8 55` also get different representations.
- **The way a decimal number is written no longer matters.** J compares numbers by value, so `1`, `1.0` and `1e0` generate the same representation. Numbers with other letters, such as `2x`, `1r2` and `1j2`, keep their form, because the letters give them another type.
- **The words for the type of an explicit definition are the same as its number.** For example, `monad define`, `verb define` and `3 : 0` now generate the same representation, and so do `dyad define` and `4 : 0`, and `noun define` and `0 : 0`.
- **A direct definition and an explicit definition with the same body generate the same representation.** J turns `{{ }}` into the explicit definition of the type it works out from the arguments the body uses, so `{{ x + y }}` and `4 : 0` with the body `x + y` generate the same representation.
- **`Note` blocks, a first line starting `#!` and a `0 : 0` text block that isn't assigned to a name no longer matter.** J programmers use such a text block as a comment of several lines, as they do `Note`.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports (`require` and `load`).
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

J reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation kept each of them as written, apart from their spaces.

- Brackets around one item: `f (2) y` → `f 2 y`.
- Brackets around a whole sentence that isn't an assignment: `mean =: (+/ % #)` → `mean =: +/ % #`.
- Decimal number syntax: `1.0` → `1` and `1e3` → `1000`.
- The words for a definition's type: `monad define` → `3 : 0` and `noun define` → `0 : 0`.
- A direct definition: `{{ y + 1 }}` → `3 : 0` with the body `y + 1`, and `{{ x + y }}` → `4 : 0` with the body `x + y`.
