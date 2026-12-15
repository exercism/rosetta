require "test_helper"

class ReasonmlRepresentationNamesTest < RosettaTest
  track "reasonml"

  def test_keeps_labels_passed_to_library_functions
    assert_names(
      <<~SOLUTION,
        let shout = names => List.map(~f=String.uppercase, names);
      SOLUTION
      placeholders: %w[shout names],
      unchanged: %w[f List map String uppercase]
    )
  end

  def test_keeps_library_modules
    assert_names(
      <<~SOLUTION,
        let first = List.hd;
      SOLUTION
      placeholders: %w[first],
      unchanged: %w[List hd]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        let next = succ;
      SOLUTION
      placeholders: %w[next],
      unchanged: %w[succ]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        let show = print_endline;
      SOLUTION
      placeholders: %w[show],
      unchanged: %w[print_endline]
    )
  end

  def test_keeps_uses_of_imports
    assert_names(
      <<~SOLUTION,
        open Belt;

        let reverse = List.rev;
      SOLUTION
      placeholders: %w[reverse],
      unchanged: %w[List rev]
    )
  end

  def test_keeps_which_module_a_local_open_opens
    assert_names(
      <<~SOLUTION,
        let last = items => List.(reverse(items));
      SOLUTION
      placeholders: %w[last items],
      unchanged: %w[List reverse]
    )
  end

  def test_renames_constructors
    assert_names(
      <<~SOLUTION,
        type shape = Circle(float) | Square;
        let area = shape => switch (shape) { | Circle(radius) => radius *. radius | Square => 1.0 };
      SOLUTION
      placeholders: %w[shape Circle Square area radius],
      unchanged: %w[float]
    )
  end

  def test_renames_exceptions
    assert_names(
      <<~SOLUTION,
        exception Oops(string);
        let fail = () => raise(Oops("bad"));
      SOLUTION
      placeholders: %w[Oops fail],
      unchanged: %w[raise string]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        let add = (left, right) => left + right;
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_functor_parameters
    assert_names(
      <<~SOLUTION,
        module Make = (Item: Shape) => {
          let v = Item.area;
        };
      SOLUTION
      placeholders: %w[Make Item v],
      unchanged: %w[Shape area]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        let area = (~width, ~height=1, ~depth as long, ()) => width * height * long;
      SOLUTION
      placeholders: %w[area width height depth long],
      unchanged: []
    )
  end

  def test_renames_local_values
    assert_names(
      <<~SOLUTION,
        let isLeapYear = year => {
          let divisibleBy = divisor => year mod divisor == 0;
          divisibleBy(4);
        };
      SOLUTION
      placeholders: %w[isLeapYear year divisibleBy divisor],
      unchanged: []
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        let show = () => for (i in 0 to 3) { print(i) };
      SOLUTION
      placeholders: %w[show i],
      unchanged: %w[print]
    )
  end

  def test_renames_module_types
    assert_names(
      <<~SOLUTION,
        module type Shape = {};
      SOLUTION
      placeholders: %w[Shape],
      unchanged: []
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module Counter = {
          let start = 0;
        };
        let first = Counter.start;
      SOLUTION
      placeholders: %w[Counter start first],
      unchanged: []
    )
  end

  def test_renames_names_in_switch_cases
    assert_names(
      <<~SOLUTION,
        let tail = items => switch (items) {
          | [head, ...rest] => rest
          | [] => []
        };
      SOLUTION
      placeholders: %w[tail items head rest],
      unchanged: []
    )
  end

  def test_renames_operators_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        let (>>) = (left, right) => left + right;
        let total = 1 >> 2;
      SOLUTION
      placeholders: %w[>> left right total],
      unchanged: []
    )
  end

  def test_renames_record_fields
    assert_names(
      <<~SOLUTION,
        type point = {across: int, mutable up: int};
      SOLUTION
      placeholders: %w[point across up],
      unchanged: %w[int]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        type tree('a) = Leaf | Node(tree('a), 'a, tree('a));
      SOLUTION
      placeholders: %w[tree 'a Leaf Node],
      unchanged: []
    )
  end

  def test_renames_type_variables_in_annotations
    assert_names(
      <<~SOLUTION,
        let first = (items: list('a)) => List.hd(items);
      SOLUTION
      placeholders: %w[first items 'a],
      unchanged: %w[list List hd]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        type shape = Circle | Square;
      SOLUTION
      placeholders: %w[shape Circle Square],
      unchanged: []
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        let limit = 4;
        let small = count => count < limit;
      SOLUTION
      placeholders: %w[limit small count],
      unchanged: []
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        let keep = items => switch (items) {
          | Some([]) as whole => whole
          | _ => None
        };
      SOLUTION
      placeholders: %w[keep items whole],
      unchanged: %w[Some None]
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        let (first, second) = pair;
      SOLUTION
      placeholders: %w[first second],
      unchanged: []
    )
  end

  def test_renames_variables_in_record_patterns
    assert_names(
      <<~SOLUTION,
        let area = ({width, height: tall}) => width * tall;
      SOLUTION
      placeholders: %w[area width tall],
      unchanged: %w[height]
    )
  end
end
