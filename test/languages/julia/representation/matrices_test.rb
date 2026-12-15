require "test_helper"

class JuliaRepresentationMatricesTest < RosettaTest
  track "julia"

  def test_keeps_matrix_dimensions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items = [1;; 2]
    SOLUTION
      items = [1; 2]
    DIFFERENT
  end

  def test_keeps_matrix_rows_apart_from_columns
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items = [1; 2]
    SOLUTION
      items = [1 2]
    DIFFERENT
  end
end
