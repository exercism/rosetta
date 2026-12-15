require "test_helper"

class MoonscriptRepresentationCallsTest < RosettaTest
  track "moonscript"

  def test_ignores_bang_for_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      run!
    SOLUTION
      run()
    SAME
  end

  def test_ignores_bang_for_method_calls
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      total = counter\next!
    SOLUTION
      total = counter\next()
    SAME
  end
end
