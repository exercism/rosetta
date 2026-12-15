require "test_helper"

class PyretSnippetRulesTest < RosettaTest
  track "pyret"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fun tag():
        "#hello"
      end
    SOLUTION
      fun tag():
        "#hello"
      end
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fun double(number):
        number * 2
      end

      import lists as L
    SOLUTION
      fun double(number):
        number * 2
      end

      import lists as L
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #| Doubles a number |#
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fun double(number):
        number * 2 # the answer
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Doubles a number
      fun double(number):
        # The answer
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import lists as L

      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      include string-dict

      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_skips_provide_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      provide:
        double
      end

      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_skips_provide_star
    assert_snippet <<~SOLUTION, <<~SNIPPET
      provide *

      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_skips_provide_types
    assert_snippet <<~SOLUTION, <<~SNIPPET
      provide-types *

      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_skips_provide
    assert_snippet <<~SOLUTION, <<~SNIPPET
      provide: double end

      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_skips_use_context
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use context essentials2020

      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SNIPPET
  end

  def test_leap_year_with_a_context_provide_import_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Leap years
      use context essentials2020
      provide: leap-year end
      import lists as L

      #| Divisible by 4,
         except centuries |#



      fun leap-year(year): # the rule
        (num-modulo(year, 4) == 0) and ((num-modulo(year, 100) <> 0) or (num-modulo(year, 400) == 0))
      end
    SOLUTION
      fun leap-year(year):
        (num-modulo(year, 4) == 0) and ((num-modulo(year, 100) <> 0) or (num-modulo(year, 400) == 0))
      end
    SNIPPET
  end

  def test_greet_with_hashes_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      include string-dict
      provide *

      # Greets people
      fun greet(name):
        # the greeting "not a comment"
        "Hello, #" + name # the "#" in the string stays
      end

      include lists
    SOLUTION
      fun greet(name):
        "Hello, #" + name
      end

      include lists
    SNIPPET
  end

  def test_double_and_total_with_imports_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET


      import lists as L
      provide-types *

      # Doubles a number
      fun double(number): number * 2 end


      fun total(items): # adds them up
        L.fold(lam(sum, item): sum + item end, 0, items)
      end


    SOLUTION
      fun double(number): number * 2 end

      fun total(items):
        L.fold(lam(sum, item): sum + item end, 0, items)
      end
    SNIPPET
  end
end
