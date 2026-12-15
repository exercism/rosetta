require "test_helper"

class JRepresentationStringsTest < RosettaTest
  track "j"

  def test_drops_noun_define_blocks_that_are_not_assigned
    assert_same_representation <<~SOLUTION, <<~SAME
      noun define
      Adds up the items.
      )
      total =: +/
    SOLUTION
      total =: +/
    SAME
  end

  def test_drops_text_blocks_that_are_not_assigned
    assert_same_representation <<~SOLUTION, <<~SAME
      0 : 0
      Adds up the items.
      )
      total =: +/
    SOLUTION
      total =: +/
    SAME
  end

  def test_ignores_brackets_around_a_string
    assert_same_representation <<~SOLUTION, <<~SAME
      total =: ('you') , y
    SOLUTION
      total =: 'you' , y
    SAME
  end

  def test_ignores_noun_define
    assert_same_representation <<~SOLUTION, <<~SAME
      text =: noun define
      Adds up
      )
    SOLUTION
      text =: 0 : 0
      Adds up
      )
    SAME
  end

  def test_keeps_names_in_a_string_apart_from_boxes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      '`add sub' =: +`-
    SOLUTION
      'add sub' =: +`-
    DIFFERENT
  end

  def test_keeps_quotes_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      label =: 'it''s'
    SOLUTION
      label =: 'its'
    DIFFERENT
  end

  def test_keeps_spaces_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      label =: 'a b'
    SOLUTION
      label =: 'ab'
    DIFFERENT
  end

  def test_keeps_strings_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text =: 'name'
    SOLUTION
      text =: name
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greet =: 'One for ' , y
    SOLUTION
      greet =: 'Two for ' , y
    DIFFERENT
  end

  def test_keeps_text_blocks_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text =: {{)nAdds up}}
    SOLUTION
      text =: 'Adds up'
    DIFFERENT
  end

  def test_keeps_text_blocks_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text =: 0 : 0
      Adds up the items.
      )
    SOLUTION
      text =: 0 : 0
      Subtracts the items.
      )
    DIFFERENT
  end

  def test_keeps_text_blocks_that_are_assigned
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text =: 0 : 0
      Adds up the items.
      )
      total =: +/
    SOLUTION
      total =: +/
    DIFFERENT
  end
end
