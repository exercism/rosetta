require "test_helper"

class JRepresentationDefinitionsTest < RosettaTest
  track "j"

  def test_ignores_adverb_define
    assert_same_representation <<~SOLUTION, <<~SAME
      apply =: adverb define
        u y
      )
    SOLUTION
      apply =: 1 : 0
        u y
      )
    SAME
  end

  def test_ignores_dyad_define
    assert_same_representation <<~SOLUTION, <<~SAME
      add =: dyad define
        x + y
      )
    SOLUTION
      add =: 4 : 0
        x + y
      )
    SAME
  end

  def test_ignores_monad_define
    assert_same_representation <<~SOLUTION, <<~SAME
      increase =: monad define
        y + 1
      )
    SOLUTION
      increase =: 3 : 0
        y + 1
      )
    SAME
  end

  def test_ignores_verb_define
    assert_same_representation <<~SOLUTION, <<~SAME
      increase =: verb define
        y + 1
      )
    SOLUTION
      increase =: 3 : 0
        y + 1
      )
    SAME
  end

  def test_keeps_a_direct_definition_with_an_empty_dyadic_body_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      double =: {{ y
      :
      }}
    SOLUTION
      double =: 3 : 0
        y
      :
      )
    DIFFERENT
  end

  def test_keeps_an_empty_dyadic_body
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pick =: 3 : 0
        y
      :
      )
    SOLUTION
      pick =: 3 : 0
        y
      )
    DIFFERENT
  end

  def test_keeps_monads_apart_from_dyads
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      increase =: 3 : 0
        y + 1
      )
    SOLUTION
      increase =: 4 : 0
        y + 1
      )
    DIFFERENT
  end

  def test_keeps_the_dyadic_body_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pick =: 3 : 0
        y
      :
        x
      )
    SOLUTION
      pick =: 3 : 0
        y
        x
      )
    DIFFERENT
  end

  def test_reads_direct_definitions_with_a_dyad_marker
    assert_same_representation <<~SOLUTION, <<~SAME
      first =: {{)d y }}
    SOLUTION
      first =: 4 : 0
        y
      )
    SAME
  end

  def test_reads_direct_definitions_with_a_dyadic_body
    assert_same_representation <<~SOLUTION, <<~SAME
      pick =: {{
        y
      :
        x
      }}
    SOLUTION
      pick =: 3 : 0
        y
      :
        x
      )
    SAME
  end

  def test_reads_direct_definitions_with_a_type_marker
    assert_same_representation <<~SOLUTION, <<~SAME
      add =: {{)v x + y }}
    SOLUTION
      add =: 3 : 0
        x + y
      )
    SAME
  end

  def test_reads_nested_direct_definitions_on_their_own
    assert_same_representation <<~SOLUTION, <<~SAME
      outer =: {{ {{ x + y }} y }}
    SOLUTION
      outer =: 3 : 0
        {{ x + y }} y
      )
    SAME
  end

  def test_treats_direct_definitions_as_adverbs
    assert_same_representation <<~SOLUTION, <<~SAME
      apply =: {{ u y }}
    SOLUTION
      apply =: 1 : 0
        u y
      )
    SAME
  end

  def test_treats_direct_definitions_as_conjunctions
    assert_same_representation <<~SOLUTION, <<~SAME
      apply =: {{ u v y }}
    SOLUTION
      apply =: 2 : 0
        u v y
      )
    SAME
  end

  def test_treats_direct_definitions_as_dyads
    assert_same_representation <<~SOLUTION, <<~SAME
      add =: {{ x + y }}
    SOLUTION
      add =: 4 : 0
        x + y
      )
    SAME
  end

  def test_treats_direct_definitions_as_monads
    assert_same_representation <<~SOLUTION, <<~SAME
      increase =: {{ y + 1 }}
    SOLUTION
      increase =: 3 : 0
        y + 1
      )
    SAME
  end

  def test_treats_direct_definitions_that_set_x_as_dyads
    assert_same_representation <<~SOLUTION, <<~SAME
      pick =: {{
        x =. 1
        y
      }}
    SOLUTION
      pick =: 3 : 0
        x =. 1
        y
      )
    SAME
  end

  def test_treats_direct_definitions_with_m_as_adverbs
    assert_same_representation <<~SOLUTION, <<~SAME
      apply =: {{ m + y }}
    SOLUTION
      apply =: 1 : 0
        m + y
      )
    SAME
  end

  def test_treats_direct_definitions_with_n_as_conjunctions
    assert_same_representation <<~SOLUTION, <<~SAME
      apply =: {{ n + y }}
    SOLUTION
      apply =: 2 : 0
        n + y
      )
    SAME
  end
end
