# Representations

## Introduction

On Exercism, a mentor can give feedback on a whole group of solutions at once.
To group them, Rosetta turns each solution into a representation, which keeps only what a mentor would comment on.
If two solutions take the same approach, they get the same representation, and the website puts them in the same group.

Take this Ruby solution:

```ruby
require "set"

# Leap years
class Leap
  def self.leap?(year)
    year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
  end
end
```

Its representation is:

```text
(program
  (class (constant PLACEHOLDER_1)
    (class_body
      (singleton_method self PLACEHOLDER_2
        (method_parameters PLACEHOLDER_3)
        (body_statement
          (binary
            (binary
              (binary PLACEHOLDER_3 % 4) == 0) &&
            (binary
              (binary
                (binary PLACEHOLDER_3 % 100) != 0) ||
              (binary
                (binary PLACEHOLDER_3 % 400) == 0))))))))
```

The comment and the `require` have gone, and `Leap`, `leap?` and `year` have become placeholders.
So a solution that calls the parameter `y` and has no comment gets the same representation.

Rosetta only sees solutions that have passed their tests.
So Rosetta can drop code that makes no difference to how the solution works, such as comments, imports and brackets that only group.
It also writes each piece of syntactic sugar in one form, such as Ruby's `x if y` as a block `if`.

This doc covers the options that decide what a representation drops, renames and reorders, for anyone adding a language to Rosetta or improving one.
A language declares its comments, docstrings and `GenerateAST` once in `common/`, for every output.
Read [common.md](./common.md) for details.
Many options take code patterns, which are pieces of the language's code with gaps in them.
Read [code-patterns.md](./code-patterns.md) for details.

The easiest way to get started is to read a [test file](https://github.com/exercism/rosetta/blob/main/test/languages/elixir/representation/rules_test.rb) to see which solutions share a representation, and then the [spec](https://github.com/exercism/rosetta/blob/main/lib/rosetta/languages/elixir/representation/spec.rb) and the [Normalise](https://github.com/exercism/rosetta/blob/main/lib/rosetta/languages/elixir/representation/normalise.rb) that make it.

## Contributing

If you see two solutions on Exercism that should share a representation, or two that shouldn't, please open a PR to improve the rules.

PRs that improve representations are very welcome, whether a human or an LLM wrote them.
PRs that make arbitrary changes, or change Rosetta's internals without prior agreement, will be closed.

If you just see a problem and want to tell us, that's great too. Please open a [forum post](https://exercism.org/forum/new?category=building_representations) and we'll look into it.

For details on how to work with this repo, see [making-changes.md](./making-changes.md).

## Options

Each language sets its options in its `representation/spec.rb` file.
Elixir's looks like this, without its comments:

```ruby
module Rosetta::Languages::Elixir::Representation
  class Spec < Rosetta::Engine::Representation
    version 11
    names_are :identifier, :alias
    names_are_defined_by :module_name
    names_are_defined_by function_head: :target, type_definition: :left
    names_are_defined_by :variable
    names_are_defined_by :attribute
    imports "alias {{...}}", "import {{...}}", "require {{...}}"
  end
end
```

In the specs, a comment after each line shows an example of the code matched by the line, and marks the matched part with «».

The same file can also declare `pattern_contexts`, `placeholder_suffix` and `keywords_used_as_names`, which change how the language's code patterns are read.
Read [code-patterns.md](./code-patterns.md#declarations-for-code-patterns) for details.

### version

Every representation records the version of the spec that made it.
When the version changes, the website represents all of the track's solutions again.
So whenever you change anything that could change any solution's representation, including the language's stages, add one to its version:

```ruby
version 12
```

It accepts a number from 2 to 32767, because the old representers of each track all reported 1.

### names_are

Two students can solve the same problem with different names, like these two Ruby methods:

```ruby
def area(width, height)
  width * height
end
```

```ruby
def area(w, h)
  w * h
end
```

To give them the same representation, Rosetta replaces every name defined by the solution with a placeholder, such as `PLACEHOLDER_1`.
`names_are` tells Rosetta which leaves of the tree hold names.
It accepts node types.
Ruby uses:

```ruby
names_are :identifier, :constant, :instance_variable, :class_variable, :global_variable
```

Rosetta then renames the names in these steps:

1. It collects every name defined by the solution, in all of its files (see `names_are_defined_by` below).
2. It replaces each of those names with a placeholder wherever a leaf of these types holds it: in its definition, and in every use, call and symbol.
3. It numbers the placeholders in the order the names first appear in the representation.
   The output's mapping records which name each placeholder replaced.

A name not defined by the solution stays as it is, such as `puts` or `Math`.
If a leaf's type isn't the first type listed, its placeholder keeps the type, as in `(constant PLACEHOLDER_1)`, so the representation still shows what kind of name it was.

List the node types as they are after `GenerateAST` and `Normalise`, because those stages can change them.
A language can call `names_are` more than once, and each call adds to the list.

#### without_prefix:

In Ruby, the symbol `:count` can stand for the method `count`, as in `items.map(&:count)`.
`without_prefix:` tells Rosetta to read a name without its prefix, so `:count` and `count` get the same placeholder.
It accepts a string:

```ruby
names_are :simple_symbol, without_prefix: ":"
```

A leaf without the prefix holds the same name too.
Objective-C uses this so that `_year` and `year` share a placeholder.
Each leaf keeps the prefix where it was written with it, so they still look different: `_PLACEHOLDER_1` and `PLACEHOLDER_1`.

#### qualified_by:

In PowerShell, a variable can start with a scope, as in `$global:total`.
The scope is part of the name, so `$global:total` and `$script:total` are different variables.
`qualified_by:` tells Rosetta what a scope looks like.
It accepts a regular expression, which matches the start of the name after its prefix:

```ruby
names_are :variable, without_prefix: "$", qualified_by: /\A\w+:/
```

`$global:total` and `$script:total` then get different placeholders.
Each placeholder keeps its scope as written, such as `$global:PLACEHOLDER_1`, and the mapping gives the name without it, as `total`.

### names_are_defined_by

Rosetta only renames the names defined by the solution, so it needs to know which code defines a name.
In this Ruby, `total` and `price` are both defined by the solution, and `round` isn't:

```ruby
def total(price)
  total = price * 2
  total.round
end
```

`names_are_defined_by` lists the nodes that define names.
It accepts node types, and node types with a field.
List them as they are after `GenerateAST` and `Normalise`.
A language can call `names_are_defined_by` more than once, and each call adds to the list.

#### Node types

A node type on its own defines every name among its direct children.
Ruby's `method_parameters` holds the parameters in `def area(width, height)`, so this defines `width` and `height`:

```ruby
names_are_defined_by :method_parameters
```

#### Node types with a field

A node type with a field defines only the name in that field.
In `total = price * 2`, this defines `total` and not `price`:

```ruby
names_are_defined_by assignment: :left
```

If the field holds several names, it defines each of them.

### imports

A solution that passes its tests has already loaded everything it needs.
So in this Elixir, the `import` makes no difference to a mentor:

```elixir
defmodule Leap do
  import Integer

  def leap_year?(year), do: rem(year, 4) == 0
end
```

`imports` tells Rosetta which code is an import, so it can drop it from every file.
It accepts code patterns.
Elixir uses:

```ruby
imports "alias {{...}}", "import {{...}}", "require {{...}}"
```

Rosetta drops the imports after the language's common stages, and before the representation's own `Normalise`.
Leave out any import that runs code, as Elixir does with `use`, and Go does with `import _ "<package>"`.

### imports_appear_in

In some languages, code that looks like an import can be ordinary code.
In Clojure, `(:require m)` in a function looks up the key `:require` in the map `m`:

```clojure
(ns app
  (:require [clojure.string :as str]))

(defn required? [m] (:require m))
```

Only the first `(:require ...)` is an import, because imports only work at the top of a file and inside a few forms, such as `ns`.
`imports_appear_in` lists those forms.
It accepts code patterns and node types.
Clojure uses:

```ruby
imports_appear_in "(ns {{...}})", "(do {{...}})"
```

Rosetta then drops imports in these steps:

1. It drops every import among the file's top-level code.
2. For each top-level form that matches one of these patterns, it drops every import among the form's children.
3. It does the same inside each of those children that matches one of the patterns, and so on.

Every import elsewhere stays, so `(:require m)` stays in `required?`.
List the forms that keep their body at the top level too, such as Clojure's `do`, Common Lisp's `progn` and Scheme's `begin`.
If a language lists no forms, Rosetta drops imports wherever they are.

## Normalise verbs

A language's `Normalise` stage removes code that makes no difference, and writes code that means the same thing in one form.
Its rules go in `common/normalise.rb`, if the analysis needs them too, or in `representation/normalise.rb`.
Read [common.md](./common.md#commonnormaliserb) for details.

Each rule is a verb followed by code patterns.
Rosetta applies the rules in the order they are listed, and each rule visits every node once.

### drop

Some code never changes how a passing solution works, such as this C++ `#pragma`:

```cpp
#pragma once

int square(int n) { return n * n; }
```

`drop` removes every piece of code that matches one of its patterns.
It accepts code patterns, and `:docstrings` for the docstrings declared in `common/spec.rb`.
C++ uses:

```ruby
drop "#pragma {{...}}"
```

Python uses `drop 'if __name__ == "__main__": {{...}}'`, and Elixir uses `drop :docstrings`.

### drop_calls_to

`drop_calls_to` removes every call to the methods it names.
It accepts method names.
It writes each one as the pattern `name({{...}})`, so it suits languages that write calls that way.
In Ruby, this removes `puts "hi"` and `puts(x, y)`:

```ruby
drop_calls_to :puts
```

No language uses it yet.

### rewrite

In C#, `x == true` means the same as `x`.
`rewrite` turns each piece of code that matches its pattern into the code given in `as:`.
It accepts one code pattern, and another in `as:`.
C# uses:

```ruby
rewrite "{{x}} == true", as: "{{x}}"
```

Each named gap in `as:`, such as `{{x}}`, becomes a copy of the code it matched.
Rosetta rewrites the innermost code first and works outwards.

#### within:

`within:` applies the rule only inside code that matches one of its patterns.
It accepts code patterns.
If a gap appears in both patterns, it must match the same code.
So inside the Ruby class `Counter`, this rule turns `Counter.start` into `start`, and leaves `Math.sqrt` alone:

```ruby
rewrite "{{type}}.{{name}}",
    as: "{{name}}",
    within: "class {{type}}\n{{...}}\nend"
```

No language uses `within:` yet, and this example comes from Rosetta's tests.

### attach_to_next

In Elixir, a `@spec` belongs to the function after it:

```elixir
@spec area(integer) :: integer
def area(x), do: x * x
```

When `Reorder` sorts the functions, the spec has to move with its function.
`attach_to_next` moves each statement that matches one of its patterns into the next statement, as its last child.
It accepts code patterns.
Elixir uses:

```ruby
attach_to_next "@spec {{...}}", "@impl {{...}}",
    past: :docstrings
```

If several matching statements come one after another, they all move into the next statement, in their order.
If no statement comes after them, or the next one can't hold children, they stay where they are.

#### past:

`past:` lets the statements move past any statement that matches one of its patterns, such as the `@doc` between a `@spec` and its function.
It accepts code patterns, and `:docstrings` for the docstrings declared in `common/spec.rb`.

### attach_to_each_following

In Ruby, `private` changes every method after it:

```ruby
class Counter
  def count
    @count
  end

  private
  def reset
    @count = 0
  end
end
```

When `Reorder` sorts the methods, each one has to stay private or public.
`attach_to_each_following` removes each line that matches one of its patterns, and gives a copy of it to every definition after it, up to the next such line or the end of the class.
It accepts code patterns, and the definitions as code patterns in `to:`.
Ruby uses:

```ruby
attach_to_each_following "private", "protected", "public", "module_function",
    to: ["def {{_}}({{...}})\n{{...}}\nend", "attr_reader {{...}}", "attr_writer {{...}}", "attr_accessor {{...}}"]
```

Other code between the definitions gets no copy.
A line has to stand on its own, so the `private` in `private def reset` doesn't count.

### add_braces_to

In Java, `if (x) y();` means the same as `if (x) { y(); }`.
`add_braces_to` puts braces around a body that has none.
It accepts code patterns, with `{{body}}` where the body goes.
Java uses:

```ruby
add_braces_to "if ({{...}}) {{body}}",
              "if ({{...}}) { } else {{body}}",
              "for (;;) {{body}}",
              "for (int {{...}} : {{...}}) {{body}}",
              "while ({{...}}) {{body}}"
```

Rosetta does this in three steps:

1. It writes `{{body}}` as empty braces, as in `if ({{...}}) { }`, and reads the pattern.
   From that it learns the statement's type, the body's field and the type of a braced block.
2. It finds every statement of that type.
3. It wraps the statement's body in a block, if the body isn't a block already.

If a pattern has other empty braces, they must come before `{{body}}`.

#### block:

Some grammars read empty braces as something else, such as Wren's, which reads `{ }` as an empty map.
`block:` gives the type of a braced block, and Rosetta finds the body's field from `{{body}}` in each pattern.
It accepts a node type.
Wren uses:

```ruby
add_braces_to "if ({{...}}) {{body}}",
              "if ({{...}}) { } else {{body}}",
              "while ({{...}}) {{body}}",
              "for ({{...}} in {{...}}) {{body}}",
    block: :block
```

### inside:

Some code patterns only parse in a certain place.
In Python, `a: int` in `def f(a: int)` is a typed parameter, and on its own line it is an annotated variable.
`inside:` gives a pattern the code to parse in, with `{{pattern}}` where the pattern goes.
It accepts a string of code.
Python uses this to drop the types from parameters:

```ruby
rewrite "{{x}}: {{type}}",
    as: "{{x}}",
    inside: "def f({{pattern}}): pass"
```

`drop`, `rewrite`, `attach_to_next`, `attach_to_each_following` and `add_braces_to` all accept `inside:`.
The patterns in `within:` are parsed without it.
Read [code-patterns.md](./code-patterns.md#pattern_contexts) for details.

## Reorder verbs

### sort

In Ruby, the order of a class's methods makes no difference, so these two classes should share a representation:

```ruby
class Counter
  def increment
    @count += 1
  end

  def reset
    @count = 0
  end
end
```

```ruby
class Counter
  def reset
    @count = 0
  end

  def increment
    @count += 1
  end
end
```

`sort` sorts the children of every node of the types it names.
It accepts node types.
It goes in `representation/reorder.rb`, and Ruby uses:

```ruby
sort :class_body, :module_body
sort :hash
```

Rosetta sorts in these steps:

1. It joins the solution's files into one tree.
2. It sorts the innermost nodes first, so a node's order never depends on an order that changes later.
3. It sorts each node's children by their code, with every renamed name left blank, so the order doesn't depend on the names.
   Children with the same code keep their order.

List only nodes that hold definitions or entries, such as a class's body or a hash.
A block of statements runs in order, so never list one.
If the grammar gives a class's body the same type as a block of statements, give it a type of its own in `GenerateAST` first.

## Golden data

The golden data tests in [`test/golden/`](../test/golden/) run over about 20,000 real published solutions.
They check that every solution keeps its representation, and that the solutions stay in the same groups as on production, apart from the differences listed for each track.
Each solution that has a representation of its own on production also has a near-miss variant, a copy with one small change to its code, and the tests check that the two get different representations.
After a deliberate change, regenerate them with `./bin/regenerate-golden`.
Read [`test/golden/README.md`](../test/golden/README.md) for details.

## Common mistakes

- If a node type that defines a name is missing from `names_are_defined_by`, Rosetta won't rename that name.
  Two solutions that differ only in that name will then get different representations.
  Check that every kind of definition in the language is listed.
- Never list a block of statements in `sort`.
  Statements run in order, so sorting them changes what the program does.
- If a pattern doesn't match, check the tree's shape with `./bin/inspect <track> <file>`.
  Read [code-patterns.md](./code-patterns.md) for details.
