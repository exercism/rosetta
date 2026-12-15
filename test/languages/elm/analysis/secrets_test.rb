require "test_helper"

class ElmSecretsAnalysisTest < RosettaTest
  track "elm"
  exercise "secrets"

  def test_decrypt_without_shift_back
    assert_comments ["elm.secrets.use_all_helper_functions (essential)"], <<~SOLUTION
      decrypt secret =
          secret |> setBits 1 |> flipBits 2 |> clearBits 3
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      decrypt secret =
          secret |> shiftBack 1 |> setBits 1 |> flipBits 2 |> clearBits 3
    SOLUTION
  end
end
