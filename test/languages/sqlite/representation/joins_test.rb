require "test_helper"

class SqliteRepresentationJoinsTest < RosettaTest
  track "sqlite"

  def test_ignores_inner_in_joins
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT name FROM people INNER JOIN cities ON city = id;
    SOLUTION
      SELECT name FROM people JOIN cities ON city = id;
    SAME
  end

  def test_ignores_outer_in_joins
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT name FROM people LEFT OUTER JOIN cities ON city = id;
    SOLUTION
      SELECT name FROM people LEFT JOIN cities ON city = id;
    SAME
  end

  def test_keeps_left_joins_apart_from_joins
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT name FROM people LEFT JOIN cities ON city = id;
    SOLUTION
      SELECT name FROM people JOIN cities ON city = id;
    DIFFERENT
  end
end
