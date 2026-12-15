require "test_helper"

class VBNetRepresentationNamesTest < RosettaTest
  track "vbnet"

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        Module Maths
            Function Shout(text As String) As String
                Return text.ToUpper()
            End Function
        End Module
      SOLUTION
      placeholders: %w[maths shout text],
      unchanged: %w[toupper]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        Module Maths
            Function Shout(text As String) As String
                Return String.Join(",", text.Split(" "c).Reverse())
            End Function
        End Module
      SOLUTION
      placeholders: %w[maths shout text],
      unchanged: %w[String join split reverse]
    )
  end

  def test_renames_aggregate_variables
    assert_names(
      <<~SOLUTION,
        Module Maths
            Sub Run()
                Dim sizes = From word In {"a"} Group By word Into total = Sum(1)
            End Sub
        End Module
      SOLUTION
      placeholders: %w[maths run sizes word total],
      unchanged: %w[sum]
    )
  end

  def test_renames_classes_fields_and_properties
    assert_names(
      <<~SOLUTION,
        Class Counter
            Private total As Integer
            Public Property Count As Integer
        End Class
      SOLUTION
      placeholders: %w[counter total count],
      unchanged: []
    )
  end

  def test_renames_custom_events
    assert_names(
      <<~SOLUTION,
        Class Counter
            Public Custom Event Changed As EventHandler
                AddHandler(handler As EventHandler)
                End AddHandler
                RemoveHandler(handler As EventHandler)
                End RemoveHandler
                RaiseEvent(sender As Object, e As EventArgs)
                End RaiseEvent
            End Event
        End Class
      SOLUTION
      placeholders: %w[counter changed handler sender e],
      unchanged: %w[eventhandler eventargs]
    )
  end

  def test_renames_declared_functions
    assert_names(
      <<~SOLUTION,
        Module Maths
            Declare Function Beep Lib "kernel32" () As Integer
        End Module
      SOLUTION
      placeholders: %w[maths beep],
      unchanged: []
    )
  end

  def test_renames_delegates
    assert_names(
      <<~SOLUTION,
        Module Maths
            Delegate Function Apply(count As Integer) As Integer
        End Module
      SOLUTION
      placeholders: %w[maths apply count],
      unchanged: []
    )
  end

  def test_renames_enums_and_members
    assert_names(
      <<~SOLUTION,
        Enum Colour
            Red
            Blue
        End Enum
      SOLUTION
      placeholders: %w[colour red blue],
      unchanged: []
    )
  end

  def test_renames_events
    assert_names(
      <<~SOLUTION,
        Class Counter
            Public Event Changed()
        End Class
      SOLUTION
      placeholders: %w[counter changed],
      unchanged: []
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        Module Maths
            Sub Run()
                Try
                    Show(1)
                Catch problem As Exception
                    Show(problem)
                End Try
            End Sub
        End Module
      SOLUTION
      placeholders: %w[maths run problem],
      unchanged: %w[show exception]
    )
  end

  def test_renames_for_variables
    assert_names(
      <<~SOLUTION,
        Module Maths
            Sub Run()
                For i = 1 To 3
                    Show(i)
                Next
            End Sub
        End Module
      SOLUTION
      placeholders: %w[maths run i],
      unchanged: %w[show]
    )
  end

  def test_renames_foreach_variables
    assert_names(
      <<~SOLUTION,
        Module Maths
            Sub Run()
                For Each item In {1, 2}
                    Show(item)
                Next
            End Sub
        End Module
      SOLUTION
      placeholders: %w[maths run item],
      unchanged: %w[show]
    )
  end

  def test_renames_interfaces_and_signatures
    assert_names(
      <<~SOLUTION,
        Interface IShape
            Function Area() As Double
            ReadOnly Property Sides As Integer
        End Interface
      SOLUTION
      placeholders: %w[ishape area sides],
      unchanged: []
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        Module Maths
            Sub Run()
        retry:
                GoTo retry
            End Sub
        End Module
      SOLUTION
      placeholders: %w[maths run retry],
      unchanged: []
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        Module Maths
            Sub Run()
                Dim total = 0
                total += 1
            End Sub
        End Module
      SOLUTION
      placeholders: %w[maths run total],
      unchanged: []
    )
  end

  def test_renames_modules_and_functions
    assert_names(
      <<~SOLUTION,
        Module Maths
            Function Double(count As Integer) As Integer
                Return count * 2
            End Function
        End Module
      SOLUTION
      placeholders: %w[maths double count],
      unchanged: []
    )
  end

  def test_renames_namespaces
    assert_names(
      <<~SOLUTION,
        Namespace Shop
            Module Counter
            End Module
        End Namespace
      SOLUTION
      placeholders: %w[shop counter],
      unchanged: []
    )
  end

  def test_renames_query_variables
    assert_names(
      <<~SOLUTION,
        Module Maths
            Sub Run()
                Dim sizes = From word In {"a"} Let size = word.Length Select size
            End Sub
        End Module
      SOLUTION
      placeholders: %w[maths run sizes word size],
      unchanged: %w[length]
    )
  end

  def test_renames_structures
    assert_names(
      <<~SOLUTION,
        Structure Point
            Public Left As Integer
        End Structure
      SOLUTION
      placeholders: %w[point left],
      unchanged: []
    )
  end

  def test_renames_tuple_elements
    assert_names(
      <<~SOLUTION,
        Module Maths
            Sub Run()
                Dim pair As (count As Integer, name As String)
            End Sub
        End Module
      SOLUTION
      placeholders: %w[maths run pair count name],
      unchanged: []
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        Class Box(Of Item)
        End Class
      SOLUTION
      placeholders: %w[box item],
      unchanged: []
    )
  end
end
