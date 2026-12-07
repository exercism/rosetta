# How Rosetta differs from the original snippet extractor for Lean

These are the Lean-specific changes:

- **The snippet keeps `open` and `end` lines below the top of the file.** It skips the `import`, `open` and `namespace` lines at the top of the file and the `end` lines at the bottom, and keeps the rest. The original snippet extractor removed every line that started with `open` or `end`, wherever it was. For example, the snippet for this file used to leave out `end Helpers` and `open Nat in`, and now shows both:
  ```lean
  namespace Leap

  section Helpers
  def twice (n : Nat) : Nat := n * 2
  end Helpers

  open Nat in
  def leapYear (year : Nat) : Bool := year % 4 == 0

  end Leap
  ```

## Global changes

Additionally, there are global changes that apply (see the [transition README](../README.md#snippet) for full details):

- Every comment is removed, wherever it is.
- Tracks without their own rules lose their comments too.
