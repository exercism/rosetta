require "test_helper"

class SqliteRepresentationRulesTest < RosettaTest
  track "sqlite"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      SELECT FROM WHERE;
    SOLUTION
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* Counts the people */
      SELECT /* the total */ count(*) FROM people;
    SOLUTION
      SELECT count(*) FROM people;
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      -- Counts the people
      SELECT count(*) FROM people; -- the total
    SOLUTION
      SELECT count(*) FROM people;
    SAME
  end

  def test_ignores_angle_brackets_for_not_equals
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT name FROM people WHERE age <> 1;
    SOLUTION
      SELECT name FROM people WHERE age != 1;
    SAME
  end

  def test_ignores_as_before_aliases
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT name AS n FROM people;
    SOLUTION
      SELECT name n FROM people;
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT (age + 1) FROM people;
    SOLUTION
      SELECT age + 1 FROM people;
    SAME
  end

  def test_ignores_double_equals
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT name FROM people WHERE age == 1;
    SOLUTION
      SELECT name FROM people WHERE age = 1;
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      UPDATE people
      SET age = round(1, 2)
      WHERE name = 'Alice';
    SOLUTION
      UPDATE people SET age = round(1,2) WHERE name = 'Alice'
    SAME
  end

  def test_ignores_recursive_in_with
    assert_same_representation <<~SOLUTION, <<~SAME
      WITH RECURSIVE words(word) AS (SELECT 1) SELECT word FROM words;
    SOLUTION
      WITH words(word) AS (SELECT 1) SELECT word FROM words;
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT 1;
      SELECT 2;
    SOLUTION
      SELECT 1; SELECT 2
    SAME
  end

  def test_ignores_temporary_in_create
    assert_same_representation <<~SOLUTION, <<~SAME
      CREATE TEMPORARY TABLE results (total INT);
    SOLUTION
      CREATE TEMP TABLE results (total INT);
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT 1;
    SOLUTION
      SELECT 1
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT (age + 1) * 2 FROM people;
    SOLUTION
      SELECT age + 1 * 2 FROM people;
    DIFFERENT
  end

  def test_keeps_descending_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT name FROM people ORDER BY name DESC;
    SOLUTION
      SELECT name FROM people ORDER BY name;
    DIFFERENT
  end

  def test_keeps_distinct
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT DISTINCT name FROM people;
    SOLUTION
      SELECT name FROM people;
    DIFFERENT
  end

  def test_keeps_equals_apart_from_not_equals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT name FROM people WHERE age != 1;
    SOLUTION
      SELECT name FROM people WHERE age = 1;
    DIFFERENT
  end

  def test_keeps_if_not_exists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      CREATE TABLE IF NOT EXISTS results (total INT);
    SOLUTION
      CREATE TABLE results (total INT);
    DIFFERENT
  end

  def test_keeps_in_lists_apart_from_equals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT name FROM people WHERE age IN (1);
    SOLUTION
      SELECT name FROM people WHERE age = 1;
    DIFFERENT
  end

  def test_keeps_integer_primary_keys_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      CREATE TABLE results (total INTEGER PRIMARY KEY);
    SOLUTION
      CREATE TABLE results (total INT PRIMARY KEY);
    DIFFERENT
  end

  def test_keeps_is_not_null_apart_from_is_null
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT name FROM people WHERE age IS NOT NULL;
    SOLUTION
      SELECT name FROM people WHERE age IS NULL;
    DIFFERENT
  end

  def test_keeps_not_in_apart_from_in
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT name FROM people WHERE age NOT IN (1, 2);
    SOLUTION
      SELECT name FROM people WHERE age IN (1, 2);
    DIFFERENT
  end

  def test_keeps_trigger_events_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      CREATE TRIGGER check_total AFTER INSERT ON results BEGIN DELETE FROM results; END;
    SOLUTION
      CREATE TRIGGER check_total AFTER UPDATE ON results BEGIN DELETE FROM results; END;
    DIFFERENT
  end

  def test_keeps_true_apart_from_1
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT TRUE;
    SOLUTION
      SELECT 1;
    DIFFERENT
  end

  def test_keeps_union_all_apart_from_union
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT name FROM people UNION ALL SELECT name FROM cities;
    SOLUTION
      SELECT name FROM people UNION SELECT name FROM cities;
    DIFFERENT
  end
end
