require "test_helper"

class DelphiRepresentationNamesTest < RosettaTest
  track "delphi"

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        function Double(number: Integer): Integer;
        begin
          Result := number * 2;
        end;
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[integer result]
    )
  end

  def test_renames_inline_for_in_variables
    assert_names(
      <<~SOLUTION,
        procedure Show(items: string);
        begin
          for var letter: Char in items do Run(letter);
        end;
      SOLUTION
      placeholders: %w[show items letter],
      unchanged: %w[char run]
    )
  end

  def test_renames_inline_loop_variables
    assert_names(
      <<~SOLUTION,
        procedure Show;
        begin
          for var i := 1 to 3 do Run(i);
        end;
      SOLUTION
      placeholders: %w[show i],
      unchanged: %w[run]
    )
  end

  def test_renames_inline_variables_with_types
    assert_names(
      <<~SOLUTION,
        function Total: Integer;
        begin
          var count: Integer := 1;
          Result := count;
        end;
      SOLUTION
      placeholders: %w[total count],
      unchanged: %w[integer result]
    )
  end

  def test_renames_inline_variables_without_values
    assert_names(
      <<~SOLUTION,
        function Total: Integer;
        begin
          var count: Integer;
          count := 1;
          Result := count;
        end;
      SOLUTION
      placeholders: %w[total count],
      unchanged: %w[integer result]
    )
  end

  def test_renames_inline_variables
    assert_names(
      <<~SOLUTION,
        function Total: Integer;
        begin
          var count := 1;
          Result := count;
        end;
      SOLUTION
      placeholders: %w[total count],
      unchanged: %w[result]
    )
  end

  def test_renames_types_and_fields
    assert_names(
      <<~SOLUTION,
        type
          TPoint = record
            left: Integer;
          end;
      SOLUTION
      placeholders: %w[tpoint left],
      unchanged: %w[integer]
    )
  end

  def test_renames_unit_names
    assert_names(
      <<~SOLUTION,
        unit uLeap;

        interface

        implementation

        end.
      SOLUTION
      placeholders: %w[uleap],
      unchanged: %w[]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        function Shout(text: string): string;
        begin
          Result := UpperCase(text);
        end;
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[uppercase string]
    )
  end
end
