require "test_helper"

class VBNetRepresentationStringsTest < RosettaTest
  track "vbnet"

  def test_ignores_typographic_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              text = "say ""hi"""
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              text = “say ““hi”””
          End Sub
      End Module
    SAME
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              text = "a"c
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              text = "a"
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_escaped_braces_apart_from_interpolation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              text = $"{{count}}"
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              text = $"{count}"
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_interpolation_formats_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              text = $"{count:X}"
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              text = $"{count:x}"
          End Sub
      End Module
    DIFFERENT
  end
end
