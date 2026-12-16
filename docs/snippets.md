# Snippets

## Introduction

Each solution's card on the website shows the first lines of the student's code.
We call those lines the snippet.
To show the student's own code, a snippet leaves out comments and the boilerplate at the top of the file, such as imports and namespaces, and then takes the first 15 lines of what's left.

This doc covers the options that decide what a snippet leaves out, so that it shows the interesting code.
Comments and docstrings are declared once for the whole language, in `common/spec.rb`.
Read [common.md](./common.md) for details.

The easiest way to get started is to read a [test file](https://github.com/exercism/rosetta/blob/main/test/languages/elixir/snippet/rules_test.rb) to see what a snippet looks like, and then the [spec](https://github.com/exercism/rosetta/blob/main/lib/rosetta/languages/elixir/snippet/spec.rb) that makes it.

## Contributing

If you see a snippet on Exercism that could be better, please open a PR to improve it.

PRs that improve snippets are very welcome, whether a human or an LLM wrote them.
PRs that make arbitrary changes, or change Rosetta's internals without prior agreement, will be closed.

If you just see a problem and want to tell us, that's great too. Please open a [forum post](https://exercism.org/forum/new?category=building_snippets) and we'll look into it.

### Try a change

To see your change on a snippet, start from a fresh clone and follow these steps.

1. Install git, a C compiler and the Ruby version named in `.ruby-version`.
   With rvm, run `rvm install $(cat .ruby-version)`.
2. Run `bundle install`.
3. Build the grammar for your language, for example `./bin/build-grammars ruby`.
   This is much quicker than building every grammar.
4. Save a solution in a file, such as `two_fer.rb`, and run `./bin/inspect ruby two_fer.rb`.
   The end of the output shows the snippet.
5. Change the language's `snippet/spec.rb`, add one to its `version`, and run the same command again.
   Now you can compare the snippet before and after your change.
6. Run `./bin/run-tests.sh ruby` to run Ruby's tests.
   The snippet tests are in `test/languages/ruby/snippet/rules_test.rb`, so add a test there for your change.

Read the "Set up" and "Running the tests" sections of [CONTRIBUTING.md](../CONTRIBUTING.md) for details.

## Options

Each language sets its options in its `snippet/spec.rb` file.
Ruby's looks like this:

```ruby
module Rosetta::Languages::Ruby::Snippet
  class Spec < Rosetta::Engine::Snippet
    version 1
    remove :comments
    skip_at_top "require", "require_relative"
  end
end
```

### version

Every snippet records the version of the spec that made it.
Whenever you change a spec in a way that could change any snippet, add one to its version:

```ruby
version 2
```

### remove

`remove` takes comments, docstrings or both out of the snippet, wherever they are in the file:

```ruby
remove :comments, :docstrings
```

#### :comments

`:comments` removes every comment.
Most grammars call their comment nodes something with `comment` in the name, and Rosetta finds those by itself.
If a grammar uses other names, list them with `comments_are` in `common/spec.rb`.
If its comments can only be spotted by their text, describe them with `comment_text`.
Read [common.md](./common.md#comment_text) for details.

#### :docstrings

`:docstrings` removes every docstring.
List the grammar's docstring nodes with `docstrings_are` in `common/spec.rb`.

In some languages a docstring is an ordinary string in a particular place, such as the first line of a Python function.
For those, write a `self.docstring?(node, parent)` method in the snippet's spec that says whether a node is a docstring.
Python and Julia do this.

### skip_at_top

`skip_at_top` skips the imports and other boilerplate at the top of the file.
You give it the words those lines start with.
Python uses:

```ruby
skip_at_top "import", "from"
```

So for this solution:

```python
import math
from typing import List

def is_leap(year):
    ...
```

the snippet skips the first two lines and starts at `def is_leap`.

It only skips from the top.
Once it reaches a line that starts with any other word, it stops, and an `import` further down the file stays in the snippet.

The word has to be the whole first word of the line.
So `"library"` skips `library(a)` and `library a`, but not `library_x(b)`.
Case doesn't matter.
To skip `require_relative` as well as `require`, list both:

```ruby
skip_at_top "require", "require_relative"
```

### containers

In some languages, the whole file sits inside a module or namespace, like this F#:

```fsharp
module Leap

open System

let leapYear year = ...
```

Without `containers`, the snippet would stop at `module Leap` and show everything, including `open System`.
`containers` tells the snippet to skip the `module Leap` line and carry on skipping imports inside it, so the snippet starts at `let leapYear`.
If the module ends with a closing bracket, the snippet skips that too.

If skipping the module line would leave nothing to show, the snippet keeps it.
If the snippet would still be empty, it skips nothing at all.

#### Node types

List the node types that the grammar uses for these modules.
F#'s grammar has three: `named_module` for `module Leap`, `module_defn` for `module Helpers =` and `namespace` for `namespace Exercism`.
So F# uses:

```ruby
containers :named_module, :module_defn, :namespace
```

#### Node types with a body

In some grammars, the code inside the module is in a node of its own.
Julia's grammar, for example, puts the code inside `module Leap` in a `block` node.
For those, give the module's node type and the inner node's type:

```ruby
containers module_definition: :block
```

### container_ends

In some languages, a module ends with a line of its own, like this Dyalog APL:

```apl
:Namespace Leap
    LeapYear←{...}
:EndNamespace
```

`containers` skips the `:Namespace Leap` line.
`container_ends` tells the snippet to skip the `:EndNamespace` line too.
List the node type that the grammar uses for that line:

```ruby
container_ends :endnamespace_statement
```

### unindent

Inside a module or class, code is usually indented.
Once the snippet has skipped the module or class line, the code it shows would start part way across the card.
`unindent` moves it back to the left edge:

```ruby
unindent
```

The snippet removes the indentation that all of its lines share, so the lines keep their indentation relative to each other.
It only looks at the lines it shows, so code further down the file makes no difference.
If the lines mix tabs and spaces, it only removes what they all start with.

### wrapped_in

In some languages, every solution is wrapped in a class, like this Java:

```java
package leap;

class Leap {
    boolean isLeapYear(int year) {
        ...
    }
}
```

`wrapped_in` tells the snippet to show what's inside the class.
You give it the grammar's node type for the class, and its node type for the class's body.
Java uses:

```ruby
wrapped_in class_declaration: :class_body
```

So the snippet skips `package leap;` (with `skip_at_top`), then the `class Leap {` line and the closing `}`, and starts at `boolean isLeapYear`.
Add `unindent` as well, so the method starts at the left edge.

**The snippet only does this if the class is the only thing left in the file.
If the file has two classes, or a class and an enum, the snippet keeps them all as they are, so the reader can see which class each method belongs to.**

An empty class stays as it is too.
The words given to `skip_at_top` aren't skipped inside the class.

### lines_only

In some languages, the boilerplate is easier to spot line by line than in the grammar's tree, such as MIPS's `.data` lines or the `end Leap` at the bottom of a Lean file.
`lines_only` makes the snippet work on lines of text instead.
Put it before the other options:

```ruby
lines_only
```

The snippet still uses the grammar to find comments and docstrings.
Everything else works on lines, and three options change.

#### skip_at_top

With `lines_only`, `skip_at_top` skips each line at the top that starts with one of its words.
If an import runs over several lines, it also skips the lines after it that are indented or start with a closing bracket.

To skip a whole section, give a pair of words.
ABAP uses this to skip a class's `DEFINITION` section, which only lists what its `IMPLEMENTATION` section defines:

```ruby
skip_at_top "CLASS" => "IMPLEMENTATION."
```

The snippet skips from the line that starts with `CLASS` down to the line that contains `IMPLEMENTATION.`

#### skip_at_bottom

`skip_at_bottom` skips the lines at the bottom of the file that start with one of its words.
Lean uses it to skip the `end Leap` that closes the namespace skipped at the top:

```ruby
skip_at_bottom "end"
```

It only works with `lines_only`.

#### remove_lines

`remove_lines` removes every line that starts with one of its words, wherever it is in the file.
MIPS uses it to remove assembler directives, which only say where code and data go:

```ruby
remove_lines ".data", ".text", ".globl"
```

It only works with `lines_only`.
