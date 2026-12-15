require "test_helper"

class GoRepresentationVarTest < RosettaTest
  track "go"

  def test_ignores_grouped_variables
    assert_same_representation <<~SOLUTION, <<~SAME
      var (
      	count = 1
      	label = "one"
      )
    SOLUTION
      var count = 1
      var label = "one"
    SAME
  end

  def test_keeps_var_at_the_top_of_the_file
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var count int
    SOLUTION
      var count = 0
    DIFFERENT
  end

  def test_keeps_var_of_a_call_with_several_results
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      func Run() {
      	var first, second = pair()
      }
    SOLUTION
      (source_file
        (function_declaration PLACEHOLDER_1
          (parameter_list)
          (block
            (statement_list
              (var_declaration
                (var_spec
                  (identifier_list PLACEHOLDER_2 PLACEHOLDER_3) =
                  (expression_list
                    (call_expression pair
                      (argument_list)))))))))

      PLACEHOLDER_1: Run
      PLACEHOLDER_2: first
      PLACEHOLDER_3: second
    REPRESENTATION
  end

  def test_keeps_var_of_a_generic_type
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      type Total[Item any] struct{ items []Item }

      func Run() {
      	var total Total[int]
      }
    SOLUTION
      type Total[Item any] struct{ items []Item }

      func Run() {
      	total := Total[int]{}
      }
    DIFFERENT
  end

  def test_keeps_var_of_a_slice
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      func Run() {
      	var items []int
      }
    SOLUTION
      (source_file
        (function_declaration PLACEHOLDER_1
          (parameter_list)
          (block
            (statement_list
              (var_declaration
                (var_spec
                  (identifier_list PLACEHOLDER_2)
                  (slice_type int)))))))

      PLACEHOLDER_1: Run
      PLACEHOLDER_2: items
    REPRESENTATION
  end

  def test_keeps_var_of_a_type_defined_as_an_unlisted_library_type
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      type Total os.File

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total os.File

      func Run() {
      	total := Total{}
      }
    DIFFERENT
  end

  def test_keeps_var_of_an_undefined_type
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      func Run() {
      	var point Point
      }
    SOLUTION
      (source_file
        (function_declaration PLACEHOLDER_1
          (parameter_list)
          (block
            (statement_list
              (var_declaration
                (var_spec
                  (identifier_list PLACEHOLDER_2) Point))))))

      PLACEHOLDER_1: Run
      PLACEHOLDER_2: point
    REPRESENTATION
  end

  def test_keeps_var_of_an_unlisted_library_type
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func Run() {
      	var file os.File
      }
    SOLUTION
      func Run() {
      	file := os.File{}
      }
    DIFFERENT
  end

  def test_keeps_var_of_error
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      func Run() {
      	var failure error
      }
    SOLUTION
      (source_file
        (function_declaration PLACEHOLDER_1
          (parameter_list)
          (block
            (statement_list
              (var_declaration
                (var_spec
                  (identifier_list PLACEHOLDER_2) error))))))

      PLACEHOLDER_1: Run
      PLACEHOLDER_2: failure
    REPRESENTATION
  end

  def test_keeps_var_of_the_blank_identifier
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      func Run() {
      	var _ = compute()
      }
    SOLUTION
      (source_file
        (function_declaration PLACEHOLDER_1
          (parameter_list)
          (block
            (statement_list
              (var_declaration
                (var_spec
                  (identifier_list _) =
                  (expression_list
                    (call_expression compute
                      (argument_list)))))))))

      PLACEHOLDER_1: Run
    REPRESENTATION
  end

  def test_keeps_var_that_reads_the_name_of_another
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func Run() {
      	var left, right = 1, left
      }
    SOLUTION
      func Run() {
      	left := 1
      	right := left
      }
    DIFFERENT
  end

  def test_keeps_var_type_apart_from_literal_type
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func Run() {
      	var rate float64 = 1
      }
    SOLUTION
      func Run() {
      	rate := 1
      }
    DIFFERENT
  end

  def test_keeps_var_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func Run() {
      	var count int
      }
    SOLUTION
      func Run() {
      	count := 0.0
      }
    DIFFERENT
  end

  def test_treats_var_groups_as_separate_declarations
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var (
      		count int
      		limit = 2
      	)
      }
    SOLUTION
      func Run() {
      	count := 0
      	limit := 2
      }
    SAME
  end

  def test_treats_var_lists_as_separate_declarations
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var left, right int
      }
    SOLUTION
      func Run() {
      	left := 0
      	right := 0
      }
    SAME
  end

  def test_treats_var_of_a_library_number_type_as_a_conversion
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var wait time.Duration
      }
    SOLUTION
      func Run() {
      	wait := time.Duration(0)
      }
    SAME
  end

  def test_treats_var_of_a_library_struct_as_a_composite
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var builder strings.Builder
      }
    SOLUTION
      func Run() {
      	builder := strings.Builder{}
      }
    SAME
  end

  def test_treats_var_of_a_number_type_as_a_conversion
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total int

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total int

      func Run() {
      	total := Total(0)
      }
    SAME
  end

  def test_treats_var_of_a_slice_type_as_nil
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total []int

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total []int

      func Run() {
      	total := Total(nil)
      }
    SAME
  end

  def test_treats_var_of_a_string_type_as_a_conversion
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total string

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total string

      func Run() {
      	total := Total("")
      }
    SAME
  end

  def test_treats_var_of_a_struct_as_a_composite
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total struct{ count int }

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total struct{ count int }

      func Run() {
      	total := Total{}
      }
    SAME
  end

  def test_treats_var_of_a_type_defined_as_a_library_number_type
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total time.Duration

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total time.Duration

      func Run() {
      	total := Total(0)
      }
    SAME
  end

  def test_treats_var_of_a_type_defined_as_a_library_struct
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total strings.Builder

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total strings.Builder

      func Run() {
      	total := Total{}
      }
    SAME
  end

  def test_treats_var_of_an_array_as_a_composite
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total [3]int

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total [3]int

      func Run() {
      	total := Total{}
      }
    SAME
  end

  def test_treats_var_of_bool_as_false
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var done bool
      }
    SOLUTION
      func Run() {
      	done := false
      }
    SAME
  end

  def test_treats_var_of_byte_as_conversion
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var letter byte
      }
    SOLUTION
      func Run() {
      	letter := byte(0)
      }
    SAME
  end

  def test_treats_var_of_complex_as_zero_imaginary
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var point complex128
      }
    SOLUTION
      func Run() {
      	point := 0i
      }
    SAME
  end

  def test_treats_var_of_float_as_zero_float
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var rate float64
      }
    SOLUTION
      func Run() {
      	rate := 0.0
      }
    SAME
  end

  def test_treats_var_of_rune_as_conversion
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var letter rune
      }
    SOLUTION
      func Run() {
      	letter := rune(0)
      }
    SAME
  end

  def test_treats_var_of_sized_number_as_conversion
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var count uint8
      }
    SOLUTION
      func Run() {
      	count := uint8(0)
      }
    SAME
  end

  def test_treats_var_of_string_as_empty_string
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var name string
      }
    SOLUTION
      func Run() {
      	name := ""
      }
    SAME
  end

  def test_treats_var_values_as_separate_declarations
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var left, right = 1, 2
      }
    SOLUTION
      func Run() {
      	left := 1
      	right := 2
      }
    SAME
  end

  def test_treats_var_with_conversion_as_the_conversion
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var count int64 = int64(1)
      }
    SOLUTION
      func Run() {
      	count := int64(1)
      }
    SAME
  end

  def test_treats_var_without_value_as_zero
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var count int
      }
    SOLUTION
      func Run() {
      	count := 0
      }
    SAME
  end

  def test_writes_var_of_a_defined_type_with_a_composite
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total struct{ count int }

      func Run() {
      	var total Total = Total{}
      }
    SOLUTION
      type Total struct{ count int }

      func Run() {
      	total := Total{}
      }
    SAME
  end

  def test_writes_var_of_a_defined_type_with_a_value
    assert_same_representation <<~SOLUTION, <<~SAME
      type Total int

      func Run() {
      	var total Total = 3
      }
    SOLUTION
      type Total int

      func Run() {
      	total := Total(3)
      }
    SAME
  end

  def test_writes_var_of_rune_with_rune_literal
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var letter rune = 'x'
      }
    SOLUTION
      func Run() {
      	letter := 'x'
      }
    SAME
  end

  def test_writes_var_with_value
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var count int = 1
      }
    SOLUTION
      func Run() {
      	count := 1
      }
    SAME
  end

  def test_writes_var_without_type
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var count = 1
      }
    SOLUTION
      func Run() {
      	count := 1
      }
    SAME
  end
end
