require "test_helper"

class FreePascalRepresentationRulesTest < RosettaTest
  track "free-pascal"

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
      {$mode ObjFPC}{$H+}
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
      unit Leap;

      interface

      implementation

      uses SysUtils, Math;

      end.
    SOLUTION
      unit Leap;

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

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      function Total(left, right, extra: integer): integer;
      begin
        Result := (left + right) + extra;
      end;
    SOLUTION
      function Total(left, right, extra: integer): integer;
      begin
        Result := left + right + extra;
      end;
    SAME
  end

  def test_ignores_case_of_library_names
    assert_same_representation <<~SOLUTION, <<~SAME
      procedure Show;
      begin
        Writeln(IntToStr(1));
      end;
    SOLUTION
      procedure Show;
      begin
        writeln(inttostr(1));
      end;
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

  def test_ignores_character_codes_between_pieces
    assert_same_representation <<~SOLUTION, <<~'SAME'
      const Lines = 'a'#10'b';
    SOLUTION
      const Lines = 'a'#$0A'b';
    SAME
  end

  def test_ignores_character_codes
    assert_same_representation <<~SOLUTION, <<~SAME
      const Letter = #65;
    SOLUTION
      const Letter = 'A';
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

  def test_ignores_hexadecimal_character_codes
    assert_same_representation <<~'SOLUTION', <<~SAME
      const Letter = #$41;
    SOLUTION
      const Letter = 'A';
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const Limit = $1F;
    SOLUTION
      const Limit = 31;
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      procedure Show;
      begin
        Run;
        Stop;
      end;
    SOLUTION
      procedure Show; begin Run; Stop end;
    SAME
  end

  def test_ignores_left_shift_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      function Double(count: integer): integer;
      begin
        Result := count << 1;
      end;
    SOLUTION
      function Double(count: integer): integer;
      begin
        Result := count shl 1;
      end;
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const Limit = &17;
    SOLUTION
      const Limit = 15;
    SAME
  end

  def test_ignores_otherwise_in_case
    assert_same_representation <<~SOLUTION, <<~SAME
      procedure Show(count: integer);
      begin
        case count of
          1: Run;
          otherwise Stop;
        end;
      end;
    SOLUTION
      procedure Show(count: integer);
      begin
        case count of
          1: Run;
          else Stop;
        end;
      end;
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

  def test_ignores_shift_spellings
    assert_same_representation <<~SOLUTION, <<~SAME
      function Half(count: integer): integer;
      begin
        Result := count >> 1;
      end;
    SOLUTION
      function Half(count: integer): integer;
      begin
        Result := count shr 1;
      end;
    SAME
  end

  def test_ignores_spaces_after_minus
    assert_same_representation <<~SOLUTION, <<~SAME
      const Offset = -1;
    SOLUTION
      const Offset = - 1;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      const Half = 0.50;
    SOLUTION
      const Half = 0.5;
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function Total(left, right, extra: integer): integer;
      begin
        Result := (left + right) * extra;
      end;
    SOLUTION
      function Total(left, right, extra: integer): integer;
      begin
        Result := left + right * extra;
      end;
    DIFFERENT
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const Greeting = 'Hello';
    SOLUTION
      const Greeting = 'hello';
    DIFFERENT
  end

  def test_keeps_character_codes_above_127_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const Letter = #200;
    SOLUTION
      const Letter = #201;
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const Greeting = '// hello';
    SOLUTION
      const Greeting = '// goodbye';
    DIFFERENT
  end

  def test_keeps_div_apart_from_slash
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function Half(count: integer): integer;
      begin
        Result := count div 2;
      end;
    SOLUTION
      function Half(count: integer): integer;
      begin
        Result := count / 2;
      end;
    DIFFERENT
  end

  def test_keeps_else_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      procedure Show(ready: boolean);
      begin
        if ready then Run else Stop;
      end;
    SOLUTION
      procedure Show(ready: boolean);
      begin
        if ready then Run;
        Stop;
      end;
    DIFFERENT
  end

  def test_keeps_except_apart_from_finally
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      procedure Show;
      begin
        try
          Run;
        except
          Stop;
        end;
      end;
    SOLUTION
      procedure Show;
      begin
        try
          Run;
        finally
          Stop;
        end;
      end;
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const Limit = 1;
    SOLUTION
      const Limit = 1.0;
    DIFFERENT
  end

  def test_keeps_negative_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const Offset = -1;
    SOLUTION
      const Offset = 1;
    DIFFERENT
  end

  def test_keeps_out_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      procedure Show(count: integer);
      begin
      end;
    SOLUTION
      procedure Show(out count: integer);
      begin
      end;
    DIFFERENT
  end

  def test_keeps_strings_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const Digit = '1';
    SOLUTION
      const Digit = 1;
    DIFFERENT
  end

  def test_keeps_to_apart_from_downto
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      procedure Show;
      var i: integer;
      begin
        for i := 1 to 3 do Run;
      end;
    SOLUTION
      procedure Show;
      var i: integer;
      begin
        for i := 3 downto 1 do Run;
      end;
    DIFFERENT
  end

  def test_keeps_true_apart_from_false
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function Yes: boolean;
      begin
        Result := true;
      end;
    SOLUTION
      function Yes: boolean;
      begin
        Result := false;
      end;
    DIFFERENT
  end

  def test_keeps_var_and_const_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      procedure Show(var count: integer);
      begin
      end;
    SOLUTION
      procedure Show(const count: integer);
      begin
      end;
    DIFFERENT
  end
end
