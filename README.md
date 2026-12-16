# Rosetta

![Tests](https://github.com/exercism/rosetta/workflows/Test/badge.svg)

This is Exercism's Rosetta.
Rosetta reads a student's solution and tells Exercism's website about it.
It aims to cover every language on Exercism, to be fast, and to have rules that people can read and understand.

For each solution, it can give back three things:

- [A snippet](./docs/snippets.md): a student's code with boilerplate removed.
- [A representation](./docs/representations.md): a normalised version of a student's solution.
- [An analysis](./docs/analysis.md): comments for the student on how their solution could be better.

## Snippets

A snippet is the first 15 lines of the solution's main file, after its comments and the imports and other boilerplate at the top are taken out, which hopefully makes it interesting to see at a glance.
[docs/snippets.md](./docs/snippets.md) explains how each language says what to take out.

## Representations

A representation keeps what a mentor would comment on, and takes out what they wouldn't.
Rosetta drops comments and imports, writes code that can be written several ways in one way, and replaces the names the student chose with placeholders.
If two solutions get the same representation, a mentor's feedback on one of them reaches the other too.
[docs/representations.md](./docs/representations.md) explains how each language does this.

## Analysis

The analysis gives the student comments on their solution.
Each exercise with an analysis has a list of checks, and each check can end with a comment.
The checks are written with code patterns: code in the language itself, with placeholders such as `{{name}}`.
Thirteen languages have analyses so far, each in its `analysis/` folder.
[docs/analysis.md](./docs/analysis.md) explains how to write one.

## How it works

Rosetta parses each file with a [tree-sitter][tree-sitter] grammar, and then runs the language's rules on the tree.
The engine handles everything that's the same in every language, and each language only declares what's different, such as what its imports look like.
[docs/how-it-works.md](./docs/how-it-works.md) goes through each step.

Each language has a folder in [`lib/rosetta/languages/`](./lib/rosetta/languages/), such as [`ruby/`](./lib/rosetta/languages/ruby/).
It has a `common/` folder for what every output shares, and a folder for each output: `snippet/`, `representation/` and `analysis/`.
[docs/common.md](./docs/common.md) explains the folder, and [CONTRIBUTING.md](./CONTRIBUTING.md) explains how to add a language.

Each language's folder in [`transition/`](./transition/) says how Rosetta differs from the tools it replaces.

[docs/flow.md](./docs/flow.md) shows what the website sends Rosetta and what it gets back.
[CONTRIBUTING.md](./CONTRIBUTING.md) explains how to set up Rosetta and run its tests.

## Deployment

Rosetta runs as an AWS Lambda function, behind Exercism's internal load balancer.
It needs no settings, credentials or network access.

When a change lands on `main`, [`deploy.yml`](./.github/workflows/deploy.yml) builds the Docker image and checks it.
If the check passes, and no newer commit has landed, it deploys the image.

## Credit and contributing

Rosetta is built and maintained by [Exercism](https://exercism.org).
Its primary maintainer is [Jeremy Walker](https://ihid.info).

To improve snippets, representations or analysis, please open an issue.
Code contributions are welcome too.

[tree-sitter]: https://tree-sitter.github.io/tree-sitter/
