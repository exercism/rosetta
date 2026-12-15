require "test_helper"

class ElmBettysBikeShopAnalysisTest < RosettaTest
  track "elm"
  exercise "bettys-bike-shop"

  def test_allows_import_of_string_as_an_alias
    assert_comments [], <<~SOLUTION
      import String as S


      penceToPounds : Int -> Float
      penceToPounds pence =
          toFloat pence / 100
    SOLUTION
  end

  def test_allows_import_of_string_with_exposing
    assert_comments [], <<~SOLUTION
      import String exposing (fromFloat)


      penceToPounds : Int -> Float
      penceToPounds pence =
          toFloat pence / 100
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      import String


      penceToPounds : Int -> Float
      penceToPounds pence =
          toFloat pence / 100


      poundsToString : Float -> String
      poundsToString pounds =
          "£" ++ String.fromFloat pounds
    SOLUTION
  end

  def test_function_without_signature
    assert_comments ["elm.bettys-bike-shop.use_signature (essential)"], <<~SOLUTION
      import String


      poundsToString pounds =
          "£" ++ String.fromFloat pounds
    SOLUTION
  end

  def test_no_import_of_string
    assert_comments ["elm.bettys-bike-shop.import_string (essential)"], <<~SOLUTION
      penceToPounds : Int -> Float
      penceToPounds pence =
          toFloat pence / 100
    SOLUTION
  end
end
