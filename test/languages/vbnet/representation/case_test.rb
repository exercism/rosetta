require "test_helper"

class VBNetRepresentationCaseTest < RosettaTest
  track "vbnet"

  def test_ignores_case_after_select
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              Select Case count
                  Case 1
                      total = 1
              End Select
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Select count
                  Case 1
                      total = 1
              End Select
          End Sub
      End Module
    SAME
  end

  def test_ignores_case_of_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              IF count > 1 THEN
                  RETURN
              END IF
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              If count > 1 Then
                  Return
              End If
          End Sub
      End Module
    SAME
  end

  def test_ignores_case_of_names
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              Dim Total = SUM(Values)
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              Dim total = sum(values)
          End Sub
      End Module
    SAME
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              text = "a"
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              text = "A"
          End Sub
      End Module
    DIFFERENT
  end
end
