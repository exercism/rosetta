require "test_helper"

class GoRepresentationRulesTest < RosettaTest
  track "go"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      func Add(left, right int) int {
    SOLUTION
  end

  def test_converts_a_literal_of_another_type
    assert_same_representation <<~SOLUTION, <<~SAME
      func Run() {
      	var rate float64 = 1
      }
    SOLUTION
      func Run() {
      	rate := float64(1)
      }
    SAME
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* Add returns
      the sum. */
      func Add(left, right int) int {
      	return left + right
      }
    SOLUTION
      func Add(left, right int) int {
      	return left + right
      }
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Add returns the sum.
      func Add(left, right int) int {
      	return left + right // the sum
      }
    SOLUTION
      func Add(left, right int) int {
      	return left + right
      }
    SAME
  end

  def test_drops_grouped_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import (
      	"fmt"
      	"strings"
      )

      func Shout(name string) {
      	fmt.Println(strings.ToUpper(name))
      }
    SOLUTION
      func Shout(name string) {
      	fmt.Println(strings.ToUpper(name))
      }
    SAME
  end

  def test_drops_imports_in_every_file
    solution = { "hide.go" => <<~HIDE, "show.go" => <<~SHOW }
      package vehicle

      import "fmt"

      func Hide() {
      	fmt.Println(2)
      }
    HIDE
      package vehicle

      import "fmt"

      func Show() {
      	fmt.Println(1)
      }
    SHOW
    assert_same_representation solution, <<~SAME
      package vehicle

      func Show() {
      	fmt.Println(1)
      }

      func Hide() {
      	fmt.Println(2)
      }
    SAME
  end

  def test_drops_imports_of_a_dot
    assert_same_representation <<~SOLUTION, <<~SAME
      import . "strings"

      func Shout(name string) string {
      	return ToUpper(name)
      }
    SOLUTION
      func Shout(name string) string {
      	return ToUpper(name)
      }
    SAME
  end

  def test_drops_imports_with_aliases
    assert_same_representation <<~SOLUTION, <<~SAME
      import str "strings"

      func Shout(name string) string {
      	return str.ToUpper(name)
      }
    SOLUTION
      func Shout(name string) string {
      	return str.ToUpper(name)
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import "strings"

      func Shout(name string) string {
      	return strings.ToUpper(name)
      }
    SOLUTION
      func Shout(name string) string {
      	return strings.ToUpper(name)
      }
    SAME
  end

  def test_drops_package
    assert_same_representation <<~SOLUTION, <<~SAME
      package first

      func Add(left, right int) int {
      	return left + right
      }
    SOLUTION
      package second

      func Add(left, right int) int {
      	return left + right
      }
    SAME
  end

  def test_follows_a_type_defined_by_another_type
    assert_same_representation <<~SOLUTION, <<~SAME
      type Base struct{}
      type Total Base

      func Run() {
      	var total Total
      }
    SOLUTION
      type Base struct{}
      type Total Base

      func Run() {
      	total := Total{}
      }
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 0b11
    SOLUTION
      var limit = 3
    SAME
  end

  def test_ignores_brackets_in_types
    assert_same_representation <<~SOLUTION, <<~SAME
      var count *(int)
    SOLUTION
      var count *int
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      var total = (1 + 2) + (3 * 4)
    SOLUTION
      var total = 1 + 2 + 3*4
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 1_000
    SOLUTION
      var limit = 1000
    SAME
  end

  def test_ignores_escapes_of_line_breaks
    assert_same_representation <<~'SOLUTION', <<~SAME
      var lines = "one\ntwo"
    SOLUTION
      var lines = `one
      two`
    SAME
  end

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      var letter = "\x41\101A"
    SOLUTION
      var letter = "AAA"
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      var rate = 1e3
    SOLUTION
      var rate = 1000.0
    SAME
  end

  def test_ignores_grouped_types
    assert_same_representation <<~SOLUTION, <<~SAME
      type (
      	Count int
      	Label string
      )
    SOLUTION
      type Count int
      type Label string
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 0x1F
    SOLUTION
      var limit = 31
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      func Add(left, right int) int {
      	return left+right
      }
    SOLUTION
      func Add(left,
      	right int) int {

      	return left + right
      }
    SAME
  end

  def test_ignores_octal_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      var text = "\101"
    SOLUTION
      var text = "A"
    SAME
  end

  def test_ignores_octal_numbers_with_a_letter
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 0o17
    SOLUTION
      var limit = 15
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 017
    SOLUTION
      var limit = 15
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      var greeting = `hello`
    SOLUTION
      var greeting = "hello"
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      func Swap() {
      	first := 1; second := 2
      	first, second = second, first
      }
    SOLUTION
      func Swap() {
      	first := 1
      	second := 2
      	first, second = second, first
      }
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      var items = []int{1, 2,}
    SOLUTION
      var items = []int{1, 2}
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      var rate = 1.50
    SOLUTION
      var rate = 1.5
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      var text = "\u00e9\U0001F600"
    SOLUTION
      var text = "é😀"
    SAME
  end

  def test_keeps_blank_imports
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      import _ "embed"

      func Add(left, right int) int {
      	return left + right
      }
    SOLUTION
      func Add(left, right int) int {
      	return left + right
      }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var total = (1 + 2) * 3
    SOLUTION
      var total = 1 + 2*3
    DIFFERENT
  end

  def test_keeps_channel_directions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var sender chan<- int
    SOLUTION
      var sender <-chan int
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var separator = ";"
    SOLUTION
      var separator = ":"
    DIFFERENT
  end

  def test_keeps_defined_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      type Total struct{ count int }

      func Run() {
      	var total Total
      }
    SOLUTION
      type Total int

      func Run() {
      	var total Total
      }
    DIFFERENT
  end

  def test_keeps_escapes_beyond_unicode_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = "\U00110000"
    SOLUTION
      var text = "\U00110001"
    DIFFERENT
  end

  def test_keeps_escapes_of_invalid_bytes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = "\xff"
    SOLUTION
      var text = "\xfe"
    DIFFERENT
  end

  def test_keeps_escapes_of_surrogates_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = "\ud800"
    SOLUTION
      var text = "\ud801"
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var rate = 1.0
    SOLUTION
      var rate = 1
    DIFFERENT
  end

  def test_keeps_grouped_constants_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const (
      	first = iota
      	second
      )
    SOLUTION
      const first = iota
      const second
    DIFFERENT
  end

  def test_keeps_octal_escapes_of_invalid_bytes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = "\377"
    SOLUTION
      var text = "\376"
    DIFFERENT
  end

  def test_keeps_raw_escapes_apart_from_bytes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = `\xff`
    SOLUTION
      var text = "\xff"
    DIFFERENT
  end

  def test_keeps_raw_strings_with_backslashes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = `\n`
    SOLUTION
      var text = "\n"
    DIFFERENT
  end

  def test_keeps_slice_bounds_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var tail = items[1:]
    SOLUTION
      var tail = items[:1]
    DIFFERENT
  end

  def test_keeps_slices_apart_from_maps
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func Run() {
      	var items []int
      	_ = len(items)
      }
    SOLUTION
      func Run() {
      	var items map[string]bool
      	_ = len(items)
      }
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_clause_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func Loop() {
      	for i++; ; {
      	}
      }
    SOLUTION
      func Loop() {
      	for ; ; i++ {
      	}
      }
    DIFFERENT
  end
end
