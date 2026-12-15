require "test_helper"

class GroovyRepresentationCallsTest < RosettaTest
  track "groovy"

  def test_ignores_brackets_on_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      println "hello"
    SOLUTION
      println("hello")
    SAME
  end

  def test_ignores_brackets_on_method_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      items.collect transform, other
    SOLUTION
      items.collect(transform, other)
    SAME
  end

  def test_ignores_closure_position_without_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      items.each { println it }
    SOLUTION
      items.each({ println it })
    SAME
  end

  def test_ignores_closure_position
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = items.inject(0) { sum, item -> sum + item }
    SOLUTION
      def total = items.inject(0, { sum, item -> sum + item })
    SAME
  end

  def test_ignores_empty_brackets_before_closure
    assert_same_representation <<~SOLUTION, <<~SAME
      items.find() { it > 1 }
    SOLUTION
      items.find { it > 1 }
    SAME
  end

  def test_keeps_closure_arrows_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items.each { println it }
    SOLUTION
      items.each { -> println it }
    DIFFERENT
  end
end
