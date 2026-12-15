require "test_helper"
require "tracks_to_test"

class TracksToTestTest < Minitest::Test
  def test_one_languages_files_need_only_its_tests
    assert_tracks %w[elixir], "test/languages/elixir/snippet/fixtures/removes-doc/solution.ex"
    assert_tracks %w[elixir], "lib/rosetta/languages/elixir/snippet/spec.rb"
    assert_tracks %w[elixir], "transition/elixir/representer.md"
    assert_tracks %w[common-lisp], "test/golden/common-lisp/differences.yml"
    assert_tracks %w[ruby], "test/fixtures/requests/ruby/two-fer/request.json"
  end

  def test_several_languages_files_need_each_languages_tests
    assert_tracks %w[common-lisp elixir], "test/languages/elixir/a.ex", "test/languages/common_lisp/a.lisp"
  end

  def test_a_folder_can_differ_from_its_tracks_slug
    assert_tracks %w[8th], "lib/rosetta/languages/eighth/common/spec.rb"
    assert_tracks %w[8th], "test/languages/8th/snippet/fixtures/a/solution.8th"
    assert_tracks %w[x86-64-assembly], "transition/x8664_assembly/representer.md"
    assert_tracks %w[x86-64-assembly], "test/languages/x86_64_assembly/snippet/fixtures/a/solution.asm"
  end

  def test_any_other_file_needs_every_test
    assert_tracks [], "lib/rosetta/engine/snippet.rb"
    assert_tracks [], "lib/rosetta/languages.rb"
    assert_tracks [], "test/golden/README.md"
    assert_tracks [], "test/languages/elixir/a.ex", "README.md"
    assert_tracks [], "test/languages/removed_language/a.ex"
    assert_tracks []
  end

  def test_changed_rules_need_the_tests_of_the_languages_that_use_them
    assert_tracks %w[javascript typescript], "lib/rosetta/languages/javascript/common/spec.rb"
    assert_tracks %w[delphi free-pascal], "lib/rosetta/languages/free_pascal/common/spec.rb"
    assert_tracks %w[awk bash], "lib/rosetta/languages/bash/common/spec.rb"
  end

  def test_only_changed_rules_affect_other_languages
    assert_tracks %w[javascript], "test/languages/javascript/snippet/fixtures/a/solution.js"
    assert_tracks %w[typescript], "lib/rosetta/languages/typescript/common/spec.rb"
  end

  def test_the_explanation_gives_the_reason_for_each_track
    assert_equal <<~TEXT.chomp, TracksToTest.new(["lib/rosetta/languages/bash/common/spec.rb"]).explanation
      Running the shared tests, and the tests of:
        awk, because it uses bash's rules
        bash, because the change touches lib/rosetta/languages/bash/common/spec.rb
    TEXT
    assert_equal "Running every test, because README.md doesn't belong to one language",
      TracksToTest.new(["test/languages/elixir/a.ex", "README.md"]).explanation
  end

  private
  def assert_tracks(tracks, *files) = assert_equal(tracks, TracksToTest.new(files).tracks)
end
