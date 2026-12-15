# How Rosetta differs from the original Fortran representer

Fortran had no representer of its own, so the track used the website's basic representation, which deleted every space and line break and kept everything else as written. The [transition README](../README.md#tracks-that-had-no-representer-of-their-own) lists the changes that apply to every such track.
[suggestions.md](./suggestions.md) lists further changes for the maintainers to discuss.

These are the Fortran-specific changes:

- **The case of keywords and library names no longer matters**, because Fortran ignores it. We write them all in lower case, and strings keep their case. For example, `MOD(year, 4) == 0 .AND. x` and `mod(year, 4) == 0 .and. x` used to get different representations, and now generate the same representation.
- **`&` continuations no longer matter.** For example, `r = a .and. &` with `b` on the next line used to get a different representation from `r = a .and. b`, and now they generate the same representation. Fortran's parser reads both as the same statement.
- **The name after `end`, and the kind of unit it ends, no longer matter.** For example, `end function is_leap_year`, `end function` and `end` used to give three representations, and now give one. Fortran's parser reads all three as the same end of the unit.
- **`.eq.` and `==` are the same**, and so are `.ne.`, `.lt.`, `.le.`, `.gt.` and `.ge.` and their symbols. For example, `mod(year, 400) .EQ. 0` and `mod(year, 400) == 0` now generate the same representation. Fortran defines each pair as the same operator.
- **`(/ 1, 2 /)` and `[1, 2]` are the same array.** For example, `x = (/ 1, 2 /)` and `x = [1, 2]` now generate the same representation. Both are syntactic sugar for Fortran's array constructor.
- **Statement labels are renamed like other names.** For example, a solution with `go to 20` and labels `10` and `20` generates the same representation as one with `go to 200` and labels `100` and `200`.
  A jump to a different label still generates a different representation.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets no representation.

## Syntactic sugar that generates the same representation

Fortran's parser reads each of these pairs as the same program, so Rosetta gives them one representation.
The basic representation kept each of them as written, apart from a keyword with or without its space, such as `else if` and `elseif`, which it already treated as the same.

- The case of keywords and names: `IF (A > B) THEN` → `if (a > b) then`, and `MOD(Year, 4)` → `mod(year, 4)`.
- Quote style: `'it''s'` → `"it's"`, and `"say ""hi"""` → `'say "hi"'`.
- Number syntax: `007` → `7`, `1e3` → `1000.0` and `1.5D0` → `1.50d0`. An integer, a default real and a double precision real stay apart, and a kind such as the `dp` in `2.0_dp` stays.
- Relational operators: `a .eq. b` → `a == b`, and the same for `.ne.`, `.lt.`, `.le.`, `.gt.` and `.ge.`.
- Array brackets: `(/ 1, 2 /)` → `[1, 2]`.
- A keyword with or without its space: `else if` → `elseif`, `go to` → `goto`, `double precision` → `doubleprecision`, and `intent(in out)` → `intent(inout)`.
- End statements: `end function f` → `end function` → `end`, and `end if` → `endif`.
- Brackets that only group: `(a * b) / c` → `a * b / c`.
- The `::` of a declaration: `integer :: f` → `integer f`.
- A `;` after a statement, and a `&` line continuation: `r = a > b;` → `r = a > b`.
