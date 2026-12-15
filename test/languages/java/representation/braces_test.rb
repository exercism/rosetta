require "test_helper"

class JavaRepresentationBracesTest < RosettaTest
  track "java"

  def test_adds_braces_to_do_while
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          void run(int count) {
              do work(); while (count > 1);
          }
      }
    SOLUTION
      class Shape {
          void run(int count) {
              do { work(); } while (count > 1);
          }
      }
    SAME
  end

  def test_adds_braces_to_else
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          void run(int count) {
              if (count > 1) { work(); } else rest();
          }
      }
    SOLUTION
      class Shape {
          void run(int count) {
              if (count > 1) { work(); } else { rest(); }
          }
      }
    SAME
  end

  def test_adds_braces_to_for_each
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          void run(List<Integer> items) {
              for (int item : items) work(item);
          }
      }
    SOLUTION
      class Shape {
          void run(List<Integer> items) {
              for (int item : items) { work(item); }
          }
      }
    SAME
  end

  def test_adds_braces_to_for
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          void run() {
              for (;;) work();
          }
      }
    SOLUTION
      class Shape {
          void run() {
              for (;;) { work(); }
          }
      }
    SAME
  end

  def test_adds_braces_to_if
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          void run(int count) {
              if (count > 1) work();
          }
      }
    SOLUTION
      class Shape {
          void run(int count) {
              if (count > 1) { work(); }
          }
      }
    SAME
  end

  def test_adds_braces_to_while
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          void run(int count) {
              while (count > 1) work();
          }
      }
    SOLUTION
      class Shape {
          void run(int count) {
              while (count > 1) { work(); }
          }
      }
    SAME
  end

  def test_keeps_an_else_with_more_than_an_if_apart_from_else_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape {
          void run(int count) {
              if (count > 1) { work(); } else if (count < 0) { rest(); }
          }
      }
    SOLUTION
      class Shape {
          void run(int count) {
              if (count > 1) { work(); } else { rest(); if (count < 0) { rest(); } }
          }
      }
    DIFFERENT
  end

  def test_keeps_if_apart_from_while
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape {
          void run(int count) {
              if (count > 1) work();
          }
      }
    SOLUTION
      class Shape {
          void run(int count) {
              while (count > 1) work();
          }
      }
    DIFFERENT
  end

  def test_treats_else_if_as_an_else_with_an_if
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          void run(int count) {
              if (count > 1) { work(); } else if (count < 0) { rest(); }
          }
      }
    SOLUTION
      class Shape {
          void run(int count) {
              if (count > 1) { work(); } else { if (count < 0) { rest(); } }
          }
      }
    SAME
  end
end
