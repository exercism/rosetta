require "test_helper"

class ElmGottaSnatchEmAllAnalysisTest < RosettaTest
  track "elm"
  exercise "gotta-snatch-em-all"

  def test_allows_extra_cards_with_diff_after_exposing_everything
    assert_comments [], <<~SOLUTION
      import Set exposing (..)


      extraCards left right =
          diff left right |> size
    SOLUTION
  end

  def test_allows_extra_cards_with_diff_from_an_aliased_import
    assert_comments [], <<~SOLUTION
      import Set as S exposing (diff)


      extraCards left right =
          diff left right |> S.size
    SOLUTION
  end

  def test_boring_cards_without_fold
    assert_comments ["elm.gotta-snatch-em-all.boringCards_use_fold (actionable)"], <<~SOLUTION
      boringCards collections =
          case collections of
              [] ->
                  []

              first :: _ ->
                  Set.toList (Set.intersect first first)
    SOLUTION
  end

  def test_boring_cards_without_intersect
    assert_comments ["elm.gotta-snatch-em-all.use_intersect (essential)"], <<~SOLUTION
      boringCards collections =
          []
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      newCollection card =
          Set.singleton card


      removeDuplicates cards =
          Set.fromList cards |> Set.toList


      extraCards left right =
          Set.diff left right |> Set.size


      boringCards collections =
          List.foldl Set.intersect Set.empty collections |> Set.toList


      totalCards collections =
          List.foldr Set.union Set.empty collections |> Set.size


      splitShinyCards collection =
          Set.partition isShiny collection
    SOLUTION
  end

  def test_extra_cards_with_its_own_diff_after_exposing_everything
    assert_comments ["elm.gotta-snatch-em-all.use_diff (essential)"], <<~SOLUTION
      import Set exposing (..)


      diff left right =
          left


      extraCards left right =
          diff left right |> size
    SOLUTION
  end

  def test_extra_cards_without_diff_after_exposing_everything
    assert_comments ["elm.gotta-snatch-em-all.use_diff (essential)"], <<~'SOLUTION'
      import Set exposing (..)


      extraCards left right =
          filter (\card -> not (member card right)) left |> size
    SOLUTION
  end

  def test_extra_cards_without_diff
    assert_comments ["elm.gotta-snatch-em-all.use_diff (essential)"], <<~'SOLUTION'
      extraCards left right =
          Set.filter (\card -> not (Set.member card right)) left |> Set.size
    SOLUTION
  end

  def test_new_collection_without_singleton
    assert_comments ["elm.gotta-snatch-em-all.use_singleton (actionable)"], <<~SOLUTION
      newCollection card =
          Set.fromList [ card ]
    SOLUTION
  end

  def test_remove_duplicates_without_set
    assert_comments ["elm.gotta-snatch-em-all.use_set (essential)"], <<~SOLUTION
      removeDuplicates cards =
          List.Extra.unique cards
    SOLUTION
  end

  def test_split_shiny_cards_without_partition
    assert_comments ["elm.gotta-snatch-em-all.use_partition (essential)"], <<~SOLUTION
      splitShinyCards collection =
          ( [], Set.toList collection )
    SOLUTION
  end

  def test_total_cards_without_fold
    assert_comments ["elm.gotta-snatch-em-all.totalCards_use_fold (actionable)"], <<~SOLUTION
      totalCards collections =
          Set.size (Set.union Set.empty Set.empty)
    SOLUTION
  end

  def test_total_cards_without_union
    assert_comments ["elm.gotta-snatch-em-all.use_union (essential)"], <<~SOLUTION
      totalCards collections =
          0
    SOLUTION
  end
end
