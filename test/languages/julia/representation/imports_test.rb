require "test_helper"

class JuliaRepresentationImportsTest < RosettaTest
  track "julia"

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      #= Adds two numbers =#
      add(left, right) = left + right
    SOLUTION
      add(left, right) = left + right
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds two numbers
      add(left, right) = left + right # The sum
    SOLUTION
      add(left, right) = left + right
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Base: show
      count = 1
    SOLUTION
      count = 1
    SAME
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      include("helpers.jl")
      count = 1
    SOLUTION
      count = 1
    SAME
  end

  def test_drops_using_with_names
    assert_same_representation <<~SOLUTION, <<~SAME
      using Random: shuffle
      count = 1
    SOLUTION
      count = 1
    SAME
  end

  def test_drops_using
    assert_same_representation <<~SOLUTION, <<~SAME
      using Dates
      count = 1
    SOLUTION
      count = 1
    SAME
  end
end
