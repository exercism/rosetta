require "test_helper"

class DRepresentationRulesTest < RosettaTest
  track "d"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      int add( { return; }
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /// Adds two numbers
      int add(int left, int right)
      {
          /+ nested /+ comment +/ +/
          return left + right; // the sum
          /* done */
      }
    SOLUTION
      int add(int left, int right)
      {
          return left + right;
      }
    SAME
  end

  def test_drops_imports_inside_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      void show(int count)
      {
          import std.stdio;
          writeln(count);
      }
    SOLUTION
      void show(int count)
      {
          writeln(count);
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import std.stdio;
      import std.algorithm : map;
      void show(int[] items) { writeln(items.map!(item => item * 2)); }
    SOLUTION
      void show(int[] items) { writeln(items.map!(item => item * 2)); }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME



      int   add (int left,int right)
      {

      	return   left+right ;
         }



    SOLUTION
      int add(int left, int right) { return left + right; }
    SAME
  end

  def test_keeps_module_declarations
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      module leap;
      bool isLeap(int year) { return year % 4 == 0; }
    SOLUTION
      bool isLeap(int year) { return year % 4 == 0; }
    DIFFERENT
  end
end
