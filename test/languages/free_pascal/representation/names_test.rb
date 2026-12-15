require "test_helper"

class FreePascalRepresentationNamesTest < RosettaTest
  track "free-pascal"

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        const
          Limit = 10;
      SOLUTION
      placeholders: %w[limit],
      unchanged: %w[]
    )
  end

  def test_renames_enumeration_values
    assert_names(
      <<~SOLUTION,
        type
          TColor = (red, green);
      SOLUTION
      placeholders: %w[tcolor red green],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        procedure Show;
        begin
          try
            Run;
          except
            on error: Exception do Log(error.Message);
          end;
        end;
      SOLUTION
      placeholders: %w[show error],
      unchanged: %w[exception message]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        function Double(number: integer): integer;
        begin
          Result := number * 2;
        end;
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[integer result]
    )
  end

  def test_renames_generic_parameters
    assert_names(
      <<~SOLUTION,
        type
          generic TBox<T> = class
            item: T;
          end;
      SOLUTION
      placeholders: %w[tbox t item],
      unchanged: %w[]
    )
  end

  def test_renames_generic_types
    assert_names(
      <<~SOLUTION,
        type
          generic TBox<T> = class
            item: T;
          end;
      SOLUTION
      placeholders: %w[tbox t item],
      unchanged: %w[]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        procedure Show;
        label
          done;
        begin
          goto done;
          done: Stop;
        end;
      SOLUTION
      placeholders: %w[show done],
      unchanged: %w[]
    )
  end

  def test_renames_methods_where_defined
    assert_names(
      <<~SOLUTION,
        type
          TCounter = class
            procedure Reset;
          end;

        procedure TCounter.Reset;
        begin
        end;
      SOLUTION
      placeholders: %w[tcounter reset],
      unchanged: %w[]
    )
  end

  def test_renames_operator_results
    assert_names(
      <<~SOLUTION,
        operator + (left, right: TPoint) total: TPoint;
        begin
        end;
      SOLUTION
      placeholders: %w[left right total],
      unchanged: %w[tpoint]
    )
  end

  def test_renames_properties
    assert_names(
      <<~SOLUTION,
        type
          TPerson = class
          private
            FName: string;
          public
            property Name: string read FName;
          end;
      SOLUTION
      placeholders: %w[tperson fname name],
      unchanged: %w[string]
    )
  end

  def test_renames_record_fields
    assert_names(
      <<~SOLUTION,
        type
          TPoint = record
            left, top: integer;
          end;
      SOLUTION
      placeholders: %w[tpoint left top],
      unchanged: %w[integer]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        type
          TCount = integer;
      SOLUTION
      placeholders: %w[tcount],
      unchanged: %w[integer]
    )
  end

  def test_renames_unit_names
    assert_names(
      <<~SOLUTION,
        unit Leap;

        interface

        implementation

        end.
      SOLUTION
      placeholders: %w[leap],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        procedure Show;
        var
          count: integer;
        begin
          count := 1;
        end;
      SOLUTION
      placeholders: %w[show count],
      unchanged: %w[integer]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        procedure Show;
        begin
          Writeln(IntToStr(1));
        end;
      SOLUTION
      placeholders: %w[show],
      unchanged: %w[writeln inttostr]
    )
  end
end
