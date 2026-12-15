require "test_helper"

class CRepresentationNamesTest < RosettaTest
  track "c"

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        int add(int left, int right) {
            return left + right;
        }
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[int]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        int total(int number) {
            int sum = number, copy;
            int *pointer = &sum;
            copy = *pointer;
            return copy;
        }
      SOLUTION
      placeholders: %w[total number sum copy pointer],
      unchanged: %w[int]
    )
  end

  def test_renames_arrays
    assert_names(
      <<~SOLUTION,
        int first(void) {
            int numbers[2];
            return numbers[0];
        }
      SOLUTION
      placeholders: %w[first numbers],
      unchanged: %w[int]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        void run(void) {
            for (int index = 0; index < 3; index++) {
            }
        }
      SOLUTION
      placeholders: %w[run index],
      unchanged: %w[void]
    )
  end

  def test_renames_function_pointers
    assert_names(
      <<~SOLUTION,
        int apply(int number) {
            int (*operation)(int) = 0;
            return operation(number);
        }
      SOLUTION
      placeholders: %w[apply number operation],
      unchanged: %w[int]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        void run(void) {
            goto done;
        done:
            return;
        }
      SOLUTION
      placeholders: %w[run done],
      unchanged: %w[void]
    )
  end

  def test_renames_struct_tags_and_fields
    assert_names(
      <<~SOLUTION,
        struct point {
            int x, y;
        };

        int read(struct point corner) {
            return corner.x;
        }
      SOLUTION
      placeholders: %w[point x y read corner],
      unchanged: %w[int]
    )
  end

  def test_renames_union_tags
    assert_names(
      <<~SOLUTION,
        union value {
            int number;
        };
      SOLUTION
      placeholders: %w[value number],
      unchanged: %w[int]
    )
  end

  def test_renames_enum_tags_and_enumerators
    assert_names(
      <<~SOLUTION,
        enum colour { RED, GREEN };

        enum colour paint(void) {
            return RED;
        }
      SOLUTION
      placeholders: %w[colour RED GREEN paint],
      unchanged: []
    )
  end

  def test_renames_typedefs
    assert_names(
      <<~SOLUTION,
        typedef int score;

        score best(score first) {
            return first;
        }
      SOLUTION
      placeholders: %w[score best first],
      unchanged: %w[int]
    )
  end

  def test_renames_typedef_structs
    assert_names(
      <<~SOLUTION,
        typedef struct {
            int x;
        } point_t;

        int read(point_t corner) {
            return corner.x;
        }
      SOLUTION
      placeholders: %w[x point_t read corner],
      unchanged: %w[int]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        #define SIZE 8

        int area(void) {
            return SIZE;
        }
      SOLUTION
      placeholders: %w[SIZE area],
      unchanged: %w[int]
    )
  end

  def test_keeps_macro_parameters
    assert_names(
      <<~SOLUTION,
        #define SQUARE(n) ((n) * (n))
      SOLUTION
      placeholders: %w[SQUARE],
      unchanged: %w[n]
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        unsigned long size(const char *text) {
            return strlen(text);
        }
      SOLUTION
      placeholders: %w[size text],
      unchanged: %w[strlen]
    )
  end

  def test_keeps_library_constants
    assert_names(
      <<~SOLUTION,
        unsigned long top(void) {
            return SIZE_MAX;
        }
      SOLUTION
      placeholders: %w[top],
      unchanged: %w[SIZE_MAX]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        int abs(int number) {
            return number;
        }
      SOLUTION
      placeholders: %w[abs number],
      unchanged: %w[int]
    )
  end
end
