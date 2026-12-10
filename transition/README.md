# How Rosetta differs from the tools it replaces

Rosetta replaces three tools:
- Track representers
- Track analyzers
- Our global snippet extractor

This `transition` folder explains any student-facing differences from those tools, so that the authors of the original tools can understand anything that's changed. In general, for this first version, we've aimed to keep things as close as possible, with the exceptions of:
- Fixing bugs
- Making global uncontroversial improvements

Each language has a subfolder here, which contains `representer.md` and `snippet.md`, and `analyzer.md` if the track had an analyzer or has an analysis now. If a track had no representer of its own, its `representer.md` compares Rosetta with the website's basic representation, which the track used before (see [Tracks that had no representer of their own](#tracks-that-had-no-representer-of-their-own)).

This file lists the differences that apply to every language.
Each language's files list only that language's own differences.

## Global changes

### Summary

- **Representer:** We strip comments and imports, normalise names, quote style, number syntax and grouping brackets.
- **Analyzer:** We've removed comments on failing solutions (never shown to students) and exemplar-matching celebratory comments (we'll do this globally at the website level instead).
- **Analyzer:** a solution can get a single essential comment or several other comments (analyzers were split on this, but this was the desired original behaviour).
- **Analyzer:** only the solution's main file is analysed.
- **Snippet:** Comments are always removed.

### Representer

As a reminder, the purpose of representations is to group solutions that are materially the same in approach and technique. These can then have comments written and applied to anyone that submits something in this pattern, and the comments should be about the approach/techniques. Representations are **not** intended to suggest that two solutions are **identical**. There might be valid feedback a mentor would give to one but not the other (e.g. we might normalise `x == false`, which could be better written as `!x` in a language), but we do not care about that from the perspective of representations - we care about the bigger picture of a solution. Because all solutions that reach this point pass the tests, we know that the student's code is functional, even if not fully optimal.

#### Solutions that now generate the same representation

- **Comments and blank lines.** We strip them, so `x = 1 # the answer` and `x = 1` are the same.
- **Imports.** We strip these too. A solution that passes its tests has already loaded what it needs, so its imports don't tell us anything about its approach. In Ruby, `require "set"` followed by `x = Set.new` is the same as `x = Set.new` on its own.
- **Names.** We replace every name the student defines with a placeholder, so `def f(a) = a` and `def g(b) = b` are the same. Names that come from the language or a library keep their names, so `xs.size` stays `xs.size`.
- **Quote style.** If a language has several ways to quote a string, we treat them all the same. In Ruby, `'you'` and `"you"` are the same, and so are `"a\sb"` and `"a b"`.
- **Number syntax.** If a language has several ways to write a number, we treat them the same, as long as the language reads them as the same value of the same type. In Ruby, `1_000`, `1000` and `0x3E8` are the same, but `1000` and `1000.0` are not (one is an integer and the other a float).
- **Grouping brackets.** Brackets that only group make no difference, so in Ruby `x = (a * b) + c` and `x = a * b + c` are the same.
- **File names and order.** We read every source file the student submits (apart from tests and config), and join them in an order based on their code. So the same code split into `leap.rb` and `helper.rb`, or into `leap.rb` and `utils.rb`, is the same.
- **Line endings.** Windows (`\r\n`) and Unix (`\n`) line endings are the same.

#### Solutions that get no representation

- We don't represent very large or unusual solutions: more than 200 KB of solution files, more than 500 KB of exercise files, code nested more than 1,000 levels deep, or no source files in the track's language. The website marks these as unrepresentable.
- We don't represent a solution with a file that doesn't parse. Solutions pass the tests to get to this point, so such a file shows a gap in our grammar, and we fix the grammar.
- Tracks that Rosetta has no language for get the error `not_supported`.

#### Tracks that had no representer of their own

64 of the 87 tracks had no representer of their own, so the website gave their solutions a basic representation.
It took each file the student submitted, apart from the exercise's test and editor files, and deleted every space, tab and line break from its code.
The representation was each file's name followed by that code, in the order the student submitted the files.
Everything else stayed as written, including comments, imports and names.

The spaces and line breaks between tokens made no difference to the basic representation, and they still make none.
The changes listed above apply to these tracks, and so do these:

- **Spaces inside strings count.** The basic representation deleted them, so `"a b"` and `"ab"` used to get the same representation. Now they get different ones, because they're different strings.
- **Spaces between tokens count where they change the code.** For example, in Scheme, `(list a b)` and `(list ab)` used to get the same representation. Now they get different ones.
- **Indentation counts where it changes the code.** For example, in CoffeeScript, a line indented under an `if` runs only when the condition holds, and the same line without the indent always runs. These used to get the same representation, and now get different ones.
- **Only the track's source files count.** A file in another format, such as a `README.md` submitted with the solution, makes no difference.

### Analyzer

As a reminder, the analyzer comments on a student's solution. Every solution it sees has already passed the tests, so its comments are about making working code better.

#### Comments students no longer get

- **Comments on failing solutions.** Students only see the analysis once their tests pass, so a comment such as "the expected function is missing" never reached anyone. We've removed these, such as JavaScript's `javascript.general.no_method`. Ruby's two-fer still has three of them for now (see [ruby/analyzer.md](./ruby/analyzer.md)).
- **Comments that compare a solution with one expected shape.** These flagged correct solutions that were written differently from what the analyzer expected. For example, JavaScript's `javascript.general.function_not_optimal` fired on any lasagna function that wasn't exactly the expected expression.
- **Exemplar celebrations.** We'll do these on the website instead, for every track. This replaces comments such as JavaScript's `javascript.general.exemplar`.
- **Linter output.** Students can run linters themselves, so we no longer pass their output on. For example, Go's `go.general.gofmt_not_used` is gone.

#### Comments that work differently

- **Every comment has a type** (`essential`, `actionable`, `informative` or `celebratory`). Some analyzers didn't set types, so the website showed all their comments as informative. For example, Ruby's `ruby.leap.std_lib` is now `actionable`.
- **A solution can get several comments.** It gets either one essential comment, or any number of the other types. Once we give an essential comment, we stop. For example, a Ruby two-fer indented with four spaces that builds its string with `+` used to get only the indentation comment. Now it gets `ruby.two-fer.string_concatenation` as well.
- **There's no status.** Analyzers used to approve, disapprove or refer a solution to a mentor. The website no longer uses this, so we've dropped it.
- **We only analyse the main file.** That's the first file in the exercise's `files.solution` that the student submitted, or their first file if none of them match.
- **Syntax errors give `parse_error`.** If the main file doesn't parse, we return the error `parse_error` and no comments. Ruby's two-fer used to give `ruby.general.no_target_module` here.
- **Exercises without an analysis get no comments.** A track with no analysis at all returns the error `not_supported`.

### Snippet

- **We remove every comment**, wherever it is, including at the end of a line. Snippet-extractor's rules for 25 of its 66 tracks only removed the comments above the first line of code. For example, in Ruby, `"One for #{name}, one for me." # interpolation` now shows as `"One for #{name}, one for me."`.
- **A file that doesn't parse keeps its code as written.** Its snippet is its first lines, unchanged, because without a tree we can't tell its comments and imports apart from its code. Tracks that Rosetta has no language for get the same snippet.
- **Tracks without their own rules lose their comments too.** Snippet-extractor showed these tracks' first lines unchanged. For example, a D snippet used to start with `// Leap years.` and `module leap;`. Now it starts at the first function.
