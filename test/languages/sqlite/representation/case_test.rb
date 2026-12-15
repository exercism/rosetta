require "test_helper"

class SqliteRepresentationCaseTest < RosettaTest
  track "sqlite"

  def test_ignores_case_of_blobs
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT X'FF';
    SOLUTION
      SELECT x'ff';
    SAME
  end

  def test_ignores_case_of_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      select name from people where age > 1;
    SOLUTION
      SELECT name FROM people WHERE age > 1;
    SAME
  end

  def test_ignores_case_of_null_and_booleans
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT NULL, TRUE;
    SOLUTION
      SELECT null, true;
    SAME
  end

  def test_keeps_case_forms_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT CASE age WHEN 1 THEN 'one' END FROM people;
    SOLUTION
      SELECT CASE WHEN age THEN 1 ELSE 'one' END FROM people;
    DIFFERENT
  end
end
