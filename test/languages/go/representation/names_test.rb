require "test_helper"

class GoRepresentationNamesTest < RosettaTest
  track "go"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      func Total(items []int) int {
      	total := 0
      	for _, item := range items {
      		total += item
      	}
      	return total
      }
    SOLUTION
      func Sum(numbers []int) int {
      	sum := 0
      	for _, number := range numbers {
      		sum += number
      	}
      	return sum
      }
    SAME
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        func Show(count int) {
        	fmt.Println(count)
        }
      SOLUTION
      placeholders: %w[Show count],
      unchanged: %w[fmt Println]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        func Shout(name string) {
        	fmt.Println(strings.ToUpper(name))
        }
      SOLUTION
      placeholders: %w[Shout name],
      unchanged: %w[fmt Println strings ToUpper]
    )
  end

  def test_keeps_library_types
    assert_names(
      <<~SOLUTION,
        func Run() {
        	var lock sync.Mutex
        }
      SOLUTION
      placeholders: %w[Run lock],
      unchanged: %w[sync Mutex]
    )
  end

  def test_keeps_the_blank_identifier
    assert_names(
      <<~SOLUTION,
        func Count(items []int) int {
        	count := 0
        	for _, item := range items {
        		count += item
        	}
        	return count
        }
      SOLUTION
      placeholders: %w[Count items count item],
      unchanged: %w[_]
    )
  end

  def test_renames_fields_after_a_dot
    assert_names(
      <<~SOLUTION,
        type Point struct{ horizontal int }

        func Right(point Point) int {
        	return point.horizontal + 1
        }
      SOLUTION
      placeholders: %w[Right point Point horizontal],
      unchanged: %w[]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        func Area(width, height int) int {
        	return width * height
        }
      SOLUTION
      placeholders: %w[Area width height],
      unchanged: %w[]
    )
  end

  def test_renames_interface_methods
    assert_names(
      <<~SOLUTION,
        type Shape interface {
        	Area() int
        }
      SOLUTION
      placeholders: %w[Shape Area],
      unchanged: %w[]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        func Search(cells []int) {
        outer:
        	for _, cell := range cells {
        		if cell == 0 {
        			break outer
        		}
        	}
        }
      SOLUTION
      placeholders: %w[Search cells outer cell],
      unchanged: %w[]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        type Greeting int

        func (greeting Greeting) String() string {
        	return ""
        }

        func main() {}
      SOLUTION
      placeholders: %w[main greeting Greeting String],
      unchanged: %w[]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        type Point struct{}

        func (point Point) Area() int {
        	return 0
        }
      SOLUTION
      placeholders: %w[point Point Area],
      unchanged: %w[]
    )
  end

  def test_renames_named_results
    assert_names(
      <<~SOLUTION,
        func Divide(left, right int) (quotient int, err error) {
        	return
        }
      SOLUTION
      placeholders: %w[Divide left right quotient err],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        func Add(left, right int) int {
        	return left + right
        }
      SOLUTION
      placeholders: %w[Add left right],
      unchanged: %w[]
    )
  end

  def test_renames_range_variables
    assert_names(
      <<~SOLUTION,
        func Total(items []int) int {
        	total := 0
        	for index, item := range items {
        		total += index * item
        	}
        	return total
        }
      SOLUTION
      placeholders: %w[Total items total index item],
      unchanged: %w[]
    )
  end

  def test_renames_select_variables
    assert_names(
      <<~SOLUTION,
        func Receive(messages chan string) string {
        	select {
        	case message := <-messages:
        		return message
        	}
        }
      SOLUTION
      placeholders: %w[Receive messages message],
      unchanged: %w[]
    )
  end

  def test_renames_short_declarations
    assert_names(
      <<~SOLUTION,
        func Total() int {
        	count, extra := 1, 2
        	return count + extra
        }
      SOLUTION
      placeholders: %w[Total count extra],
      unchanged: %w[]
    )
  end

  def test_renames_struct_fields
    assert_names(
      <<~SOLUTION,
        type Point struct {
        	horizontal, vertical int
        }

        func Origin() Point {
        	return Point{horizontal: 0, vertical: 0}
        }
      SOLUTION
      placeholders: %w[Origin Point horizontal vertical],
      unchanged: %w[]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        func First[Item any](items []Item) Item {
        	return items[0]
        }
      SOLUTION
      placeholders: %w[First Item items],
      unchanged: %w[]
    )
  end

  def test_renames_type_switch_variables
    assert_names(
      <<~SOLUTION,
        func Describe(value any) string {
        	switch kind := value.(type) {
        	case string:
        		return kind
        	}
        	return ""
        }
      SOLUTION
      placeholders: %w[Describe value kind],
      unchanged: %w[]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        type Point struct{}
        type Name = string
        type Shape interface{}
      SOLUTION
      placeholders: %w[Name Shape Point],
      unchanged: %w[]
    )
  end

  def test_renames_types_used_as_parameters
    assert_names(
      <<~SOLUTION,
        type sound string

        func Echo(heard sound) sound {
        	return heard
        }
      SOLUTION
      placeholders: %w[Echo heard sound],
      unchanged: %w[]
    )
  end

  def test_renames_variables_and_constants
    assert_names(
      <<~SOLUTION,
        const limit = 3

        var first, second int
      SOLUTION
      placeholders: %w[limit first second],
      unchanged: %w[]
    )
  end

  def test_renames_variadic_parameters
    assert_names(
      <<~SOLUTION,
        func Sum(numbers ...int) int {
        	return len(numbers)
        }
      SOLUTION
      placeholders: %w[Sum numbers],
      unchanged: %w[]
    )
  end
end
