require "test_helper"

class ScalaTwoFerAnalysisTest < RosettaTest
  track "scala"
  exercise "two-fer"

  def test_allows_scala_2_syntax
    assert_comments [], <<~SOLUTION
      object Twofer {
        def twofer(name: String = "you"): String = {
          s"One for ${name}, one for me."
        }
      }
    SOLUTION
  end

  def test_empty_default
    assert_comments ["scala.two-fer.no_default_param (actionable)", "scala.two-fer.empty_default_param (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = ""): String = s"One for $name, one for me."
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String = s"One for $name, one for me."
    SOLUTION
  end

  def test_hard_codes_a_name_from_the_tests
    assert_comments ["scala.general.hard_coded_test_cases (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String =
          val alice = "Alice"
          s"One for $name, one for me."
    SOLUTION
  end

  def test_has_main_function
    assert_comments ["scala.general.has_main_function (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String = s"One for $name, one for me."
        def main(args: Array[String]): Unit = ()
    SOLUTION
  end

  def test_no_interpolation
    assert_comments ["scala.general.use_string_interpolate (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String = "One for " + name + ", one for me."
    SOLUTION
  end

  def test_no_return_type
    assert_comments ["scala.general.no_return_type (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you") = s"One for $name, one for me."
    SOLUTION
  end

  def test_overloads_with_brackets
    assert_comments ["scala.general.unnecessary_function (actionable)", "scala.two-fer.no_default_param (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(): String = twofer("you")
        def twofer(name: String): String = s"One for $name, one for me."
    SOLUTION
  end

  def test_overloads_without_brackets
    assert_comments ["scala.general.unnecessary_function (actionable)", "scala.two-fer.no_default_param (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer: String = twofer("you")
        def twofer(name: String): String = s"One for $name, one for me."
    SOLUTION
  end

  def test_prints_with_console
    assert_comments ["scala.general.do_not_write_to_console (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String =
          Console.print(name)
          s"One for $name, one for me."
    SOLUTION
  end

  def test_prints_with_println
    assert_comments ["scala.general.do_not_write_to_console (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String =
          println(name)
          s"One for $name, one for me."
    SOLUTION
  end

  def test_uses_do_while
    assert_comments ["scala.two-fer.no_loops (actionable)"], <<~SOLUTION
      object Twofer {
        def twofer(name: String = "you"): String = {
          do () while (false)
          s"One for $name, one for me."
        }
      }
    SOLUTION
  end

  def test_uses_for
    assert_comments ["scala.two-fer.no_loops (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String =
          for letter <- name do ()
          s"One for $name, one for me."
    SOLUTION
  end

  def test_uses_if
    assert_comments ["scala.two-fer.no_conditionals (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String = if name.isEmpty then s"One for you, one for me." else s"One for $name, one for me."
    SOLUTION
  end

  def test_uses_match
    assert_comments ["scala.two-fer.no_conditionals (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String = name match
          case "" => s"One for you, one for me."
          case _ => s"One for $name, one for me."
    SOLUTION
  end

  def test_uses_return
    assert_comments ["scala.general.unnecessary_return (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String = return s"One for $name, one for me."
    SOLUTION
  end

  def test_uses_while
    assert_comments ["scala.two-fer.no_loops (actionable)"], <<~SOLUTION
      object Twofer:
        def twofer(name: String = "you"): String =
          while false do ()
          s"One for $name, one for me."
    SOLUTION
  end
end
