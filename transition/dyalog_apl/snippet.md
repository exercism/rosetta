# How Rosetta differs from the original snippet extractor for Dyalog APL

Dyalog APL's snippet has no rules of its own, apart from the global ones.
It finds comments with the grammar, so a `⍝` inside a string stays.

## Global changes

Additionally, there are global changes that apply (see the [transition README](../README.md#snippet) for full details):

- Every comment is removed, wherever it is.
- Tracks without their own rules lose their comments too.
