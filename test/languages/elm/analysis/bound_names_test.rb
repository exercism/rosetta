require_relative "analysis_helper"

class ElmBoundNamesTest < Minitest::Test
  include ElmAnalysis

  def test_declarations_and_their_arguments
    assert_equal %w[diff a b size],
      Elm::Analysis::BoundNames.(prepare("module M exposing (..)\n\ndiff a b =\n    a\n\nsize =\n    1\n"))
  end

  def test_lets_lambdas_and_cases
    assert_equal %w[f x y max z q pair],
      names("let\n    max = 1\nin\n(\\z -> z) (case x of\n    ( q, _ ) as pair -> q)")
  end

  def test_record_patterns
    assert_equal %w[f x y size], names("let\n    { size } = x\nin\nsize")
  end

  def test_uses_and_fields
    assert_equal %w[f x y], names("Set.diff x y |> .max |> max x.min")
  end

  private
  def names(body) = Elm::Analysis::BoundNames.(prepare(wrap(body)))
end
