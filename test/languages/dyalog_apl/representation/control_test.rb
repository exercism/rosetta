require "test_helper"

class DyalogAplRepresentationControlTest < RosettaTest
  track "dyalog-apl"

  def test_ignores_case_of_control_words
    assert_same_representation <<-'SOLUTION', <<-'SAME'
 result←Pick items
 :IF items
     result←1
 :ELSE
     result←2
 :ENDIF
    SOLUTION
 result←Pick items
 :if items
     result←1
 :else
     result←2
 :endif
    SAME
  end

  def test_ignores_the_diamond_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      Total←{count←+/⍵ ⋄ count×2}
    SOLUTION
      Total←{
          count←+/⍵
          count×2
      }
    SAME
  end

  def test_joins_statements_on_separate_lines
    assert_same_representation <<~SOLUTION, <<~SAME
      Total←{count←+/⍵
      count×2}
    SOLUTION
      Total←{count←+/⍵ ⋄ count×2}
    SAME
  end

  def test_keeps_dfns_apart_from_traditional_functions
    refute_same_representation <<~SOLUTION, <<-'DIFFERENT'
      Total←{+/⍵}
    SOLUTION
 result←Total items
 result←+/items
    DIFFERENT
  end

  def test_keeps_guards_apart_from_error_guards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Pick←{⍵=0:1 ⋄ 2}
    SOLUTION
      Pick←{⍵=0::1 ⋄ 2}
    DIFFERENT
  end

  def test_keeps_guards_apart_from_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Pick←{⍵=0:1 ⋄ 2}
    SOLUTION
      Pick←{⍵=0 ⋄ 1 ⋄ 2}
    DIFFERENT
  end

  def test_keeps_if_apart_from_while
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
 result←Pick items
 :While items
     result←1
 :End
    SOLUTION
 result←Pick items
 :If items
     result←1
 :End
    DIFFERENT
  end

  def test_keeps_in_apart_from_in_each
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
 result←Pick items
 :For item :In items
     result←item
 :End
    SOLUTION
 result←Pick items
 :For item :InEach items
     result←item
 :End
    DIFFERENT
  end

  def test_keeps_the_order_of_guards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Pick←{⍵=0:1 ⋄ 2}
    SOLUTION
      Pick←{⍵=0:2 ⋄ 1}
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Total←{count←+/⍵ ⋄ count×2}
    SOLUTION
      Total←{count←+/⍵ ⋄ count×3}
    DIFFERENT
  end

  def test_treats_end_as_the_full_word_of_a_loop
    assert_same_representation <<-'SOLUTION', <<-'SAME'
 result←Pick items
 :For item :In items
     result←item
 :End
    SOLUTION
 result←Pick items
 :For item :In items
     result←item
 :EndFor
    SAME
  end

  def test_treats_end_as_the_full_word
    assert_same_representation <<-'SOLUTION', <<-'SAME'
 result←Pick items
 :If items
     result←1
 :End
    SOLUTION
 result←Pick items
 :If items
     result←1
 :EndIf
    SAME
  end
end
