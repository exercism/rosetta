require "test_helper"

class YAMLScriptRepresentationEquivalentsTest < RosettaTest
  track "yamlscript"

  def test_groups_bindings_into_a_vector
    assert_same_representation <<~SOLUTION, <<~SAME
      loop index 0:
        recur: index
    SOLUTION
      loop [index 0]:
        recur: index
    SAME
  end

  def test_groups_several_results_of_a_cond_with_do
    assert_same_representation <<~SOLUTION, <<~SAME
      cond:
        ready:
          say: 'One'
          say: 'Two'
    SOLUTION
      =>: cond(ready do(say('One') say('Two')))
    SAME
  end

  def test_groups_several_results_of_a_then_with_do
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready:
        then:
          say: 'One'
          say: 'Two'
        else: 2
    SOLUTION
      =>: if(ready do(say('One') say('Two')) 2)
    SAME
  end

  def test_groups_the_words_of_a_test_into_a_call
    solution = <<~SOLUTION
      when add one two:
        say: 'Yes'
    SOLUTION
    assert_same_representation solution, <<~SAME
      when (add one two):
        say: 'Yes'
    SAME
    refute_same_representation solution, <<~DIFFERENT
      =>: when(add one two say('Yes'))
    DIFFERENT
  end

  def test_joins_a_value_to_the_operator_at_the_end_of_its_key
    assert_same_representation <<~SOLUTION, <<~SAME
      (size > 1) ||:
        die: 'Too small'
    SOLUTION
      =>: (size > 1) || die('Too small')
    SAME
  end

  def test_puts_the_value_in_place_of_an_underscore
    assert_same_representation <<~SOLUTION, <<~SAME
      filter _ numbers: odd?
    SOLUTION
      =>: filter(odd? numbers)
    SAME
  end

  def test_treats_a_method_below_a_key_as_called_on_the_key
    assert_same_representation <<~SOLUTION, <<~SAME
      uc(text):
        .split()
        .first()
    SOLUTION
      =>: uc(text).split().first()
    SAME
  end

  def test_treats_arrow_keys_as_their_values
    assert_same_representation <<~SOLUTION, <<~SAME
      defn one():
        =>: 1
    SOLUTION
      defn one(): 1
    SAME
  end

  def test_treats_colon_calls_as_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      name =: text:uc
    SOLUTION
      name =: text.uc()
    SAME
  end

  def test_treats_cond_as_a_call
    assert_same_representation <<~SOLUTION, <<~SAME
      cond:
        ready: 1
        else: 2
    SOLUTION
      =>: cond(ready 1 :else 2)
    SAME
  end

  def test_treats_else_in_case_condp_and_condf_as_an_arrow
    assert_same_representation <<~SOLUTION, <<~SAME
      case size:
        1: 'one'
        else: 'many'
      condp eq size:
        1: 'one'
        else: 'many'
      condf size:
        odd?: 'odd'
        else: 'even'
    SOLUTION
      case size:
        1: 'one'
        =>: 'many'
      condp eq size:
        1: 'one'
        =>: 'many'
      condf size:
        odd?: 'odd'
        =>: 'even'
    SAME
  end

  def test_treats_else_in_cond_as_an_arrow
    assert_same_representation <<~SOLUTION, <<~SAME
      cond:
        ready: 1
        else: 2
    SOLUTION
      cond:
        ready: 1
        =>: 2
    SAME
  end

  def test_treats_lists_as_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      size =: (count items)
    SOLUTION
      size =: count(items)
    SAME
  end

  def test_treats_pairs_as_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      say: 'Hello'
    SOLUTION
      =>: say('Hello')
    SAME
  end

  def test_treats_pairs_below_a_key_as_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      when ready:
        say: 'One'
        say: 'Two'
    SOLUTION
      =>: when(ready say('One') say('Two'))
    SAME
  end

  def test_treats_pairs_with_several_words_as_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      pow 2: size - 1
    SOLUTION
      =>: pow(2 (size - 1))
    SAME
  end

  def test_treats_postfix_operators_as_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      add: one.# two.? three.! four.++ five.-- six.@
    SOLUTION
      add: one.count() two.truey?() three.falsey?() four.inc() five.dec() six.deref()
    SAME
  end

  def test_treats_question_mark_keys_as_ordinary_keys
    assert_same_representation <<~SOLUTION, <<~SAME
      ? say
      : 'Hello'
    SOLUTION
      say: 'Hello'
    SAME
  end

  def test_treats_then_and_else_as_the_branches_of_if
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready:
        then: 1
        else: 2
    SOLUTION
      if ready 1: 2
    SAME
  end
end
