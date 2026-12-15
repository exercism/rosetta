require "test_helper"

class SqliteRepresentationNamesTest < RosettaTest
  track "sqlite"

  def test_ignores_backticks_around_names
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT `name` FROM people;
    SOLUTION
      SELECT name FROM people;
    SAME
  end

  def test_ignores_case_of_defined_names
    assert_same_representation <<~SOLUTION, <<~SAME
      WITH Words AS (SELECT 1) SELECT * FROM words;
    SOLUTION
      WITH words AS (SELECT 1) SELECT * FROM words;
    SAME
  end

  def test_ignores_case_of_names
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT Upper(Name) FROM People;
    SOLUTION
      SELECT upper(name) FROM people;
    SAME
  end

  def test_keeps_case_of_double_quoted_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT "Name" FROM people;
    SOLUTION
      SELECT "name" FROM people;
    DIFFERENT
  end

  def test_keeps_double_quoted_names_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT "name" FROM people;
    SOLUTION
      SELECT name FROM people;
    DIFFERENT
  end

  def test_keeps_double_quoted_names_in_updates
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      UPDATE "people" SET age = 1;
    SOLUTION
      UPDATE people SET age = 1;
    DIFFERENT
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        SELECT upper(name) FROM people;
      SOLUTION
      placeholders: %w[],
      unchanged: %w[upper name people]
    )
  end

  def test_keeps_names_of_the_exercise
    assert_names(
      <<~SOLUTION,
        UPDATE twofer SET response = 'One for ' || coalesce(input, 'you') || ', one for me.';
      SOLUTION
      placeholders: %w[],
      unchanged: %w[twofer response input]
    )
  end

  def test_renames_aliases_in_joins
    assert_names(
      <<~SOLUTION,
        SELECT p.name FROM people AS p JOIN cities AS c ON p.city = c.id;
      SOLUTION
      placeholders: %w[p c],
      unchanged: %w[people cities]
    )
  end

  def test_renames_column_aliases
    assert_names(
      <<~SOLUTION,
        SELECT count(*) AS total FROM people;
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[count]
    )
  end

  def test_renames_columns
    assert_names(
      <<~SOLUTION,
        CREATE TABLE results (total INT);
        SELECT total FROM results;
      SOLUTION
      placeholders: %w[results total],
      unchanged: %w[]
    )
  end

  def test_renames_columns_of_common_table_expressions
    assert_names(
      <<~SOLUTION,
        WITH words(word) AS (SELECT 1) SELECT word FROM words;
      SOLUTION
      placeholders: %w[words word],
      unchanged: %w[]
    )
  end

  def test_renames_common_table_expressions
    assert_names(
      <<~SOLUTION,
        WITH words AS (SELECT 1) SELECT * FROM words;
      SOLUTION
      placeholders: %w[words],
      unchanged: %w[]
    )
  end

  def test_renames_cross_join_aliases
    assert_names(
      <<~SOLUTION,
        SELECT w.value FROM people CROSS JOIN json_each(people.tags) AS w;
      SOLUTION
      placeholders: %w[w],
      unchanged: %w[json_each value]
    )
  end

  def test_renames_indexes
    assert_names(
      <<~SOLUTION,
        CREATE INDEX by_total ON results (total);
      SOLUTION
      placeholders: %w[by_total],
      unchanged: %w[results total]
    )
  end

  def test_renames_lateral_cross_join_aliases
    assert_names(
      <<~SOLUTION,
        SELECT w.value FROM people CROSS JOIN LATERAL json_each(people.tags) AS w;
      SOLUTION
      placeholders: %w[w],
      unchanged: %w[json_each value]
    )
  end

  def test_renames_lateral_join_aliases
    assert_names(
      <<~SOLUTION,
        SELECT w.value FROM people JOIN LATERAL json_each(people.tags) AS w ON true;
      SOLUTION
      placeholders: %w[w],
      unchanged: %w[json_each value]
    )
  end

  def test_renames_table_aliases
    assert_names(
      <<~SOLUTION,
        SELECT p.name FROM people AS p;
      SOLUTION
      placeholders: %w[p],
      unchanged: %w[people name]
    )
  end

  def test_renames_tables
    assert_names(
      <<~SOLUTION,
        CREATE TABLE results (total INT);
        SELECT total FROM results;
      SOLUTION
      placeholders: %w[results total],
      unchanged: %w[]
    )
  end

  def test_renames_triggers
    assert_names(
      <<~SOLUTION,
        CREATE TRIGGER check_total AFTER INSERT ON results BEGIN DELETE FROM results; END;
      SOLUTION
      placeholders: %w[check_total],
      unchanged: %w[results]
    )
  end

  def test_renames_views
    assert_names(
      <<~SOLUTION,
        CREATE VIEW totals AS SELECT 1;
        SELECT * FROM totals;
      SOLUTION
      placeholders: %w[totals],
      unchanged: %w[]
    )
  end
end
