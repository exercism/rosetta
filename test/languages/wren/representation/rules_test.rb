require "test_helper"

class WrenRepresentationRulesTest < RosettaTest
  track "wren"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      class {
    SOLUTION
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      var total = (1 + 2) + 3
    SOLUTION
      var total = 1 + 2 + 3
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      class Maths {
        static add(left, right) { left + right }
      }
    SOLUTION
      class Maths {
        static add(left,right) {


          left+right
        }
      }
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      var items = [1, 2,]
    SOLUTION
      var items = [1, 2]
    SAME
  end

  def test_joins_files_in_any_order
    solution = { "pairs.wren" => <<~PAIRS, "strand.wren" => <<~STRAND }
      var PAIRS = {"G": "C", "C": "G"}
    PAIRS
      class Strand {
        static convert(dna) { dna.map {|letter| PAIRS[letter] } }
      }
    STRAND
    same = { "convert.wren" => <<~CONVERT, "table.wren" => <<~TABLE }
      class Strand {
        static convert(dna) { dna.map {|letter| PAIRS[letter] } }
      }
    CONVERT
      var PAIRS = {"G": "C", "C": "G"}
    TABLE
    assert_same_representation solution, same
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var total = 2 * (1 + 3)
    SOLUTION
      var total = 2 * 1 + 3
    DIFFERENT
  end

  def test_keeps_getter_calls_apart_from_method_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var result = box.size
    SOLUTION
      var result = box.size()
    DIFFERENT
  end

  def test_keeps_getters_apart_from_methods
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Box {
        size { 1 }
      }
    SOLUTION
      class Box {
        size() { 1 }
      }
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      System.print(1)
      System.print(2)
    SOLUTION
      System.print(2)
      System.print(1)
    DIFFERENT
  end
end
