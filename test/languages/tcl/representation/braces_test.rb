require "test_helper"

class TclRepresentationBracesTest < RosettaTest
  track "tcl"

  def test_ignores_braces_around_dollars
    assert_same_representation <<~SOLUTION, <<~'SAME'
      set price {$5}
    SOLUTION
      set price "\$5"
    SAME
  end

  def test_ignores_braces_around_one_loop_variable
    assert_same_representation <<~SOLUTION, <<~SAME
      foreach item $items {
          puts $item
      }
    SOLUTION
      foreach {item} $items {
          puts $item
      }
    SAME
  end

  def test_ignores_braces_around_one_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      proc greet name {
          return $name
      }
    SOLUTION
      proc greet {name} {
          return $name
      }
    SAME
  end

  def test_ignores_braces_around_variable_names
    assert_same_representation <<~SOLUTION, <<~SAME
      puts ${name}
    SOLUTION
      puts $name
    SAME
  end

  def test_ignores_braces_around_words_with_spaces
    assert_same_representation <<~SOLUTION, <<~SAME
      set name {Hello world}
    SOLUTION
      set name "Hello world"
    SAME
  end

  def test_ignores_braces_around_words
    assert_same_representation <<~SOLUTION, <<~SAME
      set name {abc}
    SOLUTION
      set name abc
    SAME
  end

  def test_ignores_empty_braces_and_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      return {}
    SOLUTION
      return ""
    SAME
  end

  def test_ignores_extra_braces_around_one_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      proc greet {{name}} {
          return $name
      }
    SOLUTION
      proc greet {name} {
          return $name
      }
    SAME
  end

  def test_ignores_the_braces_of_a_namespace_name
    assert_same_representation <<~SOLUTION, <<~SAME
      puts $a::b
    SOLUTION
      puts ${a::b}
    SAME
  end

  def test_keeps_spaces_in_braces
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set text {a  b}
    SOLUTION
      set text {a b}
    DIFFERENT
  end
end
