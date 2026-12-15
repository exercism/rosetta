require "test_helper"

class CppRepresentationNamesTest < RosettaTest
  track "cpp"

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        int area(int width, int height) { return width * height; }
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[int]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        int total() {
            int sum = 0, count = 2;
            return sum + count;
        }
      SOLUTION
      placeholders: %w[total sum count],
      unchanged: %w[int]
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        int scale(int value, int factor = 2) { return value * factor; }
      SOLUTION
      placeholders: %w[scale value factor],
      unchanged: %w[int]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        int total(std::vector<int> items) {
            int sum = 0;
            for (int i = 0; i < 3; i++) sum += i;
            for (auto item : items) sum += item;
            return sum;
        }
      SOLUTION
      placeholders: %w[total items sum i item],
      unchanged: %w[int]
    )
  end

  def test_renames_structured_bindings
    assert_names(
      <<~SOLUTION,
        int total(std::pair<int, int> pair) {
            auto [left, right] = pair;
            return left + right;
        }
      SOLUTION
      placeholders: %w[total pair left right],
      unchanged: %w[int]
    )
  end

  def test_renames_pointers_references_and_arrays
    assert_names(
      <<~SOLUTION,
        void fill(int* items, const std::string& label) {
            int scores[3];
            int* current = &scores[0];
        }
      SOLUTION
      placeholders: %w[fill items label scores current],
      unchanged: %w[void int]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        void run() { goto done; done: return; }
      SOLUTION
      placeholders: %w[run done],
      unchanged: %w[void]
    )
  end

  def test_renames_classes_fields_and_methods
    assert_names(
      <<~SOLUTION,
        class Clock {
         public:
            int hour;
            int minute() const { return hour; }
        };
      SOLUTION
      placeholders: %w[Clock hour minute],
      unchanged: %w[int]
    )
  end

  def test_renames_pointer_and_array_fields
    assert_names(
      <<~SOLUTION,
        class Board {
            int* cells;
            int scores[2];
            int size() const;
        };
        int Board::size() const { return scores[0]; }
      SOLUTION
      placeholders: %w[Board cells scores size],
      unchanged: %w[int]
    )
  end

  def test_renames_functions_defined_with_their_scope
    assert_names(
      <<~SOLUTION,
        int Clock::minute() { return 1; }
        int total(Clock clock) { return clock.minute(); }
      SOLUTION
      placeholders: %w[minute total clock],
      unchanged: %w[Clock]
    )
  end

  def test_renames_structs
    assert_names(
      <<~SOLUTION,
        struct Point { int left; };
        int total(Point point) { return point.left; }
      SOLUTION
      placeholders: %w[Point left total point],
      unchanged: %w[int]
    )
  end

  def test_renames_unions
    assert_names(
      <<~SOLUTION,
        union Value { int whole; float fraction; };
        int total(Value value) { return value.whole; }
      SOLUTION
      placeholders: %w[Value whole fraction total value],
      unchanged: %w[int float]
    )
  end

  def test_renames_enums_and_enumerators
    assert_names(
      <<~SOLUTION,
        enum class Color { Red, Green };
        Color pick() { return Color::Green; }
      SOLUTION
      placeholders: %w[Color Red Green pick],
      unchanged: []
    )
  end

  def test_renames_typedefs
    assert_names(
      <<~SOLUTION,
        typedef int Score;
        Score best(Score left) { return left; }
      SOLUTION
      placeholders: %w[Score best left],
      unchanged: %w[int]
    )
  end

  def test_renames_aliases
    assert_names(
      <<~SOLUTION,
        using Grid = std::vector<int>;
        Grid empty() { return Grid(); }
      SOLUTION
      placeholders: %w[Grid empty],
      unchanged: %w[int]
    )
  end

  def test_renames_namespaces
    assert_names(
      <<~SOLUTION,
        namespace leap {
        bool is_leap_year(int year) { return year % 4 == 0; }
        }
        bool check() { return leap::is_leap_year(2000); }
      SOLUTION
      placeholders: %w[leap is_leap_year year check],
      unchanged: %w[bool]
    )
  end

  def test_renames_nested_namespaces
    assert_names(
      <<~SOLUTION,
        namespace shop::cart { int size(); }
        int total() { return shop::cart::size(); }
      SOLUTION
      placeholders: %w[shop cart size total],
      unchanged: %w[int]
    )
  end

  def test_renames_template_parameters
    assert_names(
      <<~SOLUTION,
        template <typename Item, typename... Rest> Item first(Item item) { return item; }
      SOLUTION
      placeholders: %w[Item Rest first item],
      unchanged: []
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        #define SIZE 8
        int area() { return SIZE; }
      SOLUTION
      placeholders: %w[SIZE area],
      unchanged: %w[int]
    )
  end

  def test_keeps_macro_parameters
    assert_names(
      <<~SOLUTION,
        #define SQUARE(side) ((side) * (side))
      SOLUTION
      placeholders: %w[SQUARE],
      unchanged: %w[side]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        int count(int value) { return value; }
      SOLUTION
      placeholders: %w[count value],
      unchanged: %w[int]
    )
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        int total(std::vector<int> items) { return items.size(); }
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[size]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        int total(std::vector<int> items) { return std::count(items.begin(), items.end(), 1); }
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[std count begin end]
    )
  end
end
