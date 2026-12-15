require "test_helper"

class VBNetRepresentationRulesTest < RosettaTest
  track "vbnet"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      Module Maths
          Function Double( As
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              ' Adds
              Dim total = 1 ' one
              REM two
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Dim total = 1
          End Sub
      End Module
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = (left * right) / count
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = left * right / count
          End Sub
      End Module
    SAME
  end

  def test_ignores_colons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = 1 : count = 2
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 1
              count = 2
          End Sub
      End Module
    SAME
  end

  def test_ignores_else_if_spacing
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              If left Then
                  total = 1
              ElseIf right Then
                  total = 2
              End If
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              If left Then
                  total = 1
              Else If right Then
                  total = 2
              End If
          End Sub
      End Module
    SAME
  end

  def test_ignores_extra_brackets_around_an_argument
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              Show(((count)))
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Show((count))
          End Sub
      End Module
    SAME
  end

  def test_ignores_line_breaks_in_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = Add(left,
                  right)
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = Add(left, right)
          End Sub
      End Module
    SAME
  end

  def test_ignores_line_continuations
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = left + _
                  right
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = left + right
          End Sub
      End Module
    SAME
  end

  def test_ignores_square_brackets_around_names
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              Dim total = [Select] + 1
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Dim total = select + 1
          End Sub
      End Module
    SAME
  end

  def test_ignores_the_variable_after_next
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              For i = 1 To 3
                  total = i
              Next i
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              For i = 1 To 3
                  total = i
              Next
          End Sub
      End Module
    SAME
  end

  def test_ignores_then_after_if
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              If count > 1 Then
                  total = 1
              End If
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              If count > 1
                  total = 1
              End If
          End Sub
      End Module
    SAME
  end

  def test_keeps_a_leading_condition_apart_from_a_trailing_one
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Do While running
                  total = 1
              Loop
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Do
                  total = 1
              Loop While running
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_arguments_passed_by_value
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Show((count))
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Show(count)
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_array_ranks_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Dim grid As Integer(,)
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Dim grid As Integer()
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_as_new_apart_from_new
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Dim items As New List(Of Integer)
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Dim items = New List(Of Integer)
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              total = left - (right - count)
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = left - right - count
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_case_is_greater_apart_from_case_is_less
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Select Case count
                  Case Is > 1
                      total = 1
              End Select
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Select Case count
                  Case Is < 1
                      total = 1
              End Select
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_do_while_apart_from_do_until
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Do While running
                  total = 1
              Loop
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Do Until running
                  total = 1
              Loop
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_exit_do_apart_from_exit_sub
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Do
                  Exit Do
              Loop
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Do
                  Exit Sub
              Loop
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_exit_for_apart_from_continue_for
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              For Each item In items
                  Exit For
              Next
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              For Each item In items
                  Continue For
              Next
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_function_lambdas_apart_from_sub_lambdas
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Dim apply = Function(count) Show(count)
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Dim apply = Sub(count) Show(count)
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_key_fields_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              Dim person = New With {Key .Name = name}
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Dim person = New With {.Name = name}
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_redim_preserve_apart_from_redim
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              ReDim Preserve items(3)
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              ReDim items(3)
          End Sub
      End Module
    DIFFERENT
  end
end
