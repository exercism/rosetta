require "test_helper"

class ElmTracksOnTracksOnTracksAnalysisTest < RosettaTest
  track "elm"
  exercise "tracks-on-tracks-on-tracks"

  def test_add_language_with_append
    assert_comments ["elm.tracks-on-tracks-on-tracks.use_cons (essential)"], <<~SOLUTION
      addLanguage language languages =
          [ language ] ++ languages
    SOLUTION
  end

  def test_allows_add_language_with_cons_as_a_function
    assert_comments [], <<~SOLUTION
      addLanguage =
          (::)
    SOLUTION
  end

  def test_count_languages_with_a_fold
    assert_comments ["elm.tracks-on-tracks-on-tracks.use_length (essential)"], <<~'SOLUTION'
      countLanguages languages =
          List.foldl (\_ count -> count + 1) 0 languages
    SOLUTION
  end

  def test_exciting_list_without_case
    assert_comments ["elm.tracks-on-tracks-on-tracks.use_case (essential)"], <<~SOLUTION
      excitingList languages =
          List.member "Elm" (List.take 2 languages)
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      addLanguage language languages =
          language :: languages


      countLanguages languages =
          List.length languages


      reverseList languages =
          List.reverse languages


      excitingList languages =
          case languages of
              "Elm" :: _ ->
                  True

              _ ->
                  False
    SOLUTION
  end

  def test_reverse_list_with_a_fold
    assert_comments ["elm.tracks-on-tracks-on-tracks.use_reverse (essential)"], <<~SOLUTION
      reverseList languages =
          List.foldl (::) [] languages
    SOLUTION
  end
end
