require "test_helper"

class SqliteSnippetRulesTest < RosettaTest
  track "sqlite"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      SELECT 1;



      SELECT 2;
    SOLUTION
      SELECT 1;

      SELECT 2;
    SNIPPET
  end

  def test_keeps_block_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      SELECT '/* not a comment */' AS note;
    SOLUTION
      SELECT '/* not a comment */' AS note;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      SELECT 'a--b' AS code;
    SOLUTION
      SELECT 'a--b' AS code;
    SNIPPET
  end

  def test_keeps_dashes_in_dot_commands
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .import --csv data.csv results
      SELECT count(*) FROM results;
    SOLUTION
      .import --csv data.csv results
      SELECT count(*) FROM results;
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Counts the people */
      SELECT count(*) FROM people;
    SOLUTION
      SELECT count(*) FROM people;
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      SELECT count(*) FROM people; -- the total
    SOLUTION
      SELECT count(*) FROM people;
    SNIPPET
  end

  def test_removes_comments_in_the_middle_of_a_line
    assert_snippet <<~SOLUTION, <<~SNIPPET
      SELECT /* the total */ count(*) FROM people;
    SOLUTION
      SELECT  count(*) FROM people;
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Counts the people
      SELECT count(*) FROM people;
    SOLUTION
      SELECT count(*) FROM people;
    SNIPPET
  end

  def test_removes_multi_line_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /*
       * Counts the people.
       */
      SELECT count(*) FROM people;
    SOLUTION
      SELECT count(*) FROM people;
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      SELECT 1;


    SOLUTION
      SELECT 1;
    SNIPPET
  end

  def test_removes_comments_and_collapses_blank_lines_in_a_two_fer
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /*
       * Two-fer
       */
      -- Fills in the response
      UPDATE twofer
      SET response = 'One for ' || coalesce(input, 'you') || ', one for me.'; -- the text



      SELECT response FROM twofer; -- '--' stays in the string
    SOLUTION
      UPDATE twofer
      SET response = 'One for ' || coalesce(input, 'you') || ', one for me.';

      SELECT response FROM twofer;
    SNIPPET
  end

  def test_trims_blank_lines_and_keeps_dashes_in_a_dot_command
    assert_snippet <<~SOLUTION, <<~SNIPPET


      -- Loads the people
      .import --csv people.csv people

      /* Counts them */
      SELECT count(*) AS total, '/* x */' AS note
      FROM people; -- the total


    SOLUTION
      .import --csv people.csv people

      SELECT count(*) AS total, '/* x */' AS note
      FROM people;
    SNIPPET
  end

  def test_removes_comments_inside_a_with_clause
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Names above the average
      WITH average AS (
        -- The mean age
        SELECT avg(age) AS age FROM people
      )
      SELECT name FROM people, average
      WHERE people.age > average.age; -- keep the older ones
    SOLUTION
      WITH average AS (
        SELECT avg(age) AS age FROM people
      )
      SELECT name FROM people, average
      WHERE people.age > average.age;
    SNIPPET
  end
end
