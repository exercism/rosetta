require "test_helper"

class PHPRepresentationCaseTest < RosettaTest
  track "php"

  def test_ignores_ascii_case_in_names_with_greek_letters
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      function AΛΕΙΤΟΥΡΓΙΑ() {}
      aΛΕΙΤΟΥΡΓΙΑ();
    SOLUTION
      <?php
      function AΛΕΙΤΟΥΡΓΙΑ() {}
      AΛΕΙΤΟΥΡΓΙΑ();
    SAME
  end

  def test_ignores_case_of_casts
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $count = (INT) $value;
    SOLUTION
      <?php
      $count = (int) $value;
    SAME
  end

  def test_ignores_case_of_class_names
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      class Counter {}
      $counter = new COUNTER();
    SOLUTION
      <?php
      class Counter {}
      $counter = new Counter();
    SAME
  end

  def test_ignores_case_of_function_names
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      function Greet() {}
      GREET();
      greet();
    SOLUTION
      <?php
      function Greet() {}
      Greet();
      Greet();
    SAME
  end

  def test_ignores_case_of_library_function_names
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      echo STRLEN($text) + StrLen($text);
    SOLUTION
      <?php
      echo strlen($text) + strlen($text);
    SAME
  end

  def test_ignores_case_of_method_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      class Counter
      {
          public function Add() {}
      }
      $counter = new Counter();
      $counter->ADD();
    SOLUTION
      <?php
      class Counter
      {
          public function Add() {}
      }
      $counter = new Counter();
      $counter->Add();
    SAME
  end

  def test_ignores_case_of_method_names
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      class Counter
      {
          public static function Add() {}
      }
      Counter::ADD();
    SOLUTION
      <?php
      class Counter
      {
          public static function Add() {}
      }
      Counter::Add();
    SAME
  end

  def test_keeps_case_of_constants_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $flag = TRUE;
    SOLUTION
      <?php
      $flag = true;
    DIFFERENT
  end

  def test_keeps_case_of_greek_letters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      function ΛΕΙΤΟΥΡΓΙΑ() {}
      ΛΕΙΤΟΥΡΓΙΑ();
    SOLUTION
      <?php
      function ΛΕΙΤΟΥΡΓΙΑ() {}
      λειτουργια();
    DIFFERENT
  end

  def test_keeps_case_of_library_methods_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      echo $date->Format('Y');
    SOLUTION
      <?php
      echo $date->format('Y');
    DIFFERENT
  end

  def test_keeps_case_of_variables_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $Count = 1;
      $count = 2;
    SOLUTION
      <?php
      $count = 1;
      $count = 2;
    DIFFERENT
  end

  def test_uses_the_most_common_case_of_a_name
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      class HeLlOwOrLd {}
      new helloworld();
      new HelloWorld();
      new HelloWorld();
    SOLUTION
      <?php
      class HelloWorld {}
      new HelloWorld();
      new HelloWorld();
      new HelloWorld();
    SAME
  end
end
