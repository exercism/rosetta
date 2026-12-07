# How Rosetta differs from the original Batch representer

Batch had no representer of its own, so the track used Basic, which splits the code into tokens, keeps line breaks and renames nothing.
These are the Batch-specific changes:

- **The names chosen by the student no longer matter.** Rosetta renames variables assigned by `set`, `set /a` and `set /p`, the variables of `for` loops and labels. A variable set by cmd.exe, such as `%random%` or `%errorlevel%`, keeps its name. For example, `set /a Year=%~1` followed by `echo %Year%` and `set /a y=%~1` followed by `echo %y%` used to get different representations, and now generate the same representation. Labels work the same way: `call :Greet` with its label `:Greet` gets the same representation as `call :say` with its label `:say`.
- **The case of keywords, commands, switches, variable names and labels no longer matters**, because cmd.exe ignores it. cmd.exe treats `%%i` and `%%I` as different `for` variables, so a loop that uses both gets two placeholders. Text, such as what `echo` prints, keeps its case. For example, `ECHO %NAME%` and `echo %name%` now generate the same representation, and `echo Hello` and `echo hello` are still different.
- **Spaces in `set /a` no longer matter.** For example, `set /a total = count + 1` and `set /a "total=count+1"` now generate the same representation.
- **The way a number in `set /a` is written no longer matters.** Rosetta writes each number as its value, so `0x10`, `020` and `16` generate the same representation.
- **Quotes around a whole `set` no longer matter.** For example, `set "name=you"` and `set name=you` now generate the same representation.
- **Brackets around the body of `if`, `else` and `for` no longer matter.** For example, `if %a%==1 (echo one)` and `if %a%==1 echo one` now generate the same representation.
- **The order of `setlocal`'s options no longer matters.** For example, `setlocal enableextensions enabledelayedexpansion` and `setlocal enabledelayedexpansion enableextensions` now generate the same representation.
- **Spaces between the items of a `for` loop no longer matter.** For example, `for /l %%i in (1, 1, 10)` and `for /l %%i in (1,1,10)` now generate the same representation.
- **Spaces and the `1` in a redirection no longer matter.** For example, `echo a > nul`, `echo a >NUL` and `echo a 1>nul` now generate the same representation.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets a representation from Basic.

## Syntactic sugar that generates the same representation

cmd.exe reads each of these pairs as the same program, so Rosetta gives them one representation.
Basic kept each of them as written.

- The case of keywords, commands, switches, variable names and labels: `IF NOT DEFINED Name GOTO :End` → `if not defined name goto :end`.
- Quotes around a whole `set`: `set "name=you"` → `set name=you`.
- Spaces and quotes in `set /a`: `set /a "total = count + 1"` → `set /a total=count+1`.
- Number syntax in `set /a`: `0x10` → `16` and `020` → `16`.
- Brackets around a body: `if %a%==1 (echo one)` → `if %a%==1 echo one`.
- The order of `setlocal`'s options: `setlocal enableextensions enabledelayedexpansion` → `setlocal enabledelayedexpansion enableextensions`.
- Spaces and the `1` in a redirection: `echo a 1> nul` → `echo a >nul`.
- Spaces in the items of a `for` loop: `(1, 1, 10)` → `(1,1,10)`.
