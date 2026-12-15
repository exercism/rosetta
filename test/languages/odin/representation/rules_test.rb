require "test_helper"

class OdinRepresentationRulesTest < RosettaTest
  track "odin"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      package maths
      run :: proc( {
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      package maths

      // Adds two numbers
      add :: proc(left, right: int) -> int {
      	/* the sum */
      	return left + right // done
      }
    SOLUTION
      package maths

      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      package maths

      import "core:fmt"
      import str "core:strings"

      show :: proc() {
      	fmt.println("a")
      }
    SOLUTION
      package maths

      show :: proc() {
      	fmt.println("a")
      }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SOLUTION
      add :: proc(left,right:int)->int { return left+right }
    SAME
  end
end
