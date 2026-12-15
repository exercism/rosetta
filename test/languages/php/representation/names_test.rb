require "test_helper"

class PHPRepresentationNamesTest < RosettaTest
  track "php"

  def test_keeps_class_constants_of_library_classes
    assert_names(
      <<~SOLUTION,
        <?php
        echo DateTime::ATOM;
      SOLUTION
      placeholders: %w[],
      unchanged: %w[DateTime ATOM]
    )
  end

  def test_keeps_library_classes
    assert_names(
      <<~SOLUTION,
        <?php
        $date = new DateTime();
      SOLUTION
      placeholders: %w[$date],
      unchanged: %w[DateTime]
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        <?php
        echo strtoupper($text);
      SOLUTION
      placeholders: %w[$text],
      unchanged: %w[strtoupper]
    )
  end

  def test_keeps_library_functions_with_the_name_of_a_method_or_property
    assert_names(
      <<~SOLUTION,
        <?php
        class Stats
        {
            private $count = 0;
            public function max($numbers) { return max($numbers) + count($numbers); }
        }
      SOLUTION
      placeholders: %w[Stats count max $numbers],
      unchanged: %w[max count]
    )
  end

  def test_keeps_library_functions_apart_in_a_class_with_a_method_of_the_same_name
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      class Stats
      {
          public function max($numbers) { return max($numbers); }
      }
    SOLUTION
      <?php
      class Stats
      {
          public function min($numbers) { return min($numbers); }
      }
    DIFFERENT
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        <?php
        echo $date->format('Y');
      SOLUTION
      placeholders: %w[],
      unchanged: %w[format]
    )
  end

  def test_keeps_superglobals
    assert_names(
      <<~SOLUTION,
        <?php
        echo $_GET['name'];
      SOLUTION
      placeholders: %w[],
      unchanged: %w[$_GET]
    )
  end

  def test_keeps_this
    assert_names(
      <<~SOLUTION,
        <?php
        class Counter
        {
            public function value() { return $this->count; }
        }
      SOLUTION
      placeholders: %w[Counter value],
      unchanged: %w[$this]
    )
  end

  def test_keeps_variables_that_are_never_set
    assert_names(
      <<~SOLUTION,
        <?php
        echo $name;
      SOLUTION
      placeholders: %w[],
      unchanged: %w[$name]
    )
  end

  def test_renames_a_function_with_the_name_of_a_variable
    assert_names(
      <<~SOLUTION,
        <?php
        function total($items) { return 1; }
        $total = total($items);
      SOLUTION
      placeholders: %w[total $items $total],
      unchanged: %w[]
    )
  end

  def test_renames_a_method_with_the_name_of_its_class
    assert_names(
      <<~SOLUTION,
        <?php
        class Counter
        {
            public function counter() {}
        }
        Counter::COUNTER();
      SOLUTION
      placeholders: %w[Counter counter],
      unchanged: %w[]
    )
  end

  def test_renames_assigned_variables
    assert_names(
      <<~SOLUTION,
        <?php
        $total = 1;
        $total += 2;
        $alias = &$total;
      SOLUTION
      placeholders: %w[$total $alias],
      unchanged: %w[]
    )
  end

  def test_renames_class_constants
    assert_names(
      <<~SOLUTION,
        <?php
        class Shop
        {
            const LIMIT = 3;
            public function limit() { return self::LIMIT; }
        }
      SOLUTION
      placeholders: %w[Shop LIMIT limit],
      unchanged: %w[]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        <?php
        class Counter {}
        new Counter();
      SOLUTION
      placeholders: %w[Counter],
      unchanged: %w[]
    )
  end

  def test_renames_closure_variables
    assert_names(
      <<~SOLUTION,
        <?php
        $total = 1;
        $add = function ($count) use ($total) {
            return $count + $total;
        };
      SOLUTION
      placeholders: %w[$total $add $count],
      unchanged: %w[]
    )
  end

  def test_renames_destructured_variables
    assert_names(
      <<~SOLUTION,
        <?php
        [$first, $second] = $pair;
      SOLUTION
      placeholders: %w[$first $second],
      unchanged: %w[]
    )
  end

  def test_renames_enum_cases
    assert_names(
      <<~SOLUTION,
        <?php
        enum Suit
        {
            case Hearts;
        }
        $suit = Suit::Hearts;
      SOLUTION
      placeholders: %w[Suit Hearts $suit],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        <?php
        try {
            run();
        } catch (Exception $error) {
            echo $error;
        }
      SOLUTION
      placeholders: %w[$error],
      unchanged: %w[Exception]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        <?php
        function area($width)
        {
            return $width * 2;
        }
        echo area(3);
      SOLUTION
      placeholders: %w[area $width],
      unchanged: %w[]
    )
  end

  def test_renames_global_and_static_variables
    assert_names(
      <<~SOLUTION,
        <?php
        function next_id()
        {
            global $total;
            static $count = 0;
            return $count + $total;
        }
      SOLUTION
      placeholders: %w[next_id $total $count],
      unchanged: %w[]
    )
  end

  def test_renames_interfaces_traits_and_enums
    assert_names(
      <<~SOLUTION,
        <?php
        interface Shape {}
        trait Greets {}
        enum Suit {}
      SOLUTION
      placeholders: %w[Shape Greets Suit],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        <?php
        foreach ($items as $key => $value) {
            echo $key, $value;
        }
        foreach ($items as &$item) {
            $item++;
        }
      SOLUTION
      placeholders: %w[$key $value $item],
      unchanged: %w[]
    )
  end

  def test_renames_variables_that_hold_a_member_name
    assert_names(
      <<~'SOLUTION',
        <?php
        foreach ($names as $name) {
            $character->{$name} = 1;
            $character->$name();
        }
      SOLUTION
      placeholders: %w[$name],
      unchanged: %w[$character]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        <?php
        class Counter
        {
            public function add($count) { return $this->total($count); }
            public function total($count) { return $count; }
        }
      SOLUTION
      placeholders: %w[Counter add $count total],
      unchanged: %w[]
    )
  end

  def test_renames_members_where_they_are_used_as_members
    assert_names(
      <<~SOLUTION,
        <?php
        enum Suit
        {
            case Hearts;
        }
        class Hand
        {
            const WILD = Suit::Hearts;
            public static $count = 0;
            public $total = 0;
            public function max() { return $this?->total + self::$count + self::WILD; }
            public static function min() { return static::max() + (new Hand)->max(); }
        }
      SOLUTION
      placeholders: %w[Suit Hearts Hand WILD count total max min],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        <?php
        function add($left, ...$rest) { return $left + $rest[0]; }
      SOLUTION
      placeholders: %w[add $left $rest],
      unchanged: %w[]
    )
  end

  def test_renames_promoted_parameters
    assert_names(
      <<~SOLUTION,
        <?php
        class Person
        {
            public function __construct(private string $name) {}
        }
      SOLUTION
      placeholders: %w[Person __construct $name],
      unchanged: %w[]
    )
  end

  def test_renames_properties
    assert_names(
      <<~SOLUTION,
        <?php
        class Counter
        {
            private $count = 0;
            public static $total = 0;
            public function add() { $this->count++; self::$total++; }
        }
      SOLUTION
      placeholders: %w[Counter count total add],
      unchanged: %w[]
    )
  end

  def test_renames_the_variable_of_an_anonymous_class
    assert_names(
      <<~SOLUTION,
        <?php
        $handler = new class {};
      SOLUTION
      placeholders: %w[$handler],
      unchanged: %w[]
    )
  end

  def test_renames_variables_passed_to_functions
    assert_names(
      <<~SOLUTION,
        <?php
        preg_match('/a+/', $text, $matches);
      SOLUTION
      placeholders: %w[$text $matches],
      unchanged: %w[preg_match]
    )
  end
end
