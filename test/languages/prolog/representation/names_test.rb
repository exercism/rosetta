require "test_helper"

class PrologRepresentationNamesTest < RosettaTest
  track "prolog"

  def test_renames_facts
    assert_names(
      <<~SOLUTION,
        colour(red).
      SOLUTION
      placeholders: %w[colour],
      unchanged: %w[red]
    )
  end

  def test_renames_grammar_rules
    assert_names(
      <<~SOLUTION,
        greeting --> [hello], name.
      SOLUTION
      placeholders: %w[greeting],
      unchanged: %w[hello name]
    )
  end

  def test_renames_predicates_wherever_they_appear
    assert_names(
      <<~SOLUTION,
        run(Items) :- maplist(show, Items).
        show(_).
      SOLUTION
      placeholders: %w[run Items show],
      unchanged: %w[maplist]
    )
  end

  def test_renames_rules_without_arguments
    assert_names(
      <<~SOLUTION,
        main :- print(hello).
      SOLUTION
      placeholders: %w[main],
      unchanged: %w[print hello]
    )
  end

  def test_renames_rules
    assert_names(
      <<~SOLUTION,
        positive(Count) :- Count > 0.
      SOLUTION
      placeholders: %w[positive Count],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        add(Left, Right, Sum) :- Sum is Left + Right.
      SOLUTION
      placeholders: %w[add Left Right Sum],
      unchanged: %w[]
    )
  end

  def test_keeps_atoms
    assert_names(
      <<~SOLUTION,
        colour(red).
      SOLUTION
      placeholders: %w[colour],
      unchanged: %w[red]
    )
  end

  def test_keeps_capitalised_quoted_atoms
    assert_names(
      <<~SOLUTION,
        status('Ok').
      SOLUTION
      placeholders: %w[status],
      unchanged: %w[Ok]
    )
  end

  def test_keeps_library_predicates
    assert_names(
      <<~SOLUTION,
        biggest(Items, Max) :- max_list(Items, Max).
      SOLUTION
      placeholders: %w[biggest Items Max],
      unchanged: %w[max_list]
    )
  end

  def test_keeps_qualified_library_predicates
    assert_names(
      <<~SOLUTION,
        biggest(Items, Max) :- lists:max_list(Items, Max).
      SOLUTION
      placeholders: %w[biggest Items Max],
      unchanged: %w[lists max_list]
    )
  end

  def test_keeps_quoted_atoms_that_need_quotes
    assert_names(
      <<~SOLUTION,
        status('hello world').
      SOLUTION
      placeholders: %w[status],
      unchanged: ["hello world"]
    )
  end
end
