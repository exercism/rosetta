# Snippets

The website shows the first lines of each solution on its card.
A snippet is those lines: the first 15 lines of the solution's main file, without its comments or the boilerplate at its top, such as imports, so that the card shows the student's own code.
Every track gets a snippet, even when its solution can't be represented.

This doc covers the `snippet` output and the declarations that say what to leave out.
[common.md](./common.md) covers the language folder and the comments and docstrings declared in `common/spec.rb`, which the snippet reads.

## The `snippet` output

The `snippet` output holds the start of the solution, which the website shows on the solution's card, and the snippet's version:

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
The README's ["The response"](../README.md#the-response) section describes the shape of an error.

## Where the snippet comes from

Each language's `Snippet::Spec` class says what to leave out of the snippet.
A language keeps it in its folder, as `snippet/spec.rb`, and its snippet reads the comments and docstrings declared in `common/spec.rb`.
A track with no language of its own gets the code as the student wrote it, cut to the length below.

```ruby
module Rosetta::Languages::Ruby::Snippet
  class Spec < Rosetta::Engine::Snippet
    version 1
    remove :comments
    skip_at_top :require, :require_relative
  end
end
```

The snippet comes from the solution's main file.
This is the first file listed in `files.solution` in the exercise's `.meta/config.json` that the student submitted, or else the student's first file.
The snippet reads `.meta/config.json` from the request's `exercise_files`.
The engine runs the snippet on the tree from the language's grammar, before `GenerateAST` or any other stage changes it.
If the file doesn't parse, the snippet is the code as the student wrote it: nothing is removed or skipped, and only the length limits below apply.
Without a tree, the engine can't tell comments and imports apart from code reliably.

Each removal cuts the bytes out of the original source, so the student's formatting stays.
The engine then drops the lines left empty by a removal and the blank lines at the top, turns each run of blank lines into one, keeps the first 15 lines and cuts each line after 200 characters.
If the main file is over 200 KB, or doesn't parse, the snippet is its first 15 lines, cut after 200 characters.

## Versions

Bump the snippet's version (`version 2`) whenever its snippets could change.
The snippet has its own version, separate from the representation's, so a change to it never makes the website represent the track's solutions again.

## Snippet tests

Each snippet test checks one thing, and its folder is named after what it checks.
For example, [`test/languages/elixir/snippet/fixtures/removes-doc/`](../test/languages/elixir/snippet/fixtures/removes-doc/) holds two files:

- `solution.ex` is the student's code:
  ```elixir
  defmodule Maths do
    @doc "Adds two numbers"
    def add(left, right), do: left + right
  end
  ```
- `snippet.ex` is the expected snippet:
  ```elixir
  defmodule Maths do
    def add(left, right), do: left + right
  end
  ```

To add a test:

1. Create `test/languages/<language>/snippet/fixtures/<what it checks>/`.
   The language's folder is the track's slug with underscores, such as `common_lisp`.
   Give the test a name that starts with a verb, such as `removes-doc` or `keeps-imports-and-aliases`.
2. Write `solution.<ext>`, with the fewest lines that show what the test checks.
   It must parse.
3. Write `snippet.<ext>` by hand, with the snippet you expect from Rosetta.
4. Run the track's tests with `./bin/run-tests.sh <track>`.
   If Rosetta's snippet is different, the test fails, names its folder and shows a diff.

To run only the snippet tests, run `bundle exec ruby -Itest test/snippet_fixtures_test.rb`.
[`test/snippet_fixtures_test.rb`](../test/snippet_fixtures_test.rb) finds the tests of every track, so a language's first snippet test needs no other setup.
[`test/engine/snippet_test.rb`](../test/engine/snippet_test.rb) tests the rules that apply to every language, such as the length limits and what happens if a file doesn't parse.

## remove

`remove :comments` removes every comment, wherever it is.
A comment is any node with `comment` in its type, or a type listed in the Spec's `comments_are`, or text that matches the language's `comment_text` (see [common.md](./common.md#comment_text)).

`remove :docstrings` removes every docstring. A language says which code is a docstring in its Spec, with `docstrings_are`.
If a code pattern can't describe a language's docstrings, its snippet defines `self.docstring?(node, parent)` instead, as Python's and Julia's do.

```ruby
remove :comments, :docstrings
```

## skip_at_top

This declaration skips the statements at the top of the file that start with one of these words, such as imports.
A word must match a whole word, in any case, so `:require` doesn't match `require_relative`.
The engine stops at the first other statement, so the same words further down stay.
It also skips any punctuation straight after a skipped statement that the grammar leaves out of the tree, such as the `;` in R's `library(a); library(b)`.

```ruby
skip_at_top :import, :from
```

If the language puts the rest of the file inside a node with a header line (as F# does with `module Leap`), list that node's type in `containers`.
The engine then skips only the header line and the closing bracket, and goes on with the statements inside.
If skipping would leave nothing, the engine keeps the containers, and if that leaves nothing too, it skips nothing.

```ruby
containers :named_module, :namespace
```

If the grammar puts the statements inside a container in a node of their own, as Julia's grammar puts the body of `module Leap` in a `block`, give that node's type too.
The engine then goes on with the statements inside that node.

```ruby
containers module_definition: :block
```

If the grammar gives the container's closing line a node of its own, as Dyalog APL's grammar does with `:EndNamespace`, list that node's type in `container_ends`.
The engine then skips it with the header line, as it does a closing bracket.

```ruby
container_ends :endnamespace_statement
```

If the language indents the code inside a container, as Dyalog APL does inside a `:Namespace`, add `unindent`.
The engine then removes the indentation that every line of the snippet has, so the code starts at the left.

```ruby
unindent
```

The lines that the snippet shows are the only ones that count, so a line further down the file makes no difference.
If the lines mix tabs and spaces, the engine removes only the characters that all of them start with, so the lines stay aligned with each other.

With `lines_only`, `skip_at_top` skips lines.
It also skips the lines after a skipped line that are indented or start with a closing bracket, such as the names in a multi-line import.
A pair skips a block of lines, from a line that starts with the first word to the next line that holds the second:

```ruby
skip_at_top "CLASS" => "IMPLEMENTATION."
```

## wrapped_in

Some languages wrap every solution in a statement of its own, as Java does with `class Leap { ... }`.
This declaration shows the code inside it.
It gives the wrapper's node type, and the type of the node that holds its brackets and the code inside:

```ruby
wrapped_in class_declaration: :class_body
```

The engine skips the wrapper's header, from its modifiers to its opening bracket, and its closing bracket.
It does this if the wrapper is the only statement left in the file after the ones skipped by `skip_at_top`.
If the file has several classes, or a class and an enum, the snippet keeps every header, so the reader can tell which type each method belongs to.
The words in `skip_at_top` don't apply to the code inside a wrapper.
If the wrapper is empty, the snippet keeps it.
Add `unindent` as well, so the code inside starts at the left.

## Rules for lines

These declarations only work with `lines_only`:

- `skip_at_bottom :end` skips the lines at the bottom that start with one of the words.
- `remove_lines ".data"` removes the lines that start with one of the words, wherever they are.

`lines_only` makes a language apply its rules to lines, for a grammar with no useful tree for the code at the top of a file.
Call it before the other rules.
The engine still parses the file, and removes the comments and docstrings found in the tree.

```ruby
lines_only
```
