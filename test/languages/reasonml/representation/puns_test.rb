require "test_helper"

class ReasonmlRepresentationPunsTest < RosettaTest
  track "reasonml"

  def test_ignores_punned_fields_in_patterns
    assert_same_representation <<~SOLUTION, <<~SAME
      let nameOf = ({name}) => name;
    SOLUTION
      let nameOf = ({name: name}) => name;
    SAME
  end

  def test_ignores_punned_fields_in_records
    assert_same_representation <<~SOLUTION, <<~SAME
      let person = {name, age: 1};
    SOLUTION
      let person = {name: name, age: 1};
    SAME
  end

  def test_ignores_punned_labels_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      let size = area(~width);
    SOLUTION
      let size = area(~width=width);
    SAME
  end

  def test_ignores_punned_labels_in_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      let area = (~width) => width * width;
    SOLUTION
      let area = (~width as width) => width * width;
    SAME
  end

  def test_ignores_punned_optional_labels_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      let size = area(~width?);
    SOLUTION
      let size = area(~width=?width);
    SAME
  end
end
