require "test_helper"

class KotlinTwoFerAnalysisTest < RosettaTest
  track "kotlin"
  exercise "two-fer"

  def test_allows_a_call_on_the_result
    assert_comments [], <<~SOLUTION
      fun twofer(name: String = "you") = "One for $name, one for me.".trim()
    SOLUTION
  end

  def test_allows_braces_around_the_name_in_the_template
    assert_comments [], <<~SOLUTION
      fun twofer(name: String = "you"): String = "One for ${name}, one for me."
    SOLUTION
  end

  def test_allows_no_return_type
    assert_comments [], <<~SOLUTION
      fun twofer(name: String = "you") = "One for $name, one for me."
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      fun twofer(name: String = "you"): String = "One for $name, one for me."
    SOLUTION
  end

  def test_has_a_default_that_is_a_constant
    assert_comments ["kotlin.two_fer.wrong_default_value (actionable)"], <<~SOLUTION
      const val YOU = "you"

      fun twofer(name: String = YOU): String = "One for $name, one for me."
    SOLUTION
  end

  def test_has_a_default_that_is_a_template
    assert_comments ["kotlin.two_fer.wrong_default_value (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you$suffix"): String = "One for $name, one for me."
    SOLUTION
  end

  def test_has_a_nullable_parameter
    assert_comments ["kotlin.two_fer.use_nullable_type (actionable)"], <<~SOLUTION
      fun twofer(name: String? = "you"): String = "One for $name, one for me."
    SOLUTION
  end

  def test_has_two_functions
    assert_comments ["kotlin.two_fer.too_many_function (actionable)"], <<~SOLUTION
      fun twofer(name: String): String = "One for $name, one for me."
      fun twofer(): String = twofer("you")
    SOLUTION
  end

  def test_has_two_parameters
    assert_comments ["kotlin.two_fer.wrong_param (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you", other: Int = 0): String = "One for $name, one for me."
    SOLUTION
  end

  def test_uses_a_default_other_than_you
    assert_comments ["kotlin.two_fer.wrong_default_value (actionable)"], <<~SOLUTION
      fun twofer(name: String = "blue"): String = "One for ${name.replace("blue", "you")}, one for me."
    SOLUTION
  end

  def test_uses_do_while
    assert_comments ["kotlin.two_fer.use_loop (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you"): String = run {
          do {} while (false)
          "One for $name, one for me."
      }
    SOLUTION
  end

  def test_uses_for
    assert_comments ["kotlin.two_fer.use_loop (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you"): String = run {
          for (index in 1..2) {}
          "One for $name, one for me."
      }
    SOLUTION
  end

  def test_uses_if
    assert_comments ["kotlin.two_fer.use_condition (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you"): String = if (name.isEmpty()) "" else "One for $name, one for me."
    SOLUTION
  end

  def test_uses_plus
    assert_comments ["kotlin.two_fer.no_string_template (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you"): String = "One for " + name + ", one for me."
    SOLUTION
  end

  def test_uses_return
    assert_comments ["kotlin.two_fer.no_need_return (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you"): String {
          return "One for $name, one for me."
      }
    SOLUTION
  end

  def test_uses_string_format
    assert_comments ["kotlin.two_fer.no_string_template (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you"): String = String.format("One for %s, one for me.", name)
    SOLUTION
  end

  def test_uses_when
    assert_comments ["kotlin.two_fer.use_condition (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you"): String = when (name) {
          else -> "One for $name, one for me."
      }
    SOLUTION
  end

  def test_uses_while
    assert_comments ["kotlin.two_fer.use_loop (actionable)"], <<~SOLUTION
      fun twofer(name: String = "you"): String = run {
          while (false) {}
          "One for $name, one for me."
      }
    SOLUTION
  end
end
