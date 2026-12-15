require "test_helper"

class CppRepresentationRulesTest < RosettaTest
  track "cpp"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      int add( {
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      int add(int left, int right) { return left + right; /* the sum */ }
    SOLUTION
      int add(int left, int right) { return left + right; }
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

  def test_ignores_trailing_commas_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      int scores[] = {1, 2,};
    SOLUTION
      int scores[] = {1, 2};
    SAME
  end

  def test_keeps_brackets_that_only_group
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      bool leap(int year) { return (year % 4 == 0) && year % 100 != 0; }
    SOLUTION
      bool leap(int year) { return year % 4 == 0 && year % 100 != 0; }
    DIFFERENT
  end

  def test_ignores_trailing_commas_in_enums
    assert_same_representation <<~SOLUTION, <<~SAME
      enum Color { Red, Green, };
    SOLUTION
      enum Color { Red, Green };
    SAME
  end
end
