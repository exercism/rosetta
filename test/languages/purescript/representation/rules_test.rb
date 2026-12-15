require "test_helper"

class PureScriptRepresentationRulesTest < RosettaTest
  track "purescript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      add left right = (left +
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      -- Adds two numbers
      add left right = {- the sum -} left + right
    SOLUTION
      add left right = left + right
    SAME
  end

  def test_ignores_layout_of_do_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      main = do
        log "a"
        log "b"
    SOLUTION
      main =
        do
          log "a"
          log "b"
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      sign count
        | count > 0 = 1
        | otherwise = 0
    SOLUTION
      sign count | count > 0 = 1 | otherwise = 0
    SAME
  end

  def test_keeps_ado_apart_from_do
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = do
        value <- load
        pure value
    SOLUTION
      total = ado
        value <- load
        in value
    DIFFERENT
  end

  def test_keeps_booleans_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check = case result of
        Just true -> 1
        _ -> 0
    SOLUTION
      check = case result of
        Just false -> 1
        _ -> 0
    DIFFERENT
  end

  def test_keeps_derive_newtype_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      derive newtype instance showName :: Show Name
    SOLUTION
      derive instance showName :: Show Name
    DIFFERENT
  end

  def test_keeps_guards_apart_from_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      sign count
        | count > 0 = 1
        | otherwise = 0
    SOLUTION
      sign count = if count > 0 then 1 else 0
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total left right = left + right
    SOLUTION
      total left right = left - right
    DIFFERENT
  end
end
