require "test_helper"

class ScalaGeneralAnalysisTest < RosettaTest
  track "scala"

  def test_allows_a_method_that_contains_main
    assert_comments [], <<~SOLUTION
      object Bob:
        def response(statement: String): String = remain(statement)
        def remain(statement: String): String = "Whatever."
    SOLUTION
  end

  def test_allows_no_return_type
    assert_comments [], <<~SOLUTION
      object Bob:
        def response(statement: String) = "Whatever."
    SOLUTION
  end

  def test_allows_println_in_a_string
    assert_comments [], <<~SOLUTION
      object Bob:
        def response(statement: String): String = "println"
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      object Bob:
        def response(statement: String): String = if statement.trim.isEmpty then "Fine. Be that way!" else "Whatever."
    SOLUTION
  end

  def test_has_main_function
    assert_comments ["scala.general.has_main_function (actionable)"], <<~SOLUTION
      object Bob:
        def response(statement: String): String = "Whatever."
        def main(args: Array[String]): Unit = ()
    SOLUTION
  end

  def test_prints_with_console
    assert_comments ["scala.general.do_not_write_to_console (actionable)"], <<~SOLUTION
      object Bob:
        def response(statement: String): String =
          Console.println(statement)
          "Whatever."
    SOLUTION
  end

  def test_prints_with_print
    assert_comments ["scala.general.do_not_write_to_console (actionable)"], <<~SOLUTION
      object Bob:
        def response(statement: String): String =
          print(statement)
          "Whatever."
    SOLUTION
  end

  def test_prints_with_println
    assert_comments ["scala.general.do_not_write_to_console (actionable)"], <<~SOLUTION
      object Bob:
        def response(statement: String): String =
          println(statement)
          "Whatever."
    SOLUTION
  end

  def test_uses_return
    assert_comments ["scala.general.unnecessary_return (actionable)"], <<~SOLUTION
      object Bob:
        def response(statement: String): String = return "Whatever."
    SOLUTION
  end
end
