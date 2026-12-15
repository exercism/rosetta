require "test_helper"

class FreePascalSnippetRulesTest < RosettaTest
  track "free-pascal"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const One = 1;



      const Two = 2;
    SOLUTION
      const One = 1;

      const Two = 2;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const
        Url = 'http://exercism.org';
        Open = '{ not a comment }';
    SOLUTION
      const
        Url = 'http://exercism.org';
        Open = '{ not a comment }';
    SNIPPET
  end

  def test_removes_brace_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      { Says one }
      function One: integer;
      begin
        Result := 1; { the answer }
      end;
    SOLUTION
      function One: integer;
      begin
        Result := 1;
      end;
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Says one
      function One: integer;
      begin
        Result := 1; // the answer
      end;
    SOLUTION
      function One: integer;
      begin
        Result := 1;
      end;
    SNIPPET
  end

  def test_removes_compiler_directives_inside_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function One: integer;
      begin
        {$R+}
        Result := 1;
      end;
    SOLUTION
      function One: integer;
      begin
        Result := 1;
      end;
    SNIPPET
  end

  def test_removes_compiler_directives
    assert_snippet <<~SOLUTION, <<~SNIPPET
      unit Leap;

      {$mode ObjFPC}{$H+}

      interface

      implementation

      end.
    SOLUTION
      unit Leap;

      interface

      implementation

      end.
    SNIPPET
  end

  def test_removes_paren_star_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (* Says one *)
      function One: integer;
      begin
        Result := 1; (* the answer *)
      end;
    SOLUTION
      function One: integer;
      begin
        Result := 1;
      end;
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      const One = 1;


    SOLUTION
      const One = 1;
    SNIPPET
  end

  def test_leap_with_comments_and_directives
    assert_snippet <<~SOLUTION, <<~SNIPPET
      { Leap years }
      unit Leap;

      {$mode ObjFPC}{$H+}

      interface

      (* Says if a year is a leap year. *)
      function IsLeap(year: integer): boolean;

      implementation

      function IsLeap(year: integer): boolean;
      begin
        {$R+}
        Result := (year mod 4 = 0) and ((year mod 100 <> 0) or (year mod 400 = 0)); // the rule
      end;

      end.
    SOLUTION
      unit Leap;

      interface

      function IsLeap(year: integer): boolean;

      implementation

      function IsLeap(year: integer): boolean;
      begin
        Result := (year mod 4 = 0) and ((year mod 100 <> 0) or (year mod 400 = 0));
      end;

      end.
    SNIPPET
  end

  def test_greeting_with_comments_and_directives
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greetings


      const
        Url = 'http://exercism.org'; { the site }
        Open = '(* not a comment *)';



      procedure Show;
      begin
        Writeln(Url); { show it }
      end;

    SOLUTION
      const
        Url = 'http://exercism.org';
        Open = '(* not a comment *)';

      procedure Show;
      begin
        Writeln(Url);
      end;
    SNIPPET
  end
end
