require "test_helper"

class DyalogAplRepresentationStringsTest < RosettaTest
  track "dyalog-apl"

  def test_keeps_quotes_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      label←'it''s'
    SOLUTION
      label←'its'
    DIFFERENT
  end

  def test_keeps_spaces_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      label←'a b'
    SOLUTION
      label←'ab'
    DIFFERENT
  end

  def test_keeps_strings_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      label←'name'
    SOLUTION
      label←name
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting←'One for ',name
    SOLUTION
      greeting←'Two for ',name
    DIFFERENT
  end
end
