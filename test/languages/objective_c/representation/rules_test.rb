require "test_helper"

class ObjectiveCRepresentationRulesTest < RosettaTest
  track "objective-c"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      void run(void) { [items getObjects:buffer range:[NSMakeRange(0, 1)]]; }
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Greets someone
      @implementation Greeter
      - (int)count { return 1; /* one */ }
      @end
    SOLUTION
      @implementation Greeter
      - (int)count { return 1; }
      @end
    SAME
  end

  def test_ignores_brackets_around_boxed_expressions
    assert_same_representation <<~SOLUTION, <<~SAME
      id wrap(void) { return @(2); }
    SOLUTION
      id wrap(void) { return @2; }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      BOOL leap(int year) { return (year % 4 == 0) && (year % 100 != 0); }
    SOLUTION
      BOOL leap(int year) { return year % 4 == 0 && year % 100 != 0; }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME



      @implementation   Greeter
      -(int)count{
      		return   1 ;

      }
         @end

    SOLUTION
      @implementation Greeter
      - (int)count { return 1; }
      @end
    SAME
  end

  def test_ignores_spaces_in_array_literals
    assert_same_representation <<~SOLUTION, <<~SAME
      id items = @[@1, @(2)];
    SOLUTION
      id items = @[ @1 , @2 ];
    SAME
  end

  def test_keeps_arrays_apart_from_dictionaries
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      id items = @[@1];
    SOLUTION
      id items = @{@1: @1};
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int total(int left, int right) { return (left + right) * 2; }
    SOLUTION
      int total(int left, int right) { return left + right * 2; }
    DIFFERENT
  end
end
