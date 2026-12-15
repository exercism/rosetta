require "test_helper"

class RocRepresentationNamesTest < RosettaTest
  track "roc"

  def test_keeps_library_modules
    assert_names(
      <<~SOLUTION,
        join = |left, right| Str.concat(left, right)
      SOLUTION
      placeholders: %w[join left right],
      unchanged: %w[Str concat]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        shout = |text| text.trim()
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[trim]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        add = |left, right| left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_local_functions
    assert_names(
      <<~SOLUTION,
        leap = |year| {
            divisible = |by| year % by == 0
            divisible(4)
        }
      SOLUTION
      placeholders: %w[leap year divisible by],
      unchanged: []
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        total = |items| {
            var $sum = 0
            for item in items {
                $sum = $sum + item
            }
            $sum
        }
      SOLUTION
      placeholders: %w[total items $sum item],
      unchanged: []
    )
  end

  def test_renames_mutable_variables
    assert_names(
      <<~SOLUTION,
        total = |items| {
            var $sum = 0
            $sum
        }
      SOLUTION
      placeholders: %w[total items $sum],
      unchanged: []
    )
  end

  def test_renames_record_fields_in_patterns
    assert_names(
      <<~SOLUTION,
        hours_of = |{ hours, minutes }| hours + minutes
      SOLUTION
      placeholders: %w[hours_of hours minutes],
      unchanged: []
    )
  end

  def test_renames_record_fields_in_types
    assert_names(
      <<~SOLUTION,
        Clock := { hours : U8, minutes : U8 }
      SOLUTION
      placeholders: %w[Clock hours minutes],
      unchanged: %w[U8]
    )
  end

  def test_renames_record_fields_in_values
    assert_names(
      <<~SOLUTION,
        clock = { hours: 1, minutes: 2 }
      SOLUTION
      placeholders: %w[clock hours minutes],
      unchanged: []
    )
  end

  def test_renames_tags
    assert_names(
      <<~SOLUTION,
        Color : [Red, Green]
      SOLUTION
      placeholders: %w[Color Red Green],
      unchanged: []
    )
  end

  def test_renames_tags_with_arguments
    assert_names(
      <<~SOLUTION,
        Color : [Red, Green(U8)]
      SOLUTION
      placeholders: %w[Color Red Green],
      unchanged: %w[U8]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        Hours : U8
        start : Hours
      SOLUTION
      placeholders: %w[Hours start],
      unchanged: %w[U8]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        first : List(a) -> a
      SOLUTION
      placeholders: %w[first a],
      unchanged: %w[List]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        Clock := { hours : U8 }
      SOLUTION
      placeholders: %w[Clock hours],
      unchanged: %w[U8]
    )
  end

  def test_renames_types_used_as_modules
    assert_names(
      <<~SOLUTION,
        Clock := { hours : U8 }
        start = Clock.create(1)
      SOLUTION
      placeholders: %w[Clock hours start],
      unchanged: %w[U8 create]
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        limit = 4
        doubled = limit * 2
      SOLUTION
      placeholders: %w[limit doubled],
      unchanged: []
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        copy = |items| match items {
            [_, .. as rest] => rest
            _ => items
        }
      SOLUTION
      placeholders: %w[copy items rest],
      unchanged: []
    )
  end

  def test_renames_variables_in_list_patterns
    assert_names(
      <<~SOLUTION,
        head = |items| match items {
            [first, ..rest] => first
            [] => 0
        }
      SOLUTION
      placeholders: %w[head items first rest],
      unchanged: []
    )
  end

  def test_renames_variables_in_whole_patterns
    assert_names(
      <<~SOLUTION,
        size = |items| match items {
            ([] as empty) => empty
            _ => items
        }
      SOLUTION
      placeholders: %w[size items empty],
      unchanged: []
    )
  end
end
