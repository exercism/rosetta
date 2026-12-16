# How Rosetta differs from the original GDScript analyzer

The original analyzer ran gdlint on each solution file, and passed on each problem it found as a `gdscript.gdlint.finding` comment.
Students can run gdlint themselves, so Rosetta no longer passes its findings on, and has no GDScript analysis yet.

The original analyzer also had two checks of its own, which Rosetta doesn't have yet.
Both suggest returning the condition itself, as `return CONDITION`, in place of an `if` that returns `true` or `false`:

- `gdscript.simplifiable_if.if_else` (actionable), for `if CONDITION: return true` followed by `else: return false`.
- `gdscript.simplifiable_if.if_return` (actionable), for `if CONDITION: return true` followed by `return false`.

A GDScript analysis in Rosetta should bring these two checks across.

For example, `func Foo():` used to get `gdscript.gdlint.finding` with the description `Function name "Foo" is not valid`, and this function used to get two of them (`Unnecessary "elif" after "return"` and `Unnecessary "else" after "return"`). Now neither gets a comment:

```gdscript
func foo(a):
	if a == 1:
		return "One"
	elif a == 2:
		return "Two"
	else:
		return "Three"
```

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#analyzer) for full details):

- Linter output is removed.
- A track with no analysis gets the error `not_supported`, which GDScript now does.
