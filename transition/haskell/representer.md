# How Rosetta differs from the original Haskell representer

Haskell had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
These are the Haskell-specific changes:

- **Explicit braces and semicolons are the same as layout.** For example, `case x of { 0 -> 1; _ -> 2 }` and the same two cases on separate lines now generate the same representation. Haskell's parser reads layout as another way to write the braces and semicolons.
- **The Unicode symbols, such as `∷` and `→`, are the same as their ASCII forms.** For example, `f ∷ Int → Int` and `f :: Int -> Int` now generate the same representation. GHC reads them as the same symbols.
- **The module's export list counts**, because it isn't an import. It decides which functions other modules can use, and a mentor might comment on a module that exports its helpers.
- **Number syntax and a string's common escapes make no difference.** The list below gives each one.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

GHC's parser reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation gave each pair two representations, apart from a dot with and without spaces around it, which differ only in spaces.

- Unicode symbols: `∷` → `::`, `→` → `->`, `←` → `<-`, `⇒` → `=>` and `∀` → `forall`.
- Braces and semicolons in place of layout: `do { x <- getLine; pure x }` → the two statements on separate lines, and the same for `case ... of { ... }`.
- Number syntax: `1_000` → `1000`, `0x1F` → `31`, `0o17` → `15`, `0b11` → `3`, `1.50` → `1.5` and `1e3` → `1000.0`. `1` and `1.0` stay apart, because Haskell reads `1.0` as a fraction.
- An escape and the character it stands for: `"a\tb"` → the string with a real tab. Rosetta reads `\n`, `\t`, `\\` and `\"`, and any other escape stays as written, so `"\x41"` and `"A"` stay apart.
- Brackets that only group: `g ((h x))` → `g (h x)`, `a + (g x)` → `a + g x`, and `f x = (g x)` → `f x = g x`. Brackets around an operator expression inside another operator expression stay, as in `(a * b) + c`, because the grammar reads every chain of operators from the right.
- A dot with no spaces between two names: `not.isSpace` → `not . isSpace`, unless the module turns on `OverloadedRecordDot`.
