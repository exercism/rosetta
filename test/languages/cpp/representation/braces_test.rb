require "test_helper"

class CppRepresentationBracesTest < RosettaTest
  track "cpp"

  def test_adds_braces_to_do_while
    assert_same_representation <<~SOLUTION, <<~SAME
      void run(int count) {
          do count--; while (count > 0);
      }
    SOLUTION
      void run(int count) {
          do { count--; } while (count > 0);
      }
    SAME
  end

  def test_adds_braces_to_else_if
    assert_same_representation <<~SOLUTION, <<~SAME
      int sign(int number) {
          if (number > 0) return 1;
          else if (number < 0) return -1;
          return 0;
      }
    SOLUTION
      int sign(int number) {
          if (number > 0) { return 1; }
          else { if (number < 0) { return -1; } }
          return 0;
      }
    SAME
  end

  def test_adds_braces_to_for
    assert_same_representation <<~SOLUTION, <<~SAME
      void run(int count, int total) {
          for (int i = 0; i < count; i++) total++;
      }
    SOLUTION
      void run(int count, int total) {
          for (int i = 0; i < count; i++) { total++; }
      }
    SAME
  end

  def test_adds_braces_to_if_and_else
    assert_same_representation <<~SOLUTION, <<~SAME
      int sign(int number) {
          if (number > 0) return 1;
          else return -1;
      }
    SOLUTION
      int sign(int number) {
          if (number > 0) { return 1; }
          else { return -1; }
      }
    SAME
  end

  def test_adds_braces_to_range_for
    assert_same_representation <<~SOLUTION, <<~SAME
      void run(std::vector<int> items, int total) {
          for (auto item : items) total++;
      }
    SOLUTION
      void run(std::vector<int> items, int total) {
          for (auto item : items) { total++; }
      }
    SAME
  end

  def test_adds_braces_to_while
    assert_same_representation <<~SOLUTION, <<~SAME
      void run(int count) {
          while (count > 0) count--;
      }
    SOLUTION
      void run(int count) {
          while (count > 0) { count--; }
      }
    SAME
  end

  def test_keeps_a_block_after_else_with_more_code
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int sign(int number) {
          if (number > 0) { return 1; }
          else { number--; if (number < 0) { return -1; } }
          return 0;
      }
    SOLUTION
      int sign(int number) {
          if (number > 0) { return 1; }
          else { if (number < 0) { return -1; } }
          return 0;
      }
    DIFFERENT
  end

  def test_keeps_an_else_with_its_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int sign(int number) {
          if (number > 0) { return 1; }
          else { return -1; }
      }
    SOLUTION
      int sign(int number) {
          if (number > 0) { return 1; }
          { return -1; }
      }
    DIFFERENT
  end

  def test_keeps_if_apart_from_while
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(int count) {
          if (count > 0) { count--; }
      }
    SOLUTION
      void run(int count) {
          while (count > 0) { count--; }
      }
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_in_place
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int run(int count) { for (;; count++) {} return count; }
    SOLUTION
      int run(int count) { for (count++;;) {} return count; }
    DIFFERENT
  end
end
