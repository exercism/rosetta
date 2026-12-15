require "test_helper"

class PythonGeneralAnalysisTest < RosettaTest
  track "python"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      def double(count):
          return count * 2
    SOLUTION
  end
end
