require "test_helper"

class GoGeneralAnalysisTest < RosettaTest
  track "go"

  def test_allows_an_error_with_a_message
    assert_comments [], <<~SOLUTION
      func Check(count int) error {
      	if count < 0 {
      		return errors.New("count is negative")
      	}
      	return nil
      }
    SOLUTION
  end

  def test_allows_assigning_a_value_that_reads_the_variable
    assert_comments [], <<~SOLUTION
      func Count(items []string) int {
      	var count int
      	count = count + len(items)
      	return count + 1
      }
    SOLUTION
  end

  def test_allows_checking_for_a_length_above_zero
    assert_comments [], <<~SOLUTION
      func Greet(items []int) string {
      	if len(items) > 0 {
      		return "Hello"
      	}
      	return ""
      }
    SOLUTION
  end

  def test_allows_formatting_an_error_with_a_parameter
    assert_comments [], <<~SOLUTION
      func Check(count int) error {
      	if count < 0 {
      		return fmt.Errorf("count %d is negative", count)
      	}
      	return nil
      }
    SOLUTION
  end

  def test_allows_taking_the_length_of_a_slice
    assert_comments [], <<~SOLUTION
      func Greet(items []string) string {
      	if len(items) == 0 {
      		return "Hello, you"
      	}
      	return "Hello"
      }
    SOLUTION
  end

  def test_allows_taking_the_length_of_an_unknown_value
    assert_comments [], <<~SOLUTION
      func Greet(name string) string {
      	who := pick(name)
      	if len(who) == 0 {
      		return "Hello, you"
      	}
      	return "Hello, " + who
      }
    SOLUTION
  end

  def test_allows_taking_the_length_of_runes
    assert_comments [], <<~SOLUTION
      func Greet(name string) string {
      	runes := []rune(name)
      	if len(runes) == 0 {
      		return "Hello, you"
      	}
      	return "Hello, " + name
      }
    SOLUTION
  end

  def test_assigns_a_variable_after_declaring_it
    assert_comments [["go.general.use_variable_assignment (actionable)", { name: "count" }]], <<~SOLUTION
      func Count(items []string) int {
      	var count int
      	count = len(items)
      	return count
      }
    SOLUTION
  end

  def test_assigns_a_variable_with_a_value_after_declaring_it
    assert_comments [["go.general.use_variable_assignment (actionable)", { name: "count" }]], <<~SOLUTION
      func Count(items []string) int {
      	var count = 0
      	count = len(items)
      	return count + 1
      }
    SOLUTION
  end

  def test_checks_for_a_length_below_one
    assert_comments ["go.general.length_smaller_zero_impossible (actionable)"], <<~SOLUTION
      func Greet(items []int) string {
      	if len(items) < 1 {
      		return ""
      	}
      	return "Hello"
      }
    SOLUTION
  end

  def test_checks_for_a_length_below_zero
    assert_comments ["go.general.length_smaller_zero_impossible (actionable)"], <<~SOLUTION
      func Greet(items []int) string {
      	if len(items) <= 0 {
      		return ""
      	}
      	return "Hello"
      }
    SOLUTION
  end

  def test_compares_with_strings_compare
    assert_comments ["go.general.strings_compare_used (actionable)"], <<~SOLUTION
      func Greet(name string) string {
      	if strings.Compare(name, "") == 0 {
      		return "Hello, you"
      	}
      	return "Hello, " + name
      }
    SOLUTION
  end

  def test_defines_a_custom_error
    assert_comments ["go.general.custom_error_created (informative)"], <<~SOLUTION
      type NegativeError struct{}

      func (err NegativeError) Error() string {
      	return "count is negative"
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      func Greet(name string) string {
      	if name == "" {
      		return "Hello, you"
      	}
      	return "Hello, " + name
      }
    SOLUTION
  end

  def test_formats_an_error_without_a_parameter
    assert_comments ["go.general.fmt_errorf_without_parameter (actionable)"], <<~SOLUTION
      func Check(count int) error {
      	if count < 0 {
      		return fmt.Errorf("count is negative")
      	}
      	return nil
      }
    SOLUTION
  end

  def test_omits_the_error_message
    assert_comments ["go.general.omitted_error_message (actionable)"], <<~SOLUTION
      func Check(count int) error {
      	if count < 0 {
      		return errors.New("")
      	}
      	return nil
      }
    SOLUTION
  end

  def test_puts_zero_before_the_length_of_a_string
    assert_comments [["go.general.taking_length_of_string_to_check_empty (actionable)", { name: "name" }]], <<~SOLUTION
      func Greet(name string) string {
      	if 0 == len(name) {
      		return "Hello, you"
      	}
      	return "Hello, " + name
      }
    SOLUTION
  end

  def test_returns_a_typed_var_straight_away
    assert_comments [["go.general.remove_extra_variable (actionable)", { name: "greeting" }]], <<~SOLUTION
      func Greet(name string) string {
      	var greeting string = "Hello, " + name
      	return greeting
      }
    SOLUTION
  end

  def test_returns_a_var_straight_away
    assert_comments [["go.general.remove_extra_variable (actionable)", { name: "greeting" }]], <<~SOLUTION
      func Greet(name string) string {
      	var greeting = "Hello, " + name
      	return greeting
      }
    SOLUTION
  end

  def test_returns_a_variable_straight_away
    assert_comments [["go.general.remove_extra_variable (actionable)", { name: "greeting" }]], <<~SOLUTION
      func Greet(name string) string {
      	greeting := "Hello, " + name
      	return greeting
      }
    SOLUTION
  end

  def test_takes_the_length_of_a_copy_of_a_string
    assert_comments [["go.general.taking_length_of_string_to_check_empty (actionable)", { name: "who" }]], <<~SOLUTION
      func Greet(name string) string {
      	who := name
      	if len(who) == 0 {
      		return "Hello, you"
      	}
      	return "Hello, " + who
      }
    SOLUTION
  end

  def test_takes_the_length_of_a_slice_of_a_string
    assert_comments [["go.general.taking_length_of_string_to_check_empty (actionable)", { name: "rest" }]], <<~SOLUTION
      func Greet(name string) string {
      	rest := name[1:]
      	if len(rest) == 0 {
      		return "Hello, you"
      	}
      	return "Hello, " + rest
      }
    SOLUTION
  end

  def test_takes_the_length_of_a_string_above_zero
    assert_comments [["go.general.taking_length_of_string_to_check_empty (actionable)", { name: "name" }]], <<~SOLUTION
      func Greet(name string) string {
      	if len(name) > 0 {
      		return "Hello, " + name
      	}
      	return "Hello, you"
      }
    SOLUTION
  end

  def test_takes_the_length_of_a_string
    assert_comments [["go.general.taking_length_of_string_to_check_empty (actionable)", { name: "name" }]], <<~SOLUTION
      func Greet(name string) string {
      	if len(name) == 0 {
      		return "Hello, you"
      	}
      	return "Hello, " + name
      }
    SOLUTION
  end

  def test_takes_the_length_of_a_trimmed_string
    expected = [
      "go.general.strings_trim_space_used (actionable)",
      ["go.general.taking_length_of_string_to_check_empty (actionable)", { name: "name" }]
    ]
    assert_comments expected, <<~SOLUTION
      func Greet(name string) string {
      	if len(strings.TrimSpace(name)) == 0 {
      		return "Hello, you"
      	}
      	return "Hello, " + name
      }
    SOLUTION
  end

  def test_trims_space
    assert_comments ["go.general.strings_trim_space_used (actionable)"], <<~SOLUTION
      func Greet(name string) string {
      	return "Hello, " + strings.TrimSpace(name)
      }
    SOLUTION
  end
end
