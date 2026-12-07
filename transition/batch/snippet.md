# How Rosetta differs from the original snippet extractor for Batch

Batch's snippet has no rules of its own, apart from the global ones.
It finds comments with the grammar, which knows both `rem` and `::` comments.

## Global changes

Additionally, there are global changes that apply (see the [transition README](../README.md#snippet) for full details):

- Every comment is removed, wherever it is.
- Tracks without their own rules lose their comments too.
