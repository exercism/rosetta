require "test_helper"

class GoTwoFerAnalysisTest < RosettaTest
  track "go"
  exercise "two-fer"

  def test_builds_the_sentence_twice
    assert_comments ["go.two-fer.find_minimal_conditional (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "fmt"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		return fmt.Sprintf("One for you, one for me.")
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end

  def test_concatenates_with_plus
    assert_comments ["go.two-fer.plus_used_for_concatenation (informative)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return "One for " + name + ", one for me."
      }
    SOLUTION
  end

  def test_copies_the_parameter
    assert_comments ["go.two-fer.extra_name_variable_created (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "fmt"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	who := name
      	if who == "" {
      		who = "you"
      	}
      	return fmt.Sprintf("One for %s, one for me.", who)
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "fmt"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end

  def test_hard_codes_a_name
    assert_comments ["go.two-fer.work_with_any_provided_name (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "fmt"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "Alice" {
      		name = "Alice"
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end

  def test_has_no_function_comment
    expected = [
      "go.two-fer.missing_function_comment (actionable)",
      "go.general.section_about_comments (informative)"
    ]
    assert_comments expected, <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "fmt"

      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end

  def test_has_no_package_comment
    expected = [
      "go.two-fer.missing_package_comment (actionable)",
      "go.general.section_about_comments (informative)"
    ]
    assert_comments expected, <<~SOLUTION
      package twofer

      import "fmt"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end

  def test_has_no_share_with_function
    expected = [
      "go.two-fer.missing_package_comment (actionable)",
      "go.two-fer.missing_function_comment (actionable)",
      "go.general.section_about_comments (informative)"
    ]
    assert_comments expected, <<~SOLUTION
      package twofer

      func Greet(name string) string {
      	return name
      }
    SOLUTION
  end

  def test_joins_with_strings_join
    assert_comments ["go.two-fer.strings_join_used_for_concatenation (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "strings"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return strings.Join([]string{"One for", name, "one for me."}, " ")
      }
    SOLUTION
  end

  def test_leaves_in_stub_comments
    assert_comments ["go.two-fer.replace_stub_comments (actionable)"], <<~SOLUTION
      // Package twofer should have a package comment that summarizes what it's about.
      package twofer

      import "fmt"

      // ShareWith should have a comment documenting it.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end

  def test_starts_the_function_comment_with_another_word
    assert_comments ["go.two-fer.wrong_function_comment (actionable)", "go.general.section_about_comments (informative)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "fmt"

      // It shares.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end

  def test_starts_the_package_comment_with_another_word
    assert_comments ["go.two-fer.wrong_package_comment (actionable)", "go.general.section_about_comments (informative)"], <<~SOLUTION
      // This shares things.
      package twofer

      import "fmt"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end

  def test_uses_a_new_strings_builder
    assert_comments ["go.two-fer.strings_builder_used_for_concatenation (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "strings"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	builder := new(strings.Builder)
      	builder.WriteString(name)
      	return builder.String()
      }
    SOLUTION
  end

  def test_uses_a_strings_builder_literal
    assert_comments ["go.two-fer.strings_builder_used_for_concatenation (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "strings"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	builder := strings.Builder{}
      	builder.WriteString(name)
      	return builder.String()
      }
    SOLUTION
  end

  def test_uses_a_strings_builder_variable
    assert_comments ["go.two-fer.strings_builder_used_for_concatenation (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "strings"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	var builder strings.Builder
      	builder.WriteString("One for ")
      	builder.WriteString(name)
      	builder.WriteString(", one for me.")
      	return builder.String()
      }
    SOLUTION
  end

  def test_uses_the_generic_placeholder
    assert_comments ["go.two-fer.use_fmt_placeholder_for_string (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "fmt"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		name = "you"
      	}
      	return fmt.Sprintf("One for %v, one for me.", name)
      }
    SOLUTION
  end

  def test_writes_the_sentence_twice
    assert_comments ["go.two-fer.find_minimal_conditional (actionable)"], <<~SOLUTION
      // Package twofer shares things out.
      package twofer

      import "fmt"

      // ShareWith says who gets the other one.
      func ShareWith(name string) string {
      	if name == "" {
      		return "One for you, one for me."
      	}
      	return fmt.Sprintf("One for %s, one for me.", name)
      }
    SOLUTION
  end
end
