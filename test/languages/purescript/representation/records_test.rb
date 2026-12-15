require "test_helper"

class PureScriptRepresentationRecordsTest < RosettaTest
  track "purescript"

  def test_ignores_record_puns_in_patterns
    assert_same_representation <<~SOLUTION, <<~SAME
      getName { name } = name
    SOLUTION
      getName { name: name } = name
    SAME
  end

  def test_ignores_record_puns
    assert_same_representation <<~SOLUTION, <<~SAME
      person name = { name }
    SOLUTION
      person name = { name: name }
    SAME
  end
end
