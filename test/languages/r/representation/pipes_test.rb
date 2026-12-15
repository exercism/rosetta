require "test_helper"

class RRepresentationPipesTest < RosettaTest
  track "r"

  def test_keeps_magrittr_pipes_apart_from_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total <- items %>% sum(1)
    SOLUTION
      total <- sum(items, 1)
    DIFFERENT
  end

  def test_puts_piped_values_in_the_placeholder
    assert_same_representation <<~SOLUTION, <<~SAME
      total <- items |> paste(sep = "", collapse = _)
    SOLUTION
      total <- paste(sep = "", collapse = items)
    SAME
  end

  def test_treats_chained_pipes_as_nested_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      total <- items |> sort() |> head()
    SOLUTION
      total <- head(sort(items))
    SAME
  end

  def test_treats_pipes_as_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      total <- items |> sum(1)
    SOLUTION
      total <- sum(items, 1)
    SAME
  end
end
