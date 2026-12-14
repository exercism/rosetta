# Fixtures

A fixture case shows some code and what Rosetta makes of it.
Anyone should be able to open a case and see what it checks within a few seconds.

Each language keeps its cases in `test/languages/<language>/`, with a folder for each output:

```
test/languages/elixir/
  snippet/fixtures/removes-doc/
    solution.ex
    snippet.ex
  representation/fixtures/sorts-maps/
    solution.ex
    same.ex
    representation.txt
  analysis/fixtures/two-fer/no-guard/
    solution.ex
    comments.json
```

The examples in this doc are in Elixir, and Elixir has a full set of cases to copy from.
In your language, `<ext>` is its usual file extension.
`<track>` is the track's slug, such as `common-lisp`, and `<language>` is the same slug with underscores, such as `common_lisp`.

Each output has its own cases.
If two outputs have a similar rule, such as leaving out comments, write a case for each.

[`test/fixtures_test.rb`](../test/fixtures_test.rb) finds every case, so you don't have to list a new case anywhere.

## Writing a good case

- **Check one thing.**
  If a case shows two rules, split it into two cases.
- **Name the case after what it checks**, in lower case with hyphens.
  The sections below say how to name each kind.
- **Use as little code as shows the rule.**
  Leave out every line that makes no difference to the rule.
  A case can be one line long, without the module or class around it, if the code still parses and the rule still applies.
- **Use ordinary names**, such as `add(left, right)` or `greet(name)`, and never `foo` or `x1`.
  The code only has to parse, so it can call functions that aren't defined.
- **Write code as a student would**, with the language's usual layout, unless the case is about layout.
- **Cover the cases where a rule doesn't apply** as well as those where it does.
  If a rule removes comments, add a case with a comment marker inside a string, which stays.

To add a case:

1. Create its folder, and write `solution.<ext>`.
2. Decide what Rosetta should return.
3. Run `./bin/write-expected test/languages/<language>/<output>/fixtures/<case>`.
   This writes what Rosetta returns: `snippet.<ext>`, `representation.txt` or `comments.json`.
   It replaces the file if there is one.
4. Read the new file, and check that it says what you decided in step 2.
   If it doesn't, work out whether the rule or your expectation is wrong before you go on.
   From then on, the tests fail if Rosetta returns anything else.
5. Run the language's tests with `./bin/run-tests.sh <track>`.

If a test fails, it names the case's folder and shows a diff.
If you change a rule on purpose, run `./bin/write-expected test/languages/<language>`, which updates all of the language's cases, and read the diff of every file it changes.

To see how Rosetta parses a file before you write a case, run `./bin/inspect <track> <file>`.

## Snippet cases

A snippet case has the student's code and the snippet that the website shows.
Its name starts with a verb that says what happens to the code, such as `removes-doc`, `keeps-imports-and-aliases` or `collapses-blank-lines`.

For example, [`removes-doc`](../test/languages/elixir/snippet/fixtures/removes-doc/) has this `solution.ex`:

```elixir
defmodule Maths do
  @doc "Adds two numbers"
  def add(left, right), do: left + right
end
```

Its `snippet.ex` is:

```elixir
defmodule Maths do
  def add(left, right), do: left + right
end
```

The rules are in `lib/rosetta/languages/<language>/snippet/spec.rb`.
For each thing they leave out, write a case for each way that students write it.
Then write a case for similar code that stays.
[`test/engine/snippet_test.rb`](../test/engine/snippet_test.rb) tests the rules that apply to every language, such as the length limits.

## Representation cases

A representation case has the student's code and a `representation.txt`.
This file holds the representation, and then a list of the placeholders with the name replaced by each one.
The case's name starts with a verb that says what happens to the code, such as `renames-structs`, `drops-imports`, `ignores-quote-style` or `sorts-maps`.

For example, [`renames-attributes-that-are-read`](../test/languages/elixir/representation/fixtures/renames-attributes-that-are-read/) has this `solution.ex`:

```elixir
defmodule Shop do
  @limit 3
  def full?(items), do: length(items) == @limit
end
```

Its `representation.txt` is:

```
(source
  (call defmodule
    (arguments
      (module_name (alias PLACEHOLDER_1)))
    (module_body
      (call def
        (arguments
          (function_head PLACEHOLDER_2
            (arguments
              (variable PLACEHOLDER_3))))
        (do_block
          (binary_operator
            (call length
              (arguments PLACEHOLDER_3)) ==
            (attribute PLACEHOLDER_4))))
      (unary_operator @
        (call PLACEHOLDER_4
          (arguments 3))))))

PLACEHOLDER_1: Shop
PLACEHOLDER_2: full?
PLACEHOLDER_3: items
PLACEHOLDER_4: limit
```

The list is the quickest part to check.
Here it shows that Rosetta renames `limit`, and that `length` keeps its name.

Many rules are about two pieces of code.
Add a second file to show the pair:

- `same.<ext>` has to get the same representation as `solution.<ext>`.
- `different.<ext>` has to get a different representation.

For example, [`sorts-maps`](../test/languages/elixir/representation/fixtures/sorts-maps/) has this `solution.ex`:

```elixir
def new(color), do: %{wheels: 4, color: color}
```

Its `same.ex` has the keys in the other order:

```elixir
def new(color), do: %{color: color, wheels: 4}
```

In `same.<ext>`, change only the code that the case is about, and keep the names the same.
A case can have both files, as [`keeps-each-spec-with-its-function`](../test/languages/elixir/representation/fixtures/keeps-each-spec-with-its-function/) does.
Change only one thing in `different.<ext>` too.
If it has two changes, the test will pass even if only one of them makes a difference.

The rules are in `lib/rosetta/languages/<language>/`, in `common/` and `representation/`.
Write cases for:

- each kind of name that a solution can define, and similar names that stay
- each thing the language drops, such as comments, docs and imports
- each piece of syntactic sugar listed in `transition/<language>/representer.md`, at the top of this repo
- each kind of code that Rosetta sorts, and similar code that stays in order
- each pair that looks alike but has to stay apart, such as `1` and `1.0`

## Analysis cases

An analysis case has the student's code and a `comments.json`, which holds the list of comments that Rosetta returns for it.
The cases are grouped by exercise, in a folder named after the exercise's slug: `analysis/fixtures/<exercise>/<case>/`.

For example, [`two-fer/no-guard`](../test/languages/elixir/analysis/fixtures/two-fer/no-guard/) has this `solution.ex`:

```elixir
defmodule TwoFer do
  @moduledoc "Shares things"

  @spec two_fer(String.t()) :: String.t()
  def two_fer(name \\ "you"), do: "One for #{name}, one for me."
end
```

Its `comments.json` is:

```json
[
  {
    "comment": "elixir.two-fer.use_guards",
    "type": "actionable"
  }
]
```

If a comment's text has gaps to fill in, such as the right name for a function, the comment also has `params`.
If Rosetta gives no comments, `comments.json` is `[]`.

Name a case after what the student did, such as `uses-enum-map`, `no-guard` or `leaves-in-todo-comment`.
The exercises with an analysis each have a folder in `lib/rosetta/languages/<language>/analysis/`.
Its `spec.rb` says when the exercise gives each comment, and [analysis.md](./analysis.md) explains the types and how to read the rules.
Write these cases for each exercise:

- **`expected-solution`** is a good solution, which gets no comments.
  Every exercise with an analysis has one.
- **One case for each comment** that the exercise can give.
  Start from the expected solution and change only what triggers the comment, so that the case gets that comment and no others.
  Leave out any function that makes no difference to it.
- **More cases for a comment** if its rule looks for several things, with one case for each.
- **A case that starts with `allows-`** for code that looks like a mistake but gets no comment, such as `allows-with-missing-price-with-reject`.

If an exercise has no analysis of its own, Rosetta uses the language's general analysis.
Its cases are in `analysis/fixtures/general/`, because no exercise has the slug `general`.
Put the cases for checks shared by every exercise there too, so that each one is written once.

## Code in several files

If a case needs several files, or the file's name makes a difference, use a folder called `solution/` in place of `solution.<ext>`.
It holds the files with the names and folders that a student would use, such as `solution/lib/car.ex` and `solution/lib/shop.ex`.
`same/` and `different/` work in the same way.
[`joins-files-in-any-order`](../test/languages/elixir/representation/fixtures/joins-files-in-any-order/) has both.

## Code that gets an error

If Rosetta should return an error, the case has an `error.json`, which holds the error that Rosetta returns.
Create an empty `error.json` first, and then `./bin/write-expected` fills it in.
For example:

```json
{
  "type": "parse_error",
  "message": "The code has a syntax error",
  "file": "solution.ex",
  "line": 1,
  "column": 17
}
```

A snippet can come with an error, so its case has both files.
A representation or an analysis with an error has no result, so its case has only `error.json`, as in [`code-that-does-not-parse`](../test/languages/elixir/representation/fixtures/code-that-does-not-parse/).

If a case has no `error.json` and Rosetta returns an error, the test fails.
So if you make a typo in a solution, its test will tell you.

## Ruby tests

Use a Ruby test for anything that a case can't show well, such as:

- one step on its own, such as `GenerateAST` (see [how-it-works.md](./how-it-works.md) for the steps)
- the same rule for a long list of words
- a command used by the language's analysis

Keep each Ruby test beside the output it tests:

- `common/` tests the code in `lib/rosetta/languages/<language>/common/`, such as `generate_ast_test.rb`.
  It also holds `stage_helper.rb`, which runs the language's stages by hand.
- `representation/` tests the representation's stages and names, such as `names_test.rb`, `normalise_test.rb` and `reorder_test.rb`.
- `analysis/` tests the commands used by the analysis, such as C#'s `TypeOf`.

## Request tests

A request test sends a full JSON request to Rosetta and checks the whole response, so it tests the format that the website sends and receives.
[`test/fixtures/requests/`](../test/fixtures/requests/) has only a few: one each for Ruby, C#, Python, SQLite and TypeScript, and one for a solution that doesn't parse.
`bin/check-docker-image.sh` also sends them to the Docker image.
A new language needs none.
