require "test_helper"

class JavaHammingAnalysisTest < RosettaTest
  track "java"
  exercise "hamming"

  def test_allows_a_method_of_20_lines
    assert_comments [], <<-'SOLUTION'
  class Hamming {
      int getHammingDistance() {
          int distance = 0;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
          return distance;
      }
  }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Hamming {
          int getHammingDistance() {
              return (int) IntStream.range(0, left.length()).filter(i -> left.charAt(i) != right.charAt(i)).count();
          }
      }
    SOLUTION
  end

  def test_has_a_constructor_over_20_lines
    assert_comments [["java.general.constructor_too_long (actionable)", { constructorNames: "Hamming" }]], <<-'SOLUTION'
  class Hamming {
      Hamming(String left, String right) {
          this.left = left;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
          this.right = right;
      }
  }
    SOLUTION
  end

  def test_has_a_method_over_20_lines
    assert_comments [["java.general.method_too_long (actionable)", { methodNames: "getHammingDistance" }]], <<-'SOLUTION'
  class Hamming {
      int getHammingDistance() {
          int distance = 0;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
          return distance;
      }
  }
    SOLUTION
  end

  def test_has_several_methods_over_20_lines
    expected = [
      ["java.general.method_too_long (actionable)", { methodNames: "getHammingDistance, getLongerDistance" }]
    ]
    assert_comments expected, <<-'SOLUTION'
  class Hamming {
      int getHammingDistance() {
          int distance = 0;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
          return distance;
      }

      int getLongerDistance() {
          int distance = 0;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
        distance++;
          return distance;
      }
  }
    SOLUTION
  end

  def test_uses_character_literal_and_reduce
    assert_comments ["java.hamming.avoid_character_literals (actionable)"], <<~SOLUTION
      class Hamming {
          int getHammingDistance() {
              return left.chars().reduce(0, (sum, letter) -> letter == 'A' ? sum : sum + 1);
          }
      }
    SOLUTION
  end

  def test_uses_character_literal
    assert_comments ["java.hamming.avoid_character_literals (actionable)"], <<~SOLUTION
      class Hamming {
          int getHammingDistance() {
              return (int) left.chars().filter(letter -> letter != 'A').count();
          }
      }
    SOLUTION
  end

  def test_uses_reduce
    assert_comments ["java.hamming.should_use_stream_filter_and_count (actionable)"], <<~SOLUTION
      class Hamming {
          int getHammingDistance() {
              return IntStream.range(0, left.length()).reduce(0, (sum, i) -> left.charAt(i) == right.charAt(i) ? sum : sum + 1);
          }
      }
    SOLUTION
  end
end
