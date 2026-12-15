require "test_helper"

class GoSnippetRulesTest < RosettaTest
  track "go"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func Add(left, right int) int {
      	sum := left + right

      	// the sum

      	return sum
      }
    SOLUTION
      func Add(left, right int) int {
      	sum := left + right

      	return sum
      }
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func Add(left, right int) int {
      	sum := left + right


      	return sum
      }
    SOLUTION
      func Add(left, right int) int {
      	sum := left + right

      	return sum
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_raw_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func Home() string {
      	return `// not a comment`
      }
    SOLUTION
      func Home() string {
      	return `// not a comment`
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func Home() string {
      	return "http://example.com"
      }
    SOLUTION
      func Home() string {
      	return "http://example.com"
      }
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Add returns
      the sum. */
      func Add(left, right int) int {
      	return left + right
      }
    SOLUTION
      func Add(left, right int) int {
      	return left + right
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func Add(left, right int) int {
      	return left + right // the sum
      }
    SOLUTION
      func Add(left, right int) int {
      	return left + right
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Add returns the sum of its arguments.
      func Add(left, right int) int {
      	// Add them up
      	return left + right
      }
    SOLUTION
      func Add(left, right int) int {
      	return left + right
      }
    SNIPPET
  end

  def test_skips_blank_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package greeting

      import _ "embed"

      func Greet(name string) string {
      	return "Hello, " + name
      }
    SOLUTION
      func Greet(name string) string {
      	return "Hello, " + name
      }
    SNIPPET
  end

  def test_skips_grouped_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package greeting

      import (
      	"fmt"
      	"strings"
      )

      func Greet(name string) string {
      	return fmt.Sprint("Hello, ", strings.ToUpper(name))
      }
    SOLUTION
      func Greet(name string) string {
      	return fmt.Sprint("Hello, ", strings.ToUpper(name))
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package greeting

      import "strings"

      func Greet(name string) string {
      	return "Hello, " + strings.ToUpper(name)
      }
    SOLUTION
      func Greet(name string) string {
      	return "Hello, " + strings.ToUpper(name)
      }
    SNIPPET
  end

  def test_skips_package_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Package greeting greets people.
      package greeting

      func Greet(name string) string {
      	return "Hello, " + name
      }
    SOLUTION
      func Greet(name string) string {
      	return "Hello, " + name
      }
    SNIPPET
  end

  def test_skips_package
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package greeting

      func Greet(name string) string {
      	return "Hello, " + name
      }
    SOLUTION
      func Greet(name string) string {
      	return "Hello, " + name
      }
    SNIPPET
  end

  def test_skips_several_import_declarations
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package greeting

      import "fmt"
      import "strings"

      func Greet(name string) string {
      	return fmt.Sprint("Hello, ", strings.ToUpper(name))
      }
    SOLUTION
      func Greet(name string) string {
      	return fmt.Sprint("Hello, ", strings.ToUpper(name))
      }
    SNIPPET
  end

  def test_trims_blank_lines_after_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package greeting

      import "fmt"



      func Greet(name string) string {
      	return fmt.Sprint("Hello, ", name)
      }
    SOLUTION
      func Greet(name string) string {
      	return fmt.Sprint("Hello, ", name)
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      func Add(left, right int) int {
      	return left + right
      }


    SOLUTION
      func Add(left, right int) int {
      	return left + right
      }
    SNIPPET
  end

  def test_removes_comments_and_extra_blank_lines_in_a_leap_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Package leap checks leap years.
      package leap

      // Imports.
      import "time"


      /* IsLeapYear reports whether the year
         is a leap year. */
      func IsLeapYear(year int) bool {
      	// Every fourth year...
      	if year%4 != 0 {
      		return false
      	}



      	// ...except centuries, unless divisible by 400.
      	return year%100 != 0 || year%400 == 0 // done
      }

    SOLUTION
      func IsLeapYear(year int) bool {
      	if year%4 != 0 {
      		return false
      	}

      	return year%100 != 0 || year%400 == 0
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings_and_skips_grouped_and_blank_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package greeting

      import (
      	"fmt"
      	"strings"
      )

      import _ "embed"

      // Greet says hello.
      func Greet(name string) string {
      	url := "https://exercism.org // home"
      	raw := `/* not a comment */`
      	return fmt.Sprintf("Hello, %s! %s %s", strings.TrimSpace(name), url, raw) // greeting
      }
    SOLUTION
      func Greet(name string) string {
      	url := "https://exercism.org // home"
      	raw := `/* not a comment */`
      	return fmt.Sprintf("Hello, %s! %s %s", strings.TrimSpace(name), url, raw)
      }
    SNIPPET
  end

  def test_removes_package_comment_and_skips_package_and_imports_in_a_method_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET

      // Package shapes holds shapes.
      package shapes

      import "math"

      // Circle is a round shape.
      type Circle struct {
      	// Radius of the circle.
      	Radius float64
      }


      // Area is the area of the circle.
      func (c Circle) Area() float64 {
      	return math.Pi * c.Radius * c.Radius // pi r squared
      }

    SOLUTION
      type Circle struct {
      	Radius float64
      }

      func (c Circle) Area() float64 {
      	return math.Pi * c.Radius * c.Radius
      }
    SNIPPET
  end
end
