# How Rosetta differs from the original Dart representer

Dart had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the Dart-specific changes:

- **`export` directives make no difference, as imports make none.** For example, `export 'src/a.dart';` followed by `int x = 1;` and `int x = 1;` on its own used to get different representations, and now generate the same representation. An `export` only makes names available to other files, so it doesn't change how the solution works.
- **Braces around a name in a string make no difference.** For example, `'Hi $name'` and `'Hi ${name}'` now generate the same representation. Dart reads both as the same string.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Dart's parser reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation kept each of them as written, so it gave each pair two representations.

- Quote style: `'you'` → `"you"`, and `'''you'''` → `'you'`.
- A raw string and the same string with escapes: `r'a\n'` → `'a\\n'`.
- An escape and the character it stands for: `'\x41'` → `'A'`.
- Number syntax: `1_000` → `1000`, `0x1F` → `31`, `010` → `10`, `1.50` → `1.5` and `1e3` → `1000.0`.
- Brackets that only group: `(a * b) + c` → `a * b + c`.
- A trailing comma after the last item: `[1, 2,]` → `[1, 2]`, and `f(a, b,)` → `f(a, b)`.
- Braces around a name in a string: `'$name'` → `'${name}'`.
