require "test_helper"

class PythonTwoFerAnalysisTest < RosettaTest
  track "python"
  exercise "two-fer"

  def test_allows_a_conditional_expression
    assert_comments [], <<~SOLUTION
      def two_fer(name="you"):
          return f"One for {name if name else 'you'}, one for me."
    SOLUTION
  end

  def test_allows_a_keyword_only_name
    assert_comments [], <<~SOLUTION
      def two_fer(*, name="you"):
          return f"One for {name}, one for me."
    SOLUTION
  end

  def test_allows_a_return_type_hint
    assert_comments [], <<~SOLUTION
      def two_fer(name="you") -> str:
          return f"One for {name}, one for me."
    SOLUTION
  end

  def test_allows_arithmetic
    assert_comments [], <<~SOLUTION
      def two_fer(name="you"):
          count = 1 + 2 % 3
          return f"One for {name}, one for me."
    SOLUTION
  end

  def test_allows_the_format_method
    assert_comments [], <<~SOLUTION
      def two_fer(name="you"):
          return "One for {}, one for me.".format(name)
    SOLUTION
  end

  def test_allows_type_hints
    assert_comments [], <<~SOLUTION
      def two_fer(name: str = "you") -> str:
          return f"One for {name}, one for me."
    SOLUTION
  end

  def test_concatenates_text_after_the_name
    assert_comments ["python.two-fer.simple_concat (actionable)"], <<~SOLUTION
      def two_fer(name="you"):
          return name + ", one for me."
    SOLUTION
  end

  def test_concatenates_text_before_the_name
    assert_comments ["python.two-fer.simple_concat (actionable)"], <<~SOLUTION
      def two_fer(name="you"):
          return "One for " + name
    SOLUTION
  end

  def test_default_argument_on_another_function
    assert_comments ["python.two-fer.no_def_arg (essential)"], <<~SOLUTION
      def greet(name="you"):
          return f"One for {name}, one for me."


      def two_fer(*names):
          return greet(*names)
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      def two_fer(name="you"):
          return f"One for {name}, one for me."
    SOLUTION
  end

  def test_no_default_argument
    assert_comments ["python.two-fer.no_def_arg (essential)"], <<~SOLUTION
      def two_fer(*names):
          return f"One for {names[0]}, one for me."
    SOLUTION
  end

  def test_uses_if_elif
    assert_comments ["python.two-fer.conditionals (actionable)"], <<~SOLUTION
      def two_fer(name=None):
          if name is None:
              name = "you"
          elif name == "":
              name = "you"
          return f"One for {name}, one for me."
    SOLUTION
  end

  def test_uses_if_else
    assert_comments ["python.two-fer.conditionals (actionable)"], <<~SOLUTION
      def two_fer(name=None):
          if name is None:
              return "One for you, one for me."
          else:
              return f"One for {name}, one for me."
    SOLUTION
  end

  def test_uses_if
    assert_comments ["python.two-fer.conditionals (actionable)"], <<~SOLUTION
      def two_fer(name=None):
          if name is None:
              name = "you"
          return f"One for {name}, one for me."
    SOLUTION
  end

  def test_uses_percent_formatting_with_a_tuple
    assert_comments ["python.two-fer.percent_formatting (actionable)"], <<~SOLUTION
      def two_fer(name="you"):
          return "One for %s, one for me." % (name,)
    SOLUTION
  end

  def test_uses_percent_formatting
    assert_comments ["python.two-fer.percent_formatting (actionable)"], <<~SOLUTION
      def two_fer(name="you"):
          return "One for %s, one for me." % name
    SOLUTION
  end
end
