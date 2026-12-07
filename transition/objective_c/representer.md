# How Rosetta differs from the original Objective-C representer

Objective-C had no representer of its own, so it used Basic, the token-based representation.
Objective-C is C with classes and messages, so Rosetta treats the code that the two share as it treats C (see [C's changes](../c/representer.md)).
These are the Objective-C-specific changes from Basic:

- **The names defined by the solution no longer matter.** These are its classes, categories, protocols, the parts of its methods' names, method parameters, properties, instance variables and the names given by `@synthesize`, as well as everything C defines (functions, variables, types, fields, enumerators, macros and labels). A name not defined by the solution, such as `uppercaseString` or `NSObject`, keeps its name. For example, `- (BOOL)isLeapYear:(NSInteger)year` with `return year % 4 == 0;`, and `- (BOOL)check:(NSInteger)y` with `return y % 4 == 0;`, used to get different representations, and now generate the same representation.
- **A property and the instance variable behind it are renamed together.** A property called `year` stores its value in an instance variable called `_year`, so Rosetta gives `_year` the same placeholder as `year`, written with its `_`. For example, `@property int year;` with `return _year;`, and `@property int value;` with `return _value;`, now generate the same representation. Any other name that starts with `_` is renamed the same way, if the solution defines it or the name without the `_`.
- **Line breaks and indentation no longer matter.** For example, `- (int)f { return 1; }` on one line and the same method on three lines now generate the same representation.
- **`#import` and `@import` lines make no difference.** Rosetta drops them, as it drops C's `#include`. For example, `#import "Leap.h"` followed by `@implementation Leap` and `@implementation Leap` on its own now generate the same representation.
- **Foundation's enum macros define names like any other enum.** `typedef NS_ENUM(NSInteger, Kind) { KindA, KindB };` renames `Kind`, `KindA` and `KindB`. `NS_OPTIONS` and `NS_CLOSED_ENUM` work the same way. Each macro stays apart from the others and from a plain `enum`, and `NS_ASSUME_NONNULL_BEGIN` and `NS_ASSUME_NONNULL_END` stay in the representation.
- **Every Objective-C solution will get a new representation**, because Objective-C's version goes from Basic's 5 to 7.

A method's name in `@selector(...)` stays as it is written, so `@selector(isLeapYear)` keeps `isLeapYear` even if the solution defines it.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#representer) for full details):

- We strip comments and imports.
- We normalise names, quote style, number syntax and grouping brackets.
- The names and order of files don't matter.
- A solution that doesn't parse gets a representation from Basic.

## Syntactic sugar that generates the same representation

The Objective-C compiler reads each of these pairs as the same program, so Rosetta gives them one representation.
Basic kept each of them as it was written.

- Everything listed for C in [C's changes](../c/representer.md#syntactic-sugar-that-generates-the-same-representation), such as `0x1F` → `31` and `"a" "b"` → `"ab"`.
- An escape in an Objective-C string and the character it stands for: `@"a\x41"` → `@"aA"`.
- Objective-C strings written next to each other and the joined string: `@"a" @"b"` → `@"ab"`, and `@"a" "b"` → `@"ab"`.
- Brackets that only group around a boxed expression: `@(2)` → `@2`.
