require "test_helper"

class PharoSmalltalkRepresentationRulesTest < RosettaTest
  track "pharo-smalltalk"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      Greeter >> greet [
      	^ 1
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      "Greets people."
      Greeter >> greet [
      	"the greeting"
      	^ 'Hello' "said aloud"
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'Hello'
      ]
    SAME
  end

  def test_ignores_a_period_after_the_last_statement
    assert_same_representation <<~SOLUTION, <<~SAME
      Counter >> reset [
      	count := 0.
      	^ count
      ]
    SOLUTION
      Counter >> reset [
      	count := 0.
      	^ count.
      ]
    SAME
  end

  def test_ignores_a_trailing_comma_in_a_class_header
    assert_same_representation <<~SOLUTION, <<~SAME
      Class {
      	#name : #Counter,
      	#superclass : #Object
      }
    SOLUTION
      Class {
      	#name : #Counter,
      	#superclass : #Object,
      }
    SAME
  end

  def test_ignores_a_trailing_comma_in_a_method_category
    assert_same_representation <<~SOLUTION, <<~SAME
      { #category : #accessing }
      Counter >> total [
      	^ 0
      ]
    SOLUTION
      { #category : #accessing, }
      Counter >> total [
      	^ 0
      ]
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      Counter >> total [
      	^ (items size) printString
      ]
    SOLUTION
      Counter >> total [
      	^ items size printString
      ]
    SAME
  end

  def test_ignores_extra_periods_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      Counter >> reset [
      	count := 0.
      	^ count
      ]
    SOLUTION
      Counter >> reset [
      	count := 0..
      	^ count
      ]
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      Greeter >> greet [
      	^ 'Hello'
      ]
    SOLUTION
      Greeter >> greet [ ^ 'Hello' ]
    SAME
  end

  def test_keeps_binary_selectors_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Counter >> next [
      	^ count + 1
      ]
    SOLUTION
      Counter >> next [
      	^ count - 1
      ]
    DIFFERENT
  end

  def test_keeps_blocks_apart_from_brace_arrays
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Greeter >> names [
      	^ [ name ]
      ]
    SOLUTION
      Greeter >> names [
      	^ { name }
      ]
    DIFFERENT
  end

  def test_keeps_brackets_around_keyword_messages
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Counter >> total [
      	^ items at: (index max: 1)
      ]
    SOLUTION
      Counter >> total [
      	^ items at: index max: 1
      ]
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Counter >> total [
      	^ left + (right * 2)
      ]
    SOLUTION
      Counter >> total [
      	^ left + right * 2
      ]
    DIFFERENT
  end

  def test_keeps_cascades_apart_from_keyword_messages
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Grid >> fill [
      	items at: 1 put: 2
      ]
    SOLUTION
      Grid >> fill [
      	items at: 1; put: 2
      ]
    DIFFERENT
  end

  def test_keeps_class_methods_apart_from_instance_methods
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Greeter >> greet [
      	^ 'Hello'
      ]
    SOLUTION
      Greeter class >> greet [
      	^ 'Hello'
      ]
    DIFFERENT
  end

  def test_keeps_classes_apart_from_traits
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Class {
      	#name : #Greeter
      }
    SOLUTION
      Trait {
      	#name : #Greeter
      }
    DIFFERENT
  end

  def test_keeps_equals_apart_from_identity
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Counter >> isOne [
      	^ count = 1
      ]
    SOLUTION
      Counter >> isOne [
      	^ count == 1
      ]
    DIFFERENT
  end

  def test_keeps_method_categories
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { #category : #accessing }
      Counter >> total [
      	^ 0
      ]
    SOLUTION
      { #category : #testing }
      Counter >> total [
      	^ 0
      ]
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Counter >> reset [
      	count := 0.
      	total := 0
      ]
    SOLUTION
      Counter >> reset [
      	total := 0.
      	count := 0
      ]
    DIFFERENT
  end
end
