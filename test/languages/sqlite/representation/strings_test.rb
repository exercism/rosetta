require "test_helper"

class SqliteRepresentationStringsTest < RosettaTest
  track "sqlite"

  def test_keeps_double_quoted_text_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT "it's";
    SOLUTION
      SELECT 'it''s';
    DIFFERENT
  end

  def test_keeps_double_quoted_text_in_values
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      INSERT INTO people VALUES ("alice");
    SOLUTION
      INSERT INTO people VALUES ('alice');
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT 'one';
    SOLUTION
      SELECT 'two';
    DIFFERENT
  end

  def test_treats_doubled_quotes_as_one_quote
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      SELECT 'it''s';
    SOLUTION
      (program
        (statement
          (select
            (select_expression
              (term "it's")))))
    REPRESENTATION
  end
end
