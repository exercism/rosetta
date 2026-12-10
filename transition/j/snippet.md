# How Rosetta differs from the original snippet extractor for J

These are the J-specific rules:

- **The snippet leaves out `Note` blocks and a first line starting `#!`**, as it does comments.
- **The snippet keeps an `NB.` inside a string**, because it finds comments with the grammar.

## Global changes

Additionally, there are global changes that apply (see the [transition README](../README.md#snippet) for full details):

- Every comment is removed, wherever it is.
- Tracks without their own rules lose their comments too.
