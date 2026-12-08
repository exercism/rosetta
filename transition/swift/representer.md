# How Rosetta differs from the original Swift representer

Swift had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the Swift-specific changes:

- **Rosetta renames every kind of name the solution defines.** Rosetta renames types, protocols, type aliases, generic parameters, functions, properties, enum cases, parameters and their argument labels, tuple labels, closure parameters, the variables bound by patterns and conditions, and statement labels. For example, `func isLeap(year: Int) -> Bool { year % 4 == 0 }` and `func leap(y: Int) -> Bool { y % 4 == 0 }` used to get different representations, and now generate the same representation.
- **A name in backticks is the same name without them.** For example, ``let `count` = 1`` and `let count = 1` now generate the same representation.
- **A raw string or a multi-line string is the same as a plain string with the same value.** For example, `#"a"#` and `"a"` now generate the same representation, and so do a `"""` string with the line `a` and `"a"`. `#"a\#(x)"#` and `"a\(x)"` are the same interpolation.
- **An integer stays apart from a decimal.** `1_000` and `1000` now generate the same representation, and so do `0x1F` and `31`, but `1` and `1.0` stay apart.
- **Brackets around a closure's parameters, trailing commas and semicolons make no difference.** For example, `{ (x) in x + 1 }` and `{ x in x + 1 }` now generate the same representation, and so do `[1, 2,]` and `[1, 2]`, and `return a;` and `return a`.
- **A product of two members written without spaces stays apart from the same product with spaces.** The grammar reads `a*b` as one name, and Rosetta reads it as a product wherever nothing next to it binds more tightly than `*`. In `cart.x*cart.x`, the `.` binds more tightly, so the grammar reads it as the member `x*cart` of `cart`, followed by `.x`. For example, `cart.x*cart.x` and `cart.x * cart.x` used to generate the same representation, and now get different ones.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Swift's parser reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation gave each pair two representations, apart from `a*b` and `a * b`, which differ only in spaces.

- A raw string and the same string in plain quotes: `#"a"#` → `"a"`, and `#"a\n"#` → `"a\\n"`.
- A multi-line string and the same string on one line: `"""` with the line `a` between the quotes → `"a"`.
- An escape in a string and the character it stands for: `"\u{41}"` → `"A"`, and `"a\tb"` → the string with a real tab.
- Number syntax: `1_000` → `1000`, `0x1F` → `31`, `0o10` → `8`, `0b11` → `3`, `1.50` → `1.5` and `1e3` → `1000.0`.
- Brackets that only group: `(a * b) + c` → `a * b + c`, `if (x > 1)` → `if x > 1`, and `"a\((n))"` → `"a\(n)"`.
- Spaces around `*`: `a*b` → `a * b`.
- A trailing comma after the last item: `[1, 2,]` → `[1, 2]`, and `["a": 1,]` → `["a": 1]`.
- A `;` after a statement: `return a;` → `return a`.
- Backticks around a name: `` `count` `` → `count`.
