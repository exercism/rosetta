require "test_helper"

class DelphiTest < RosettaTest
  track "delphi"

  def test_comments_directives_and_layout_are_ignored
    assert_same_representation unit("{$R *.res}\n// Says one.\nfunction F: Integer; { one }\nbegin\n  Result := 1; (* one *)\nend;"),
      unit("function F: Integer; begin Result := 1 end;")
  end

  def test_uses_clauses_are_dropped
    assert_same_representation unit("uses\n  System.SysUtils, System.Math;\nfunction F: Integer; begin Result := 1 end;"),
      unit("function F: Integer; begin Result := 1 end;")
  end

  def test_names_the_solution_defines_are_renamed
    assert_same_representation unit("function IsLeap(Year: Integer): Boolean; begin Result := Year mod 4 = 0 end;"),
      unit("function LeapYear(Y: Integer): Boolean; begin Result := Y mod 4 = 0 end;")
  end

  def test_inline_variables_are_renamed
    assert_same_representation unit("function F: Integer; begin var Count := 0; var Sum: Integer := 1; Result := Count + Sum end;"),
      unit("function F: Integer; begin var N := 0; var T: Integer := 1; Result := N + T end;")
  end

  def test_digit_separators_are_ignored
    assert_same_representation unit("function F: Integer; begin Result := 1_000_000 + $FF_FF end;"),
      unit("function F: Integer; begin Result := 1000000 + $FFFF end;")
  end

  def test_the_variable_of_a_for_in_loop_is_renamed
    assert_same_representation unit("procedure P(S: string); begin for var C: Char in S do Write(C) end;"),
      unit("procedure P(T: string); begin for var X: Char in T do Write(X) end;")
  end

  def test_the_case_of_keywords_and_names_is_ignored
    assert_same_representation unit("FUNCTION F: INTEGER; BEGIN RESULT := Length('Ab') END;"),
      unit("function f: integer; begin result := length('Ab') end;")
  end

  def test_names_from_outside_are_kept
    refute_same_representation unit("function F(S: string): string; begin Result := UpperCase(S) end;"),
      unit("function F(S: string): string; begin Result := LowerCase(S) end;")
  end

  def test_things_that_must_stay_apart
    refute_same_representation unit("function F(A: Integer): Integer; begin Result := A + 1 end;"),
      unit("function F(A: Integer): Integer; begin Result := A - 1 end;")
    refute_same_representation unit("function F: string; begin Result := 'Ab' end;"),
      unit("function F: string; begin Result := 'ab' end;")
    refute_same_representation unit("function F: Integer; begin var X := 1; Result := X end;"),
      unit("function F: Integer; var X: Integer; begin X := 1; Result := X end;")
  end

  def test_a_solution_that_does_not_parse_gets_basics_representation
    assert_basic_representation unit("function F: Integer; begin Result := (1 end;")
  end

  private
  def unit(code) = "unit uSolution;\n\ninterface\n\nimplementation\n\n#{code}\n\nend.\n"
end
