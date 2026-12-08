# Suggestions for Objective-C

[`representer.md`](./representer.md) says how Rosetta treats Objective-C differently from the website's basic representation, which the track used before.
These are changes that could improve it.
None of them is made, because a change to Objective-C's own behaviour needs the maintainers to decide it.

## Names

1. **Rename the methods named in `@selector(...)`.** The grammar gives the selector as text, so `@selector(isLeapYear)` keeps its name although the solution defines `isLeapYear`.
2. **Rename the setter of each property.** A property called `year` gives the class a setter called `setYear:`, and Rosetta keeps the name of a call to it.

## Syntactic sugar that stays apart today

3. **Write a property's dot syntax and its message the same way.** `self.year` and `[self year]` call the same method, and `self.year = y` and `[self setYear:y]` do too.
4. **Treat the suggestions for C as suggestions for Objective-C too.** [C's suggestions](../c/suggestions.md), such as braces around the body of an `if`, apply to the C code in Objective-C solutions.

## Code that makes no difference

5. **Drop `NS_ASSUME_NONNULL_BEGIN` and `NS_ASSUME_NONNULL_END`.** They only change which pointers the compiler warns about, so a solution behaves the same with or without them.

## Sorting

Objective-C has no Reorder stage:

6. **Sort the methods in an `@interface` and an `@implementation`.** The order of the methods makes no difference to what the code does.
