require "test_helper"

class ErlangRepresentationNamesTest < RosettaTest
  track "erlang"

  def test_renames_atoms_that_are_function_names
    assert_names(
      <<~SOLUTION,
        start() -> spawn(fun start/0).
      SOLUTION
      placeholders: %w[start],
      unchanged: %w[spawn]
    )
  end

  def test_renames_callbacks
    assert_names(
      <<~SOLUTION,
        -callback init(term()) -> ok.
      SOLUTION
      placeholders: %w[init],
      unchanged: %w[term ok]
    )
  end

  def test_renames_comprehension_variables
    assert_names(
      <<~SOLUTION,
        double(Items) -> [Item * 2 || Item <- Items].
      SOLUTION
      placeholders: %w[double Items Item],
      unchanged: %w[]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        leap_year(Year) -> Year rem 4 == 0.
      SOLUTION
      placeholders: %w[leap_year Year],
      unchanged: %w[rem]
    )
  end

  def test_renames_helper_functions
    assert_names(
      <<~SOLUTION,
        add(Left, Right) -> double(Left) + Right.
        double(Count) -> Count * 2.
      SOLUTION
      placeholders: %w[add Left Right double Count],
      unchanged: %w[]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        -define(LIMIT, 10).
        within(Count) -> Count < ?LIMIT.
      SOLUTION
      placeholders: %w[LIMIT within Count],
      unchanged: %w[]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        -module(leap).
      SOLUTION
      placeholders: %w[leap],
      unchanged: %w[]
    )
  end

  def test_renames_records_and_fields
    assert_names(
      <<~SOLUTION,
        -record(account, {balance = 0}).
        amount(#account{balance = Balance}) -> Balance.
      SOLUTION
      placeholders: %w[account balance amount Balance],
      unchanged: %w[]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        -type amount() :: integer().
      SOLUTION
      placeholders: %w[amount],
      unchanged: %w[integer]
    )
  end

  def test_renames_variables_in_case_clauses
    assert_names(
      <<~SOLUTION,
        check(Result) ->
            case Result of
                {ok, Value} -> Value;
                _ -> 0
            end.
      SOLUTION
      placeholders: %w[check Result Value],
      unchanged: %w[ok]
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        first({Name, [Head | Tail]}) -> {Name, Head, Tail}.
      SOLUTION
      placeholders: %w[first Name Head Tail],
      unchanged: %w[]
    )
  end

  def test_renames_variables_of_funs
    assert_names(
      <<~SOLUTION,
        double(Items) ->
            Twice = fun(Item) -> Item * 2 end,
            lists:map(Twice, Items).
      SOLUTION
      placeholders: %w[double Items Twice Item],
      unchanged: %w[lists map]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        add(Left, Right) -> Left + Right.
      SOLUTION
      placeholders: %w[add Left Right],
      unchanged: %w[]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        biggest(Items) -> lists:max(Items).
      SOLUTION
      placeholders: %w[biggest Items],
      unchanged: %w[lists max]
    )
  end

  def test_keeps_atoms
    assert_names(
      <<~SOLUTION,
        status() -> ok.
      SOLUTION
      placeholders: %w[status],
      unchanged: %w[ok]
    )
  end

  def test_keeps_capitalised_quoted_atoms
    assert_names(
      <<~SOLUTION,
        status() -> 'Ok'.
      SOLUTION
      placeholders: %w[status],
      unchanged: ["Ok"]
    )
  end

  def test_keeps_quoted_atoms_that_need_quotes
    assert_names(
      <<~SOLUTION,
        status() -> 'hello world'.
      SOLUTION
      placeholders: %w[status],
      unchanged: ["hello world"]
    )
  end

  def test_keeps_predefined_macros
    assert_names(
      <<~SOLUTION,
        name() -> ?MODULE.
      SOLUTION
      placeholders: %w[name],
      unchanged: %w[MODULE]
    )
  end
end
