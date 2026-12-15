require "test_helper"

class GoHammingAnalysisTest < RosettaTest
  track "go"
  exercise "hamming"

  def test_adds_one_with_an_assignment
    assert_comments ["go.hamming.use_increase_operator (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	count = count + 1
      	return count, nil
      }
    SOLUTION
  end

  def test_adds_one_with_plus_equals
    assert_comments ["go.hamming.use_increase_operator (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	count += 1
      	return count, nil
      }
    SOLUTION
  end

  def test_allows_a_missing_distance_function
    assert_comments [], <<~SOLUTION
      func Count(a, b string) int {
      	return 0
      }
    SOLUTION
  end

  def test_allows_a_named_result
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (count int, err error) {
      	if len(a) != len(b) {
      		return 0, errors.New("strands differ in length")
      	}
      	count++
      	return count, nil
      }
    SOLUTION
  end

  def test_allows_a_return_in_a_function_literal
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	fn := func() int {
      		return 1
      	}
      	count = fn()
      	return count, nil
      }
    SOLUTION
  end

  def test_allows_adding_two
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	count = count + 2
      	return count, nil
      }
    SOLUTION
  end

  def test_allows_an_error_message_that_starts_with_an_acronym
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	if len(a) != len(b) {
      		return 0, errors.New("DNA strands differ in length")
      	}
      	ra, rb := []rune(a), []rune(b)
      	count := 0
      	for i := range ra {
      		if ra[i] != rb[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_allows_converting_an_unknown_value_to_a_byte
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	items := split(a)
      	letter := byte(items)
      	_, _ = b, letter
      	return 0, nil
      }
    SOLUTION
  end

  def test_allows_converting_runes_to_runes
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	ra, rb := []rune(a), []rune(b)
      	count := 0
      	for i := 0; i < len(ra); i++ {
      		if rune(ra[i]) != rune(rb[i]) {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_allows_ranging_over_an_unknown_value
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	items := split(a)
      	count := 0
      	for i := range items {
      		if items[i] != b[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_allows_unknown_values_in_a_comparison
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i := 0; i < len(a); i++ {
      		first, second := split(a, i)
      		if rune(first) != rune(second) {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_capitalises_the_error_message
    assert_comments ["go.hamming.error_msg_not_capitalized_nor_punctuated (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	if len(a) != len(b) {
      		return 0, errors.New("Strands differ in length")
      	}
      	ra, rb := []rune(a), []rune(b)
      	count := 0
      	for i := range ra {
      		if ra[i] != rb[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_changes_the_case
    assert_comments ["go.hamming.hamming_is_case_sensitive (informative)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	a = strings.ToUpper(a)
      	_ = b
      	return 0, nil
      }
    SOLUTION
  end

  def test_checks_for_empty_strands
    assert_comments ["go.hamming.extra_if_strings_empty (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	if a == "" {
      		return 0, nil
      	}
      	if len(a) != len(b) {
      		return 0, errors.New("strands differ in length")
      	}
      	ra, rb := []rune(a), []rune(b)
      	count := 0
      	for i := range ra {
      		if ra[i] != rb[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_compares_a_rune_slice_with_a_byte
    assert_comments ["go.hamming.mixture_of_runes_and_bytes (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	ra := []rune(a)
      	count := 0
      	for i := 0; i < len(a); i++ {
      		if ra[i] != rune(b[i]) {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_compares_a_rune_with_a_byte
    assert_comments ["go.hamming.mixture_of_runes_and_bytes (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i, r := range a {
      		if r != rune(b[i]) {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_compares_bytes_through_a_variable
    assert_comments ["go.hamming.comparing_bytes (informative)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i := 0; i < len(a); i++ {
      		letter := a[i]
      		if letter != b[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_compares_bytes
    assert_comments ["go.hamming.comparing_bytes (informative)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i := 0; i < len(a); i++ {
      		if a[i] != b[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_converts_a_rune_slice_element_to_a_byte
    assert_comments ["go.hamming.lossy_rune_to_byte_conversion (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	ra := []rune(a)
      	letter := byte(ra[0])
      	_, _ = b, letter
      	return 0, nil
      }
    SOLUTION
  end

  def test_converts_a_rune_to_a_byte
    assert_comments ["go.hamming.lossy_rune_to_byte_conversion (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	for _, r := range a {
      		letter := byte(r)
      		_ = letter
      	}
      	_ = b
      	return 0, nil
      }
    SOLUTION
  end

  def test_converts_bytes_to_runes_through_variables
    assert_comments ["go.hamming.comparing_bytes_disguised_as_runes (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i := 0; i < len(a); i++ {
      		first, second := a[i], b[i]
      		if rune(first) != rune(second) {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_converts_bytes_to_runes
    assert_comments ["go.hamming.comparing_bytes_disguised_as_runes (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i := 0; i < len(a); i++ {
      		if rune(a[i]) != rune(b[i]) {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_converts_runes_to_strings
    assert_comments ["go.hamming.rune_or_byte_to_string_conversion (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	ra, rb := []rune(a), []rune(b)
      	count := 0
      	for i := range ra {
      		if string(ra[i]) != string(rb[i]) {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_converts_to_runes_in_every_comparison
    assert_comments [["go.hamming.minimize_slice_of_rune_conversions (actionable)", { name: "a" }]], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i := 0; i < len([]rune(a)); i++ {
      		if []rune(a)[i] != []rune(b)[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_declares_a_var_before_an_early_return
    expected = [
      ["go.hamming.declare_variable_when_needed_not_start_of_function (actionable)", { returnVar: "count" }]
    ]
    assert_comments expected, <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	var count int
      	if len(a) != len(b) {
      		return 0, errors.New("strands differ in length")
      	}
      	count++
      	return count, nil
      }
    SOLUTION
  end

  def test_declares_count_before_an_early_return
    expected = [
      ["go.hamming.declare_variable_when_needed_not_start_of_function (actionable)", { returnVar: "count" }]
    ]
    assert_comments expected, <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	if len(a) != len(b) {
      		return 0, errors.New("strands differ in length")
      	}
      	count++
      	return count, nil
      }
    SOLUTION
  end

  def test_declares_count_early_and_puts_the_happy_path_inside_the_if
    assert_comments ["go.hamming.invert_if_for_happy_path_on_left (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	if len(a) > 100 {
      		return 0, errors.New("strands too long")
      	}
      	if len(a) == len(b) {
      		for i := range []rune(a) {
      			count += i
      		}
      		return count, nil
      	}
      	return 0, errors.New("strands differ in length")
      }
    SOLUTION
  end

  def test_defines_an_empty_error
    assert_comments ["go.hamming.defining_empty_error (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	err := error(nil)
      	_, _ = a, b
      	return 0, err
      }
    SOLUTION
  end

  def test_ends_the_error_message_with_a_full_stop
    assert_comments ["go.hamming.error_msg_not_capitalized_nor_punctuated (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	if len(a) != len(b) {
      		return 0, errors.New("strands differ in length.")
      	}
      	ra, rb := []rune(a), []rune(b)
      	count := 0
      	for i := range ra {
      		if ra[i] != rb[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	if len(a) != len(b) {
      		return 0, errors.New("strands differ in length")
      	}
      	ra, rb := []rune(a), []rune(b)
      	count := 0
      	for i := range ra {
      		if ra[i] != rb[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_indexes_a_copy_of_a_strand_with_a_rune_index
    assert_comments ["go.hamming.rune_index_used_with_bytes (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	strand := a
      	count := 0
      	for i := range strand {
      		if strand[i] != b[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_indexes_a_rune_slice_while_ranging_over_a_string
    assert_comments ["go.hamming.rune_index_used_with_bytes (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	rb := []rune(b)
      	count := 0
      	for i, r := range a {
      		if r != rb[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_indexes_a_string_while_ranging_over_runes
    assert_comments ["go.hamming.rune_index_used_with_bytes (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i := range []rune(a) {
      		if a[i] != b[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_indexes_bytes_with_a_rune_index
    assert_comments ["go.hamming.rune_index_used_with_bytes (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	count := 0
      	for i := range a {
      		if a[i] != b[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_puts_the_happy_path_inside_the_if
    assert_comments ["go.hamming.invert_if_for_happy_path_on_left (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	if len(a) == len(b) {
      		count := 0
      		for i := range []rune(a) {
      			count += i
      		}
      		return count, nil
      	}
      	return 0, errors.New("strands differ in length")
      }
    SOLUTION
  end

  def test_returns_a_number_below_zero_with_an_error
    assert_comments ["go.hamming.use_zero_values_on_error_return (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	if len(a) != len(b) {
      		return -1, errors.New("strands differ in length")
      	}
      	ra, rb := []rune(a), []rune(b)
      	count := 0
      	for i := range ra {
      		if ra[i] != rb[i] {
      			count++
      		}
      	}
      	return count, nil
      }
    SOLUTION
  end

  def test_returns_the_error_late
    assert_comments ["go.hamming.return_on_error_case (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	var err error
      	if len(a) != len(b) {
      		err = errors.New("strands differ in length")
      	}
      	return 0, err
      }
    SOLUTION
  end

  def test_splits_the_strands
    assert_comments ["go.hamming.strings_split_used (actionable)"], <<~SOLUTION
      func Distance(a, b string) (int, error) {
      	parts := strings.Split(a, "")
      	_, _ = parts, b
      	return 0, nil
      }
    SOLUTION
  end

  def test_uses_a_naked_return
    assert_comments ["go.hamming.use_of_naked_returns (actionable)"], <<~SOLUTION
      func Distance(a, b string) (count int, err error) {
      	return
      }
    SOLUTION
  end
end
