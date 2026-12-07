# How Rosetta differs from the original Elm analyzer

Rosetta analyses the 24 exercises that the original analyzer covered with rules that a passing solution can trigger, with the same comment keys and types.

## Every exercise

### Changes

Students no longer get these comments:

- The comments from the elm-review packages that the original analyzer ran on every exercise: `elm.common.no_unused.variables`, `elm.common.no_unused.parameters`, `elm.common.no_unused.patterns`, `elm.common.no_unused.custom_type_constructors`, `elm.common.no_unused.custom_type_constructor_args`, `elm.common.simplify`, `elm.common.no_debug` and `elm.common.camelCase`. For example, a function with a `let` that binds a name it never uses used to get `elm.common.no_unused.variables`, and now gets no comment. Students can run elm-review themselves.
- `elm.feedback_request`, which asked for feedback on the other comments. The original analyzer added it to every analysis with an essential or actionable comment. For example, a blorkemon-cards `maxPower` written with `if` used to get `elm.blorkemon-cards.use_max` and `elm.feedback_request`, and now gets only `elm.blorkemon-cards.use_max`. We'll use consistent rules in the website for nudges like this.

## Gotta-snatch-em-all

### Changes

An essential comment now ends the analysis, so a solution gets at most one essential comment. The original analyzer gave all of them. For example, a solution with neither `Set.diff` in `extraCards` nor `Set.union` in `totalCards` used to get `elm.gotta-snatch-em-all.use_diff` and `elm.gotta-snatch-em-all.use_union`, and now gets only `elm.gotta-snatch-em-all.use_diff`. Some analyzers already worked this way, and it's how essential comments were meant to work.

## Treasure-factory

### Changes

Students no longer get the comments that compared the solution's signatures with one exact signature: `elm.treasure-factory.do_not_change_given_signatures`, `elm.treasure-factory.incorrect_secureChest_signature` and `elm.treasure-factory.incorrect_uniqueTreasures_signature`. For example, `secureChest : Chest t c -> Maybe (Chest t { c | securePassword : () })` used to get `elm.treasure-factory.incorrect_secureChest_signature`, because its type variables aren't called `treasure` and `conditions`. Now it gets no comment. These comments flagged correct solutions written another way.

## Global changes

Additionally, there are several global changes that apply (see the [transition README](../README.md#analyzer) for full details):

- Comments that only fire on failing code are removed.
- Exemplar celebrations are removed. The website will do these for every track.
- A solution can get several comments. An essential comment ends the analysis.
- Every comment has a type.
- Only the main file is analysed, and a file that doesn't parse gets `parse_error`.
