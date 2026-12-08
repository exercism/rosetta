# How Rosetta differs from the original Cairo representer

Cairo had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the Cairo-specific changes:

- **The names defined by the solution no longer matter.** These are its modules, types and their type parameters, traits, impls, functions, constants, fields, enum variants, local variables, parameters, and the variables bound by loops, `if let` and patterns. For example, `pub fn add(x: u32)` with `let total = x + 1; total`, and `pub fn plus(y: u32)` with `let sum = y + 1; sum`, used to get different representations, and now generate the same representation. So do `struct Point { x: u32 }` and `struct Pt { y: u32 }`.
- **The brackets around the condition of an `if` no longer matter.** For example, `if (a > 1) { true } else { false }` and `if a > 1 { true } else { false }` now generate the same representation. These brackets only group, so Cairo reads the condition the same either way.
- **A trailing comma after the last item and an empty statement no longer matter.** For example, `fn f(a: u32, b: u32,)` and `fn f(a: u32, b: u32)` now generate the same representation. Cairo's parser ignores both.
- **A shorthand field and the field written in full are the same.** For example, `P { x }` and `P { x: x }` now generate the same representation. Cairo reads `P { x }` as `P { x: x }`.
- **`const` before `fn` no longer matters.** For example, `pub const fn expected_minutes_in_oven() -> u32` and `pub fn expected_minutes_in_oven() -> u32`, with the same body, now generate the same representation. A `const fn` can also run at compile time, but the solution runs the same either way.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Cairo's parser reads each of these pairs as the same program, so Rosetta gives them one representation.

- Number syntax: `1_000` → `1000`, `0x1F` → `31`, `0o17` → `15` and `0b101` → `5`, with or without a type suffix, as in `0x1F_u8` → `31_u8`.
- Brackets that only group: `(a * b) + 1` → `a * b + 1`, and `if (a > 1)` → `if a > 1`.
- A trailing comma after the last item: `fn f(a: u32, b: u32,)` → `fn f(a: u32, b: u32)`, and `g(1, 2,)` → `g(1, 2)`.
- An empty statement: `let a = 1;;` → `let a = 1;`.
- A shorthand field and the field written in full: `P { x }` → `P { x: x }`, and `let P { x } = p;` → `let P { x: x } = p;`.
