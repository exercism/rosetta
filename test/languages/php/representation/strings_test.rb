require "test_helper"

class PHPRepresentationStringsTest < RosettaTest
  track "php"

  def test_ignores_an_empty_heredoc
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = <<<EOT
      EOT;
    SOLUTION
      <?php
      $text = '';
    SAME
  end

  def test_ignores_braces_around_variables_in_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = "Hello {$name} ${name}";
    SOLUTION
      <?php
      $text = "Hello $name $name";
    SAME
  end

  def test_ignores_brackets_in_a_concatenation
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = $left . ($middle . $right);
    SOLUTION
      <?php
      $text = ($left . $middle) . $right;
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~SOLUTION, <<~'SAME'
      <?php
      $text = "it's";
    SOLUTION
      <?php
      $text = 'it\'s';
    SAME
  end

  def test_ignores_escapes_in_heredocs
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      <?php
      $text = <<<EOT
      Test "\x41"
      EOT;
    SOLUTION
      <?php
      $text = "Test \"A\"";
    SAME
  end

  def test_ignores_escapes_of_control_characters
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      <?php
      $text = "\n\r\t\v\e\f";
    SOLUTION
      <?php
      $text = "\x0a\x0d\x09\x0b\x1b\x0c";
    SAME
  end

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      <?php
      $text = "\x41\101\u{41}";
    SOLUTION
      <?php
      $text = "AAA";
    SAME
  end

  def test_ignores_escapes_that_stand_for_nothing
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      <?php
      $text = "\q";
    SOLUTION
      <?php
      $text = '\q';
    SAME
  end

  def test_ignores_heredoc_indentation
    assert_same_representation <<~SOLUTION, <<~'SAME'
      <?php
      $text = <<<EOT
          One
            Two
          EOT;
    SOLUTION
      <?php
      $text = "One\n  Two";
    SAME
  end

  def test_ignores_heredocs
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = <<<EOT
      Hello
      EOT;
    SOLUTION
      <?php
      $text = "Hello";
    SAME
  end

  def test_ignores_nowdocs
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = <<<'EOT'
      Hello
      EOT;
    SOLUTION
      <?php
      $text = 'Hello';
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $greeting = "Hello";
    SOLUTION
      <?php
      $greeting = 'Hello';
    SAME
  end

  def test_joins_a_string_after_a_string_with_a_variable
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = "{$name}, " . 'hi';
    SOLUTION
      <?php
      $text = $name . ', hi';
    SAME
  end

  def test_joins_a_string_before_a_string_with_a_variable
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = 'Hi ' . "{$name}!";
    SOLUTION
      <?php
      $text = 'Hi ' . $name . '!';
    SAME
  end

  def test_joins_strings_around_two_strings_with_variables
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = "{$name}, " . "hi {$name}";
    SOLUTION
      <?php
      $text = $name . ', hi ' . $name;
    SAME
  end

  def test_joins_strings_in_a_concatenation
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = 'one' . 'two' . 'three';
    SOLUTION
      <?php
      $text = 'onetwothree';
    SAME
  end

  def test_joins_strings_in_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = ('one' . 'two') . ('three' . 'four');
    SOLUTION
      <?php
      $text = 'onetwothreefour';
    SAME
  end

  def test_keeps_addition_apart_from_concatenation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $text = $left . ($middle . $right);
    SOLUTION
      <?php
      $text = $left . ($middle + $right);
    DIFFERENT
  end

  def test_keeps_byte_escapes_apart_from_characters
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      <?php
      $text = "\xFF";
    SOLUTION
      <?php
      $text = "\u{FF}";
    DIFFERENT
  end

  def test_keeps_byte_escapes_apart_from_each_other
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      <?php
      $text = "\xFF";
    SOLUTION
      <?php
      $text = "\377";
    DIFFERENT
  end

  def test_keeps_escapes_in_single_quotes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      <?php
      $text = 'a\nb';
    SOLUTION
      <?php
      $text = "a\nb";
    DIFFERENT
  end

  def test_keeps_line_breaks_in_heredocs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $text = <<<EOT
      One
      Two
      EOT;
    SOLUTION
      <?php
      $text = 'OneTwo';
    DIFFERENT
  end

  def test_keeps_strings_that_hold_a_function_name
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      function greet() {}
      $name = 'greet';
      $name();
    SOLUTION
      <?php
      function greet() {}
      $name = 'hello';
      $name();
    DIFFERENT
  end

  def test_keeps_the_order_of_a_concatenation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $text = $left . $right;
    SOLUTION
      <?php
      $text = $right . $left;
    DIFFERENT
  end

  def test_treats_expressions_in_strings_as_concatenations
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = "Hello {$person->name}";
    SOLUTION
      <?php
      $text = 'Hello ' . $person->name;
    SAME
  end

  def test_treats_heredocs_with_variables_as_concatenations
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = <<<EOT
      Hello $name
      EOT;
    SOLUTION
      <?php
      $text = 'Hello ' . $name;
    SAME
  end

  def test_treats_strings_with_only_a_variable_as_the_variable
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = "$name";
    SOLUTION
      <?php
      $text = $name;
    SAME
  end

  def test_treats_strings_with_variables_as_concatenations
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $text = "Hello $name!";
    SOLUTION
      <?php
      $text = 'Hello ' . $name . '!';
    SAME
  end
end
