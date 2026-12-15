require "test_helper"

class PHPSnippetRulesTest < RosettaTest
  track "php"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      function add($left, $right)
      {
          return $left + $right;
      }



      function subtract($left, $right)
      {
          return $left - $right;
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }

      function subtract($left, $right)
      {
          return $left - $right;
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      $url = 'http://example.com';
      $note = "# not a comment";
    SOLUTION
      $url = 'http://example.com';
      $note = "# not a comment";
    SNIPPET
  end

  def test_skips_require_and_include
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      require 'A.php';
      require_once 'B.php';
      include 'C.php';
      include_once 'D.php';

      function add($left, $right)
      {
          return $left + $right;
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_use_after_require
    assert_snippet <<~'SOLUTION', <<~SNIPPET
      <?php

      declare(strict_types=1);

      require_once 'Helpers.php';

      use App\Helpers;

      function add($left, $right)
      {
          return $left + $right;
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_keeps_require_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      function add($left, $right)
      {
          return $left + $right;
      }

      require_once 'Helpers.php';
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }

      require_once 'Helpers.php';
    SNIPPET
  end

  def test_keeps_use_below_code
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      <?php

      function add($left, $right)
      {
          return $left + $right;
      }

      use App\Helpers;
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }

      use App\Helpers;
    SNIPPET
  end

  def test_keeps_use_in_a_closure
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      $add = function ($right) use ($left) {
          return $left + $right;
      };
    SOLUTION
      $add = function ($right) use ($left) {
          return $left + $right;
      };
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      function add($left, $right)
      {
          return $left + $right; // The sum
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      // Adds two numbers
      # Another way to say it
      /* Or this way */
      /**
       * Or a doc comment.
       */
      function add($left, $right)
      {
          return $left + $right;
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_declare
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      declare(strict_types=1);

      function add(int $left, int $right): int
      {
          return $left + $right;
      }
    SOLUTION
      function add(int $left, int $right): int
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_namespace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      namespace App;

      function add($left, $right)
      {
          return $left + $right;
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_the_header_of_a_namespace_with_braces
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      namespace App {
          function add($left, $right)
          {
              return $left + $right;
          }
      }
    SOLUTION
      function add($left, $right)
          {
              return $left + $right;
          }
    SNIPPET
  end

  def test_skips_the_open_tag
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      function add($left, $right)
      {
          return $left + $right;
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_use_over_several_lines
    assert_snippet <<~'SOLUTION', <<~SNIPPET
      <?php

      use App\{
          Helpers,
          Maths
      };

      function add($left, $right)
      {
          return $left + $right;
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_use
    assert_snippet <<~'SOLUTION', <<~SNIPPET
      <?php

      use App\Helpers;
      use function App\greet;

      function add($left, $right)
      {
          return $left + $right;
      }
    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      <?php

      function add($left, $right)
      {
          return $left + $right;
      }


    SOLUTION
      function add($left, $right)
      {
          return $left + $right;
      }
    SNIPPET
  end

  def test_cleans_a_class_with_declare_namespace_use_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <?php

      declare(strict_types=1);

      namespace App;

      use InvalidArgumentException;

      /**
       * Checks whether a year is a leap year.
       */
      final class Leap
      {
          // A year divisible by 4 is a leap year, unless it is divisible by 100.
          public function isLeapYear(int $year): bool
          {
              if ($year < 1) {
                  throw new InvalidArgumentException('Invalid year'); // Years start at 1
              }



              return $year % 4 === 0 && ($year % 100 !== 0 || $year % 400 === 0);
          }
      }
    SOLUTION
      final class Leap
      {
          public function isLeapYear(int $year): bool
          {
              if ($year < 1) {
                  throw new InvalidArgumentException('Invalid year');
              }

              return $year % 4 === 0 && ($year % 100 !== 0 || $year % 400 === 0);
          }
      }
    SNIPPET
  end

  def test_cleans_a_function_with_require_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET


      <?php

      require_once 'Helpers.php';

      # Builds a greeting for one person.
      function twoFer(?string $name = null): string
      {
          /* Fall back to "you" */
          $who = $name ?? 'you';

          return "One for $who, one for me."; // The classic line
      }


    SOLUTION
      function twoFer(?string $name = null): string
      {
          $who = $name ?? 'you';

          return "One for $who, one for me.";
      }
    SNIPPET
  end

  def test_cleans_a_function_with_namespace_use_and_a_doc_comment
    assert_snippet <<~'SOLUTION', <<~SNIPPET
      <?php

      namespace Exercise;

      use App\Helpers;
      use function App\greet;

      /**
       * Counts the vowels in a text.
       */
      function countVowels(string $text): int
      {
          $count = 0;
          foreach (str_split($text) as $letter) {
              if (str_contains('aeiou', $letter)) { // A vowel
                  $count++;
              }
          }

          return $count;
      }

    SOLUTION
      function countVowels(string $text): int
      {
          $count = 0;
          foreach (str_split($text) as $letter) {
              if (str_contains('aeiou', $letter)) {
                  $count++;
              }
          }

          return $count;
      }
    SNIPPET
  end
end
