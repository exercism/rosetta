# How a request flows through Rosetta

## The request

The website POSTs JSON like this:

```json
{
  "track_slug": "ruby",
  "exercise_slug": "two-fer",
  "outputs": ["representation", "snippet"],
  "solution_files": { "two_fer.rb": "def two_fer(name = 'you')\n ...\nend\n" },
  "exercise_files": { "two_fer_test.rb": "...", ".meta/config.json": "..." }
}
```

- `outputs` lists what to generate, as one or more of `representation`, `snippet` and `analysis`. Rosetta only runs the steps needed for these outputs.
- `solution_files` are the student's files.
- `exercise_files` are the exercise's test files and stub. The snippet and the analysis read the exercise's `.meta/config.json` from them, to find the solution's main file. The representation doesn't use them.

## The response

Rosetta responds with `200` and one key for each output asked for:

```json
{
  "representation": {
    "representation": "...",
    "mapping": { "PLACEHOLDER_1": "name" },
    "version": 12
  },
  "snippet": {
    "snippet": "def two_fer(name = 'you')\n ...",
    "version": 1
  }
}
```

Each output's section lists its fields: [representation](#the-representation-output), [analysis](./analysis.md#the-analysis-output) and [snippet](#the-snippet-output).
Each output has its own version, so a change to one output never makes the website generate the others again.

If something goes wrong with an output, that output has an `error` key, and the other outputs still come back.
An error has the same shape for every output:

```json
{
  "representation": {
    "version": 12,
    "error": {
      "type": "parse_error",
      "message": "The code has a syntax error",
      "file": "two_fer.rb",
      "line": 2,
      "column": 9
    }
  },
  "snippet": {
    "snippet": "def two_fer(name = 'you')\n ...",
    "version": 1,
    "error": {
      "type": "parse_error",
      "message": "The code has a syntax error",
      "file": "two_fer.rb",
      "line": 2,
      "column": 9
    }
  }
}
```

- `type` says what kind of error it is, and `message` says what went wrong. Every error has both.
- `file`, `line` and `column` are in a `parse_error`, and say where the grammar first found an error. `file` is the file's name in `solution_files`. The line and the column count from 1, and the column counts bytes. An error that has no one place, such as a PHP file that holds no PHP code, has only the `file`.
- `class` is in an `internal_error`, and gives the class of the error raised by one of Rosetta's rules, such as `KeyError`.

An output can have an `error` and still hold its result.
If the main file doesn't parse, the snippet is the code as the student wrote it, with the `parse_error` beside it.
A representation or an analysis with an `error` holds no result.

The output's `version` is beside the `error`, if the track has a version for that output.
If a track doesn't support an output yet, the error's type is `not_supported`.
Each output's section lists its other types.

The website reports the whole `error`, so nothing in it ever holds the student's code.
The message of an error raised by a rule can quote that code, so an `internal_error` has a fixed `message`, and Rosetta's log gets the original message and the backtrace.

The response is a `400` if the request is invalid, including when `outputs` is missing or empty.

From Ruby, call `Rosetta::Generate` with the outputs as symbols:

```ruby
Rosetta::Generate.("ruby", solution_files, outputs: %i[representation snippet], exercise_files:)
```

## Snippets

### Which file the snippet comes from

The snippet comes from the solution's main file.
This is the first file listed in `files.solution` in the exercise's `.meta/config.json` that the student submitted, or else the student's first file.
The snippet reads `.meta/config.json` from the request's `exercise_files`.

### How the engine makes it

The engine runs the snippet on the tree from the language's grammar, before `GenerateAST` or any other stage changes it.
If the file doesn't parse, the snippet is the code as the student wrote it: nothing is removed or skipped, and only the length limits below apply.
Without a tree, the engine can't tell comments and imports apart from code reliably.

Each removal cuts the bytes out of the original source, so the student's formatting stays.
If a skipped statement is followed by punctuation that isn't in the tree, such as the `;` in R's `library(a); library(b)`, the engine cuts that too, so no stray `;` is left behind.
The engine then drops the lines left empty by a removal and the blank lines at the top, and turns each run of blank lines into one.
If a removal comes straight after a line that opens a block, such as `defmodule TwoFer do` followed by a `@moduledoc`, the engine drops the blank lines after the removal too, so the block doesn't start with a blank line.
A line opens a block if the next line of code is indented under it.
Finally, the engine keeps the first 15 lines and cuts each line after 200 characters.
If the main file is over 200 KB, or doesn't parse, the snippet is its first 15 lines, cut after 200 characters.
A track with no language of its own gets the code as the student wrote it, cut to the same length.

### The `snippet` output

The `snippet` output holds the start of the solution and the snippet's version:

```json
{ "snippet": { "snippet": "def two_fer(name = 'you')\n ...", "version": 1 } }
```

A snippet can come with an `error`.
If the main file doesn't parse, the snippet is the code as the student wrote it, and the `error` says where the grammar first found an error:

```json
{
  "snippet": {
    "snippet": "def two_fer(name = 'you')\n ...",
    "version": 1,
    "error": {
      "type": "parse_error",
      "message": "The code has a syntax error",
      "file": "two_fer.rb",
      "line": 2,
      "column": 9
    }
  }
}
```

If the track has no language of its own, the file is over 200 KB or the code nests too deeply, the snippet is also the code as the student wrote it, with no `error`.

If one of the snippet's rules raises an error, the output has no `snippet`, and its error's type is `internal_error`.
["The response"](#the-response) describes the shape of an error.

## Representations

### The `representation` output

The `representation` output holds the representation, its mapping and its version:

```json
{
  "representation": {
    "representation": "...",
    "mapping": { "PLACEHOLDER_1": "name" },
    "version": 12
  }
}
```

- `representation` is the solution after Rosetta has normalised it, written as a nested, bracketed text form (an s-expression).
- `mapping` says which name each placeholder replaced.
- `version` is the version of the track's representation (see [representations.md](./representations.md#version)).

If a solution can't be represented, the output has an `error` and the version, and no representation.
The website then marks the submission as unrepresentable.
The error's type is one of these:

- `parse_error`: a solution file doesn't parse with the language's grammar. Every solution passes its tests, so this shows a gap in the grammar, such as syntax newer than the pinned commit. The `error` gives the file's name and where the grammar first found an error, so the grammar can be fixed.
- `too_deep`: the code nests deeper than 1,000 levels.
- `too_large`: the solution files hold more than 200 KB, or the exercise files more than 500 KB. The load balancer limits bodies to 1 MB.
- `no_source_files`: none of the solution's files is a source file of the language. Rosetta ignores files in other formats, such as Rust's `Cargo.toml` or a `HELP.md`, and test and config files, such as `leap_test.go` or `babel.config.js`.
- `internal_error`: one of Rosetta's rules raised an error. This is a bug in Rosetta, so it also writes the whole error to the log. The `error` gives the class of the error raised.
- `not_supported`: the track has no language of its own, so the error has no version. A track has a language of its own if it has a folder with a `common/spec.rb` in [`lib/rosetta/languages/`](../lib/rosetta/languages/).
