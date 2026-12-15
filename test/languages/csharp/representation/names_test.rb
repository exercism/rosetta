require "test_helper"

class CSharpRepresentationNamesTest < RosettaTest
  track "csharp"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Shape
      {
          public int Area(int width, int height) => width * height;
      }
    SOLUTION
      public class Figure
      {
          public int Size(int length, int depth) => length * depth;
      }
    SAME
  end

  def test_names_classes
    assert_names(
      <<~SOLUTION,
        public class Basket { }
      SOLUTION
      placeholders: %w[Basket],
      unchanged: %w[]
    )
  end

  def test_names_structs
    assert_names(
      <<~SOLUTION,
        public struct Point { }
      SOLUTION
      placeholders: %w[Point],
      unchanged: %w[]
    )
  end

  def test_names_records
    assert_names(
      <<~SOLUTION,
        public record Point(int Row, int Column);
      SOLUTION
      placeholders: %w[Point Row Column],
      unchanged: %w[]
    )
  end

  def test_names_interfaces
    assert_names(
      <<~SOLUTION,
        public interface IShape { }
      SOLUTION
      placeholders: %w[IShape],
      unchanged: %w[]
    )
  end

  def test_names_enums_and_their_members
    assert_names(
      <<~SOLUTION,
        public enum Color { Red, Green }
      SOLUTION
      placeholders: %w[Color Red Green],
      unchanged: %w[]
    )
  end

  def test_names_delegates_and_their_parameters
    assert_names(
      <<~SOLUTION,
        public delegate int Apply(int number);
      SOLUTION
      placeholders: %w[Apply number],
      unchanged: %w[]
    )
  end

  def test_names_namespaces
    assert_names(
      <<~SOLUTION,
        namespace Shop
        {
            public class Basket { }
        }
      SOLUTION
      placeholders: %w[Shop Basket],
      unchanged: %w[]
    )
  end

  def test_names_file_scoped_namespaces
    assert_names(
      <<~SOLUTION,
        namespace Shop;

        public class Basket { }
      SOLUTION
      placeholders: %w[Shop Basket],
      unchanged: %w[]
    )
  end

  def test_names_type_parameters
    assert_names(
      <<~SOLUTION,
        public class Box<T>
        {
            public T Item;
        }
      SOLUTION
      placeholders: %w[Box T Item],
      unchanged: %w[]
    )
  end

  def test_names_methods_and_their_parameters
    assert_names(
      <<~SOLUTION,
        public class Shape
        {
            public int Area(int width, int height) => width * height;
        }
      SOLUTION
      placeholders: %w[Shape Area width height],
      unchanged: %w[]
    )
  end

  def test_names_fields
    assert_names(
      <<~SOLUTION,
        public class Counter
        {
            private int count;
        }
      SOLUTION
      placeholders: %w[Counter count],
      unchanged: %w[]
    )
  end

  def test_names_properties
    assert_names(
      <<~SOLUTION,
        public class Counter
        {
            public int Count { get; set; }
        }
      SOLUTION
      placeholders: %w[Counter Count],
      unchanged: %w[]
    )
  end

  def test_names_events
    assert_names(
      <<~SOLUTION,
        public class Button
        {
            public event Action Clicked;
        }
      SOLUTION
      placeholders: %w[Button Clicked],
      unchanged: %w[Action]
    )
  end

  def test_names_parameters
    assert_names(
      <<~SOLUTION,
        public static int Area(int width, int height) => width * height;
      SOLUTION
      placeholders: %w[Area width height],
      unchanged: %w[]
    )
  end

  def test_names_parameters_that_are_never_used
    assert_names(
      <<~SOLUTION,
        public static int Zero(int input) => 0;
      SOLUTION
      placeholders: %w[Zero input],
      unchanged: %w[]
    )
  end

  def test_names_local_variables
    assert_names(
      <<~SOLUTION,
        var total = price * 2;
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[price]
    )
  end

  def test_names_local_functions
    assert_names(
      <<~SOLUTION,
        public static int Total(int left)
        {
            int Add(int first) => first + 1;

            return Add(left);
        }
      SOLUTION
      placeholders: %w[Total left Add first],
      unchanged: %w[]
    )
  end

  def test_names_loop_variables
    assert_names(
      <<~SOLUTION,
        foreach (var item in items)
        {
            Print(item);
        }
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[items Print]
    )
  end

  def test_names_lambda_parameters
    assert_names(
      <<~SOLUTION,
        Func<int, int> twice = number => number * 2;
      SOLUTION
      placeholders: %w[twice number],
      unchanged: %w[Func]
    )
  end

  def test_names_parenthesised_lambda_parameters
    assert_names(
      <<~SOLUTION,
        Func<int, int, int> add = (left, right) => left + right;
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[Func]
    )
  end

  def test_names_used_in_several_lambdas
    assert_names(
      <<~SOLUTION,
        var evens = numbers.Where(number => number % 2 == 0).Select(number => number * 2);
      SOLUTION
      placeholders: %w[evens number],
      unchanged: %w[numbers Where Select]
    )
  end

  def test_names_exception_variables
    assert_names(
      <<~SOLUTION,
        try
        {
            Run();
        }
        catch (Exception error)
        {
            Log(error);
        }
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[Run Log Exception]
    )
  end

  def test_names_out_variables
    assert_names(
      <<~SOLUTION,
        int.TryParse(text, out var number);
        Print(number);
      SOLUTION
      placeholders: %w[number],
      unchanged: %w[TryParse text Print]
    )
  end

  def test_names_deconstructed_variables
    assert_names(
      <<~SOLUTION,
        var (first, second) = pair;
        return first - second;
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[pair]
    )
  end

  def test_names_variables_in_type_patterns
    assert_names(
      <<~SOLUTION,
        if (shape is Circle circle)
        {
            Draw(circle);
        }
      SOLUTION
      placeholders: %w[circle],
      unchanged: %w[shape Circle Draw]
    )
  end

  def test_names_variables_in_var_patterns
    assert_names(
      <<~SOLUTION,
        var total = pair switch
        {
            var (left, right) => left + right
        };
      SOLUTION
      placeholders: %w[total left right],
      unchanged: %w[pair]
    )
  end

  def test_names_variables_in_property_patterns
    assert_names(
      <<~SOLUTION,
        if (point is { Row: 0 } origin)
        {
            Draw(origin);
        }
      SOLUTION
      placeholders: %w[origin],
      unchanged: %w[point Row Draw]
    )
  end

  def test_names_variables_in_list_patterns
    assert_names(
      <<~SOLUTION,
        if (numbers is [1, 2] pair)
        {
            Draw(pair);
        }
      SOLUTION
      placeholders: %w[pair],
      unchanged: %w[numbers Draw]
    )
  end

  def test_names_query_variables
    assert_names(
      <<~SOLUTION,
        var matches = from word in words
                      let size = word.Length
                      join other in others on size equals other.Length
                      select other;
      SOLUTION
      placeholders: %w[matches word size other],
      unchanged: %w[words others Length]
    )
  end

  def test_names_tuple_elements
    assert_names(
      <<~SOLUTION,
        public static (int count, string name) Pair() => (1, "one");
      SOLUTION
      placeholders: %w[count name Pair],
      unchanged: %w[]
    )
  end

  def test_names_every_use_of_a_name
    assert_names(
      <<~SOLUTION,
        public static class Maths
        {
            public static int Double(int number) => number * 2;

            public static int Quadruple(int number) => Double(Double(number));
        }
      SOLUTION
      placeholders: %w[Maths Double number Quadruple],
      unchanged: %w[]
    )
  end

  def test_names_a_name_the_same_in_every_class
    assert_names(
      <<~SOLUTION,
        public static class Shop
        {
            public static int Total(int count) => count;
        }

        public static class Garage
        {
            public static int Total(int count) => count;
        }
      SOLUTION
      placeholders: %w[Shop Total count Garage],
      unchanged: %w[]
    )
  end

  def test_names_library_methods_that_the_solution_defines
    assert_names(
      <<~SOLUTION,
        public class Greeting
        {
            public static void Main() { }

            public override string ToString() => "Hello";
        }
      SOLUTION
      placeholders: %w[Greeting Main ToString],
      unchanged: %w[]
    )
  end

  def test_names_library_names_that_the_solution_defines
    assert_names(
      <<~SOLUTION,
        public static DateTime Add(DateTime moment)
        {
            return moment.Add(TimeSpan.FromSeconds(1000));
        }
      SOLUTION
      placeholders: %w[Add moment],
      unchanged: %w[DateTime TimeSpan FromSeconds]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        public static void Show(int left)
        {
            Console.WriteLine(Math.Abs(left).ToString());
        }
      SOLUTION
      placeholders: %w[Show left],
      unchanged: %w[Console WriteLine Math Abs ToString]
    )
  end
end
