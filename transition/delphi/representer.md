# How Rosetta differs from the original Delphi representer

Delphi had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
Delphi's representation builds on Free Pascal's, because the two are dialects of Object Pascal and use the same grammar.
[Free Pascal's suggestions](../free_pascal/suggestions.md) apply to Delphi too.

These are the Delphi-specific changes:

- **The case of keywords and library names no longer matters**, because Delphi ignores it. We write them all in lower case, and strings keep their case. For example, `Result := IntToStr(Year)` and `result := inttostr(year)` used to get different representations, and now generate the same representation.
- **Variables declared inside a block are renamed**, as other variables are. For example, `var Count := 0;` and `var N := 0;` inside a function, each followed by code that uses the variable, now generate the same representation. An inline variable stays apart from a variable declared in a `var` section before `begin`.
- **A `;` before `end` no longer matters.** For example, `begin a; b; end` and `begin a; b end` now generate the same representation. Pascal reads the extra `;` as an empty statement.
- **A character code is the same as the character it stands for**, and so is `''` inside a string. For example, `S := 'it''s' + #65` and `S := 'it'#39's' + 'A'` now generate the same representation. A code above 127, such as `#200`, stays as written, because its value depends on the string type. Delphi reads each pair as the same string.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Delphi's parser reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation kept each of them as written, so it gave each pair two representations, apart from `-1` and `- 1`, which differ only in a space.

- The case of keywords and names: `BEGIN Result := X END` → `begin result := x end`.
- Quote style and character codes: `'it''s'` → `'it'#39's'`, `'a'#10'b'` → `'a'#$0A'b'`, and `#65` → `'A'`.
- Number syntax: `$FF` → `255`, `%11` → `3`, `1_000` → `1000` and `1.50` → `1.5`. An integer and a real stay apart, so `1` and `1.0` stay apart.
- A negative number and a minus sign before a number: `-1` → `- 1`.
- Brackets that only group: `(a * b) + c` → `a * b + c`.
- A `;` before `end`: `begin a; b; end` → `begin a; b end`.
