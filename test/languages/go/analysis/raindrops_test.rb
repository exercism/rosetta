require "test_helper"

class GoRaindropsAnalysisTest < RosettaTest
  track "go"
  exercise "raindrops"

  def test_adds_sounds_with_sprintf
    assert_comments [["go.raindrops.concatenation_via_fmt (actionable)", { function: "fmt.Sprintf" }]], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	if number%3 == 0 {
      		result = fmt.Sprintf("%sPling", result)
      	}
      	return result
      }
    SOLUTION
  end

  def test_adds_with_plus
    assert_comments ["go.raindrops.plus_equal_comment (informative)"], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	if number%3 == 0 {
      		result = result + "Pling"
      	}
      	return result
      }
    SOLUTION
  end

  def test_allows_a_missing_convert_function
    assert_comments [], <<~SOLUTION
      func Sound(number int) string {
      	return ""
      }
    SOLUTION
  end

  def test_allows_looping_over_a_slice
    assert_comments [], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	for _, factor := range []int{3} {
      		if number%factor == 0 {
      			result += "Pling"
      		}
      	}
      	return result
      }
    SOLUTION
  end

  def test_allows_looping_over_a_value_of_an_unknown_type
    assert_comments [], <<~SOLUTION
      var sounds = makeSounds()

      func Convert(number int) string {
      	result := ""
      	for factor, sound := range sounds {
      		if number%factor == 0 {
      			result += sound
      		}
      	}
      	return result
      }
    SOLUTION
  end

  def test_allows_looping_up_to_seven
    assert_comments [], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	for i := 3; i <= 7; i += 2 {
      		if number%i == 0 {
      			result += "Pling"
      		}
      	}
      	return result
      }
    SOLUTION
  end

  def test_allows_trim_space
    assert_comments [], <<~SOLUTION
      func Convert(number int) string {
      	result := strings.TrimSpace(strconv.Itoa(number))
      	if result == "" {
      		return ""
      	}
      	return result
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	if number%3 == 0 {
      		result += "Pling"
      	}
      	if number%5 == 0 {
      		result += "Plang"
      	}
      	if number%7 == 0 {
      		result += "Plong"
      	}
      	if result == "" {
      		return strconv.Itoa(number)
      	}
      	return result
      }
    SOLUTION
  end

  def test_loops_over_a_declared_map
    assert_comments ["go.raindrops.loop_over_a_map (actionable)"], <<~SOLUTION
      var sounds map[int]string

      func Convert(number int) string {
      	result := ""
      	for factor, sound := range sounds {
      		if number%factor == 0 {
      			result += sound
      		}
      	}
      	return result
      }
    SOLUTION
  end

  def test_loops_over_a_map
    assert_comments ["go.raindrops.loop_over_a_map (actionable)"], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	sounds := map[int]string{3: "Pling"}
      	for factor, sound := range sounds {
      		if number%factor == 0 {
      			result += sound
      		}
      	}
      	return result
      }
    SOLUTION
  end

  def test_loops_over_a_package_level_map
    assert_comments ["go.raindrops.loop_over_a_map (actionable)"], <<~SOLUTION
      var sounds = map[int]string{3: "Pling"}

      func Convert(number int) string {
      	result := ""
      	for factor, sound := range sounds {
      		if number%factor == 0 {
      			result += sound
      		}
      	}
      	return result
      }
    SOLUTION
  end

  def test_loops_up_to_the_number
    assert_comments ["go.raindrops.extensive_for_loop (actionable)"], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	for i := 1; i <= number; i++ {
      		if i == 3 && number%i == 0 {
      			result += "Pling"
      		}
      	}
      	return result
      }
    SOLUTION
  end

  def test_returns_a_combination
    assert_comments ["go.raindrops.all_combinations_implemented (actionable)"], <<~SOLUTION
      func Convert(number int) string {
      	if number%15 == 0 {
      		return "PlingPlang"
      	}
      	return strconv.Itoa(number)
      }
    SOLUTION
  end

  def test_returns_in_more_than_six_cases
    assert_comments ["go.raindrops.all_combinations_implemented (actionable)"], <<~SOLUTION
      func Convert(number int) string {
      	switch {
      	case number%105 == 0:
      		return "a"
      	case number%35 == 0:
      		return "b"
      	case number%21 == 0:
      		return "c"
      	case number%15 == 0:
      		return "d"
      	case number%7 == 0:
      		return "e"
      	case number%5 == 0:
      		return "f"
      	case number%3 == 0:
      		return "g"
      	}
      	return strconv.Itoa(number)
      }
    SOLUTION
  end

  def test_uses_a_bytes_buffer
    assert_comments [["go.raindrops.string_builder_used (actionable)", { function: "bytes.Buffer" }]], <<~SOLUTION
      func Convert(number int) string {
      	var result bytes.Buffer
      	if number%3 == 0 {
      		result.WriteString("Pling")
      	}
      	return result.String()
      }
    SOLUTION
  end

  def test_uses_a_flag_for_whether_a_sound_applied
    assert_comments [["go.raindrops.remove_extra_bool (actionable)", { name: "found" }]], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	found := false
      	if number%3 == 0 {
      		result += "Pling"
      		found = true
      	}
      	if !found {
      		return strconv.Itoa(number)
      	}
      	return result
      }
    SOLUTION
  end

  def test_uses_a_strings_builder
    assert_comments [["go.raindrops.string_builder_used (actionable)", { function: "strings.Builder" }]], <<~SOLUTION
      func Convert(number int) string {
      	var result strings.Builder
      	if number%3 == 0 {
      		result.WriteString("Pling")
      	}
      	return result.String()
      }
    SOLUTION
  end

  def test_uses_two_loops
    assert_comments ["go.raindrops.multiple_loops (actionable)"], <<~SOLUTION
      func Convert(number int) string {
      	result := ""
      	for _, factor := range []int{3} {
      		_ = factor
      	}
      	for _, factor := range []int{5} {
      		_ = factor
      	}
      	return result
      }
    SOLUTION
  end
end
