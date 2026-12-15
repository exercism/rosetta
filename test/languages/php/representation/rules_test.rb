require "test_helper"

class PHPRepresentationRulesTest < RosettaTest
  track "php"

  def test_adds_braces_to_else_if
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      if ($ready) run(); else if ($done) stop();
    SOLUTION
      <?php
      if ($ready) { run(); } else { if ($done) { stop(); } }
    SAME
  end

  def test_adds_braces_to_if_and_else
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      if ($ready) run(); elseif ($done) stop(); else wait();
    SOLUTION
      <?php
      if ($ready) { run(); } elseif ($done) { stop(); } else { wait(); }
    SAME
  end

  def test_adds_braces_to_loops
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      while ($ready) run();
      for (;;) run();
      foreach ($items as $item) run();
      do run(); while ($ready);
    SOLUTION
      <?php
      while ($ready) { run(); }
      for (;;) { run(); }
      foreach ($items as $item) { run(); }
      do { run(); } while ($ready);
    SAME
  end

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      <?php
      class !
    SOLUTION
  end

  def test_code_with_no_php_tag
    assert_parse_error <<~SOLUTION
      function greet() { return 1; }
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      // One
      # Two
      /* Three */
      /** Four */
      $count = 1; // Five
    SOLUTION
      <?php
      $count = 1;
    SAME
  end

  def test_drops_require_and_include
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      require 'helpers.php';
      require_once 'helpers.php';
      include 'helpers.php';
      include_once 'helpers.php';
      $count = 1;
    SOLUTION
      <?php
      $count = 1;
    SAME
  end

  def test_drops_text_outside_php_tags
    assert_same_representation <<~SOLUTION, <<~SAME
      <h1>Hello</h1>
      <?php
      $count = 1;
      ?>
      <p>Bye</p>
    SOLUTION
      <?php
      $count = 1;
    SAME
  end

  def test_drops_use
    assert_same_representation <<~'SOLUTION', <<~SAME
      <?php
      use App\Helpers;
      use function App\greet;
      $count = 1;
    SOLUTION
      <?php
      $count = 1;
    SAME
  end

  def test_gives_an_empty_file_an_empty_representation
    assert_same_representation <<~SOLUTION.chomp, <<~SAME

    SOLUTION
      <?php
    SAME
  end

  def test_ignores_array_syntax
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $items = array(1, 'a' => 2);
    SOLUTION
      <?php
      $items = [1, 'a' => 2];
    SAME
  end

  def test_ignores_backslash_before_global_names
    assert_same_representation <<~'SOLUTION', <<~SAME
      <?php
      echo \strlen($text);
      $date = new \DateTime();
      echo \Math::pi();
    SOLUTION
      <?php
      echo strlen($text);
      $date = new DateTime();
      echo Math::pi();
    SAME
  end

  def test_ignores_braces_around_a_variable_method_name
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $counter->$method();
    SOLUTION
      <?php
      $counter->{$method}();
    SAME
  end

  def test_ignores_brackets_around_new_before_a_call
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      (new Counter())->add();
    SOLUTION
      <?php
      new Counter()->add();
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $total = ($left * $right) + $count;
    SOLUTION
      <?php
      $total = $left * $right + $count;
    SAME
  end

  def test_ignores_cast_names
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $a = (integer) $value;
      $b = (boolean) $value;
      $c = (double) $value;
      $d = (real) $value;
      $e = (binary) $value;
    SOLUTION
      <?php
      $a = (int) $value;
      $b = (bool) $value;
      $c = (float) $value;
      $d = (float) $value;
      $e = (string) $value;
    SAME
  end

  def test_ignores_class_constant_types
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      class Shop
      {
          const string NAME = 'Corner';
      }
    SOLUTION
      <?php
      class Shop
      {
          const NAME = 'Corner';
      }
    SAME
  end

  def test_ignores_die_and_exit
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      die;
      die('Bye');
      DIE();
      exit;
    SOLUTION
      <?php
      exit();
      exit('Bye');
      exit();
      exit();
    SAME
  end

  def test_ignores_empty_brackets_after_new
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $date = new DateTime;
    SOLUTION
      <?php
      $date = new DateTime();
    SAME
  end

  def test_ignores_empty_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $count = 1;;
    SOLUTION
      <?php
      $count = 1;
    SAME
  end

  def test_ignores_final_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      class Counter
      {
          final public function add() {}
      }
    SOLUTION
      <?php
      class Counter
      {
          public function add() {}
      }
    SAME
  end

  def test_ignores_function_aliases
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      chop($text);
      doubleval($text);
      fputs($file, $text);
      ini_alter($name, $value);
      is_double($value);
      is_integer($value);
      is_long($value);
      is_writeable($path);
      join(',', $items);
      key_exists($key, $items);
      pos($items);
      show_source($path);
      sizeof($items);
      strchr($text, 'a');
    SOLUTION
      <?php
      rtrim($text);
      floatval($text);
      fwrite($file, $text);
      ini_set($name, $value);
      is_float($value);
      is_int($value);
      is_int($value);
      is_writable($path);
      implode(',', $items);
      array_key_exists($key, $items);
      current($items);
      highlight_file($path);
      count($items);
      strstr($text, 'a');
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php


      function greet()
      {

          return    "Hi"   ;

      }


      ?>
    SOLUTION
      <?php
      function greet() { return "Hi"; }
    SAME
  end

  def test_ignores_method_visibility
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      class Counter
      {
          private function add() {}
          protected function total() {}
      }
    SOLUTION
      <?php
      class Counter
      {
          public function add() {}
          function total() {}
      }
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $items = [1, 2,];
      add($left, $right,);
    SOLUTION
      <?php
      $items = [1, 2];
      add($left, $right);
    SAME
  end

  def test_keeps_arguments_after_new
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $date = new DateTime('now');
    SOLUTION
      <?php
      $date = new DateTime();
    DIFFERENT
  end

  def test_keeps_casts_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $count = (int) $value;
    SOLUTION
      <?php
      $count = (float) $value;
    DIFFERENT
  end

  def test_keeps_declare
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      declare(strict_types=1);
      $count = 1;
    SOLUTION
      <?php
      $count = 1;
    DIFFERENT
  end

  def test_keeps_elseif_apart_from_else_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      if ($ready) { run(); } elseif ($done) { stop(); }
    SOLUTION
      <?php
      if ($ready) { run(); } else if ($done) { stop(); }
    DIFFERENT
  end

  def test_keeps_exit_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      exit(1);
    SOLUTION
      <?php
      exit();
    DIFFERENT
  end

  def test_keeps_functions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      echo count($items);
    SOLUTION
      <?php
      echo current($items);
    DIFFERENT
  end

  def test_keeps_if_apart_from_while
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      if ($ready) { run(); }
    SOLUTION
      <?php
      while ($ready) { run(); }
    DIFFERENT
  end

  def test_keeps_list_apart_from_short_array_destructuring
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      list($first, $second) = $pair;
    SOLUTION
      <?php
      [$first, $second] = $pair;
    DIFFERENT
  end

  def test_keeps_namespaced_names_apart
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      <?php
      echo \App\strlen($text);
    SOLUTION
      <?php
      echo strlen($text);
    DIFFERENT
  end

  def test_keeps_properties_apart_from_variable_properties
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      echo $shop->count;
    SOLUTION
      <?php
      echo $shop->$count;
    DIFFERENT
  end

  def test_keeps_property_visibility
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      class Counter
      {
          private $count;
      }
    SOLUTION
      <?php
      class Counter
      {
          public $count;
      }
    DIFFERENT
  end

  def test_keeps_static_methods_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      class Counter
      {
          public static function add() {}
      }
    SOLUTION
      <?php
      class Counter
      {
          public function add() {}
      }
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_header_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      for (;; $count++) {}
    SOLUTION
      <?php
      for ($count++;;) {}
    DIFFERENT
  end

  def test_keeps_variables_apart_from_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      function count($items) { return 1; }
      $count = count($items);
    SOLUTION
      <?php
      function count($items) { return 1; }
      $count = $count($items);
    DIFFERENT
  end

  def test_renames_names_across_files
    solution = { "Helpers.php" => <<~HELPERS, "Leap.php" => <<~LEAP }
      <?php
      class Helpers
      {
          public static function remainder($left, $right) { return $left % $right; }
      }
    HELPERS
      <?php
      use Helpers;
      class Leap
      {
          public static function isLeapYear($year) { return Helpers::remainder($year, 4) === 0; }
      }
    LEAP
    same = { "Helpers.php" => <<~HELPERS, "Leap.php" => <<~LEAP }
      <?php
      class Tools
      {
          public static function modulo($first, $second) { return $first % $second; }
      }
    HELPERS
      <?php
      class Check
      {
          public static function isLeap($number) { return Tools::modulo($number, 4) === 0; }
      }
    LEAP
    assert_same_representation solution, same
  end
end
