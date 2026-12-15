require "test_helper"

class ElmSieveAnalysisTest < RosettaTest
  track "elm"
  exercise "sieve"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      multiples limit prime =
          List.range 2 limit |> List.map ((*) prime)
    SOLUTION
  end

  def test_uses_division_as_a_function
    assert_comments ["elm.sieve.do_not_use_division_or_modulo (essential)"], <<~SOLUTION
      halve numbers =
          List.map ((/) 2) numbers
    SOLUTION
  end

  def test_uses_division
    assert_comments ["elm.sieve.do_not_use_division_or_modulo (essential)"], <<~'SOLUTION'
      halve numbers =
          List.map (\number -> number / 2) numbers
    SOLUTION
  end

  def test_uses_integer_division
    assert_comments ["elm.sieve.do_not_use_division_or_modulo (essential)"], <<~SOLUTION
      isMultiple divisor number =
          (number // divisor) * divisor == number
    SOLUTION
  end

  def test_uses_mod_by
    assert_comments ["elm.sieve.do_not_use_division_or_modulo (essential)"], <<~SOLUTION
      isMultiple divisor number =
          modBy divisor number == 0
    SOLUTION
  end

  def test_uses_remainder_by
    assert_comments ["elm.sieve.do_not_use_division_or_modulo (essential)"], <<~SOLUTION
      isMultiple divisor number =
          remainderBy divisor number == 0
    SOLUTION
  end
end
