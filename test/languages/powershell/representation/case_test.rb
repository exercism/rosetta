require "test_helper"

class PowershellRepresentationCaseTest < RosettaTest
  track "powershell"

  def test_ignores_case_of_keywords_and_operators
    assert_same_representation <<~SOLUTION, <<~SAME
      if ($count -eq 1) { return $count }
    SOLUTION
      IF ($count -EQ 1) { RETURN $count }
    SAME
  end

  def test_keeps_case_of_hash_keys
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $person = @{ Name = 1 }
    SOLUTION
      $person = @{ name = 1 }
    DIFFERENT
  end
end
