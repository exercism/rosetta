# Making changes

## You need Ruby

Rosetta needs the Ruby version named in [`.ruby-version`](../.ruby-version), plus git and a C compiler.

Use **one** of the following options, depending on your setup (I use ruby-install):

```shell
ruby-install ruby "$(sed 's/^ruby-//' .ruby-version)"
```

```shell
rvm install "$(cat .ruby-version)"
```

Then install the gems (Ruby libraries) from the repo:

```shell
bundle install
```

## Compile the grammar

Rosetta reads code with a tree-sitter grammar for each language.
Compile the grammar for the language you're working on:

```shell
./bin/build-grammars ruby
```

Run it with no language to compile every grammar, which takes much longer.
Raku's and Swift's grammars also need node and the tree-sitter CLI, which you can install with `npm install -g tree-sitter-cli@0.25.10`.
If it's missing, the script stops and tells you this command.

## See your change

### Run a test

To make a change:

1. Add or change a test in the language's test file, such as `test/languages/elixir/snippet/rules_test.rb`.
2. Change the matching file in `lib/`, such as `lib/rosetta/languages/elixir/snippet/spec.rb`.
3. Run the test file:

```shell
bundle exec ruby -Itest test/languages/elixir/snippet/rules_test.rb
```

To run one test in the file, add `-n` and the test's name.
For example:

```shell
bundle exec ruby -Itest test/languages/elixir/snippet/rules_test.rb -n test_removes_moduledoc_false
```

### Check a single snippet

To see the snippet that Rosetta makes from a file of your own, save the code in a file and run:

```shell
./bin/inspect_snippet ruby path/to/file.rb
```

### Check a single representation

To see the representation that Rosetta makes from a file, and which name each placeholder replaced, run:

```shell
./bin/inspect_representation ruby path/to/file.rb
```

### Check a single analysis

An analysis is written for one exercise, so give the exercise's slug as well as the file:

```shell
./bin/inspect_analysis ruby leap path/to/leap.rb
```

This prints each comment that the analysis gives the file, with its type, such as `ruby.leap.std_lib (actionable)`.
A language's analyses are in its `analysis/` folder, such as `lib/rosetta/languages/ruby/analysis/`.
