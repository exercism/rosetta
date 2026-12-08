# How Rosetta differs from the original snippet extractor for Dyalog APL

These are the Dyalog APL-specific rules:

- **The snippet of a namespace file shows the code inside the namespace.** It leaves out the `:Namespace` line and the `:EndNamespace` line, and removes the indentation of the code between them. For example, the snippet for this file shows only `Latest←{⊃⌽⍵}`:
  ```apl
  :Namespace HighScores
      Latest←{⊃⌽⍵}
  :EndNamespace
  ```
- **The snippet keeps a `⍝` inside a string**, because it finds comments with the grammar.

## Global changes

Additionally, there are global changes that apply (see the [transition README](../README.md#snippet) for full details):

- Every comment is removed, wherever it is.
- Tracks without their own rules lose their comments too.
