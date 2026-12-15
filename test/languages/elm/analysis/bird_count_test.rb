require "test_helper"

class ElmBirdCountAnalysisTest < RosettaTest
  track "elm"
  exercise "bird-count"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      total counts =
          case counts of
              [] ->
                  0

              count :: rest ->
                  count + total rest
    SOLUTION
  end

  def test_uses_an_aliased_list_function
    assert_comments ["elm.bird-count.do_not_use_list (essential)"], <<~SOLUTION
      import List as L


      total counts =
          L.sum counts
    SOLUTION
  end

  def test_uses_an_exposed_list_function
    assert_comments ["elm.bird-count.do_not_use_list (essential)"], <<~SOLUTION
      import List exposing (sum)


      total counts =
          sum counts
    SOLUTION
  end

  def test_uses_list_sum
    assert_comments ["elm.bird-count.do_not_use_list (essential)"], <<~SOLUTION
      total counts =
          List.sum counts
    SOLUTION
  end
end
