require "test_helper"

class DelphiRepresentationRulesTest < RosettaTest
  track "delphi"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      procedure Show(;
      begin
      end;
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Shows the count
      procedure Show; { runs }
      begin
        Run; (* once *)
      end;
    SOLUTION
      procedure Show;
      begin
        Run;
      end;
    SAME
  end

  def test_drops_compiler_directives
    assert_same_representation <<~SOLUTION, <<~SAME
      {$R *.res}
      procedure Show;
      begin
        Run;
      end;
    SOLUTION
      procedure Show;
      begin
        Run;
      end;
    SAME
  end

  def test_drops_uses
    assert_same_representation <<~SOLUTION, <<~SAME
      unit uLeap;

      interface

      implementation

      uses
        System.SysUtils, System.Math;

      end.
    SOLUTION
      unit uLeap;

      interface

      implementation

      end.
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const Limit = %11;
    SOLUTION
      const Limit = 3;
    SAME
  end

  def test_ignores_case
    assert_same_representation <<~SOLUTION, <<~SAME
      FUNCTION Greet(Name: String): String;
      BEGIN
        Result := Name;
      END;
    SOLUTION
      function greet(name: string): string;
      begin
        result := name;
      end;
    SAME
  end

  def test_ignores_digit_separators_in_hexadecimal
    assert_same_representation <<~SOLUTION, <<~SAME
      const Mask = $FF_FF;
    SOLUTION
      const Mask = $FFFF;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      const Limit = 1_000_000;
    SOLUTION
      const Limit = 1000000;
    SAME
  end

  def test_ignores_doubled_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      const Word = 'it''s';
    SOLUTION
      const Word = 'it'#39's';
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      const Rate = 1e3;
    SOLUTION
      const Rate = 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const Limit = $1F;
    SOLUTION
      const Limit = 31;
    SAME
  end

  def test_ignores_semicolon_before_end
    assert_same_representation <<~SOLUTION, <<~SAME
      procedure Show;
      begin
        Run;
        Stop;
      end;
    SOLUTION
      procedure Show;
      begin
        Run;
        Stop
      end;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      const Rate = 1.50;
    SOLUTION
      const Rate = 1.5;
    SAME
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const Greeting = 'Hello';
    SOLUTION
      const Greeting = 'hello';
    DIFFERENT
  end

  def test_keeps_inline_variables_apart_from_declared_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function Total: Integer;
      begin
        var count := 1;
        Result := count;
      end;
    SOLUTION
      function Total: Integer;
      var
        count: Integer;
      begin
        count := 1;
        Result := count;
      end;
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function Next(count: Integer): Integer;
      begin
        Result := count + 1;
      end;
    SOLUTION
      function Next(count: Integer): Integer;
      begin
        Result := count - 1;
      end;
    DIFFERENT
  end
end
