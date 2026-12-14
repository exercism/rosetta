require "test_helper"

class RepresentSolutionTest < Minitest::Test
  def represent(track_slug, files) = Rosetta::RepresentSolution.(track_slug, files)

  def test_a_solution_that_does_not_parse_gets_no_representation_and_says_where
    result = represent("ruby", { "helper.rb" => "x = 1\n", "two_fer.rb" => "def two_fer(name)\n  name +\nend\n" })

    assert_nil result.representation
    assert_empty result.mapping
    assert_equal "parse_error", result.reason
    assert_equal "The code has a syntax error", result.message
    assert_equal({ parse_error: { file: "two_fer.rb", line: 1, column: 1 } }, result.details)
    assert_equal Rosetta::Languages::Ruby::Representation::Spec.version, result.version
  end

  def test_a_file_with_no_place_for_the_error_still_gives_its_name
    result = represent("php", { "a.php" => "just text\n" })
    assert_equal "The file holds no PHP code", result.message
    assert_equal({ parse_error: { file: "a.php", line: nil, column: nil } }, result.details)
  end

  def test_a_track_with_no_language_is_not_supported
    result = represent("phix", { "a.e" => "x" })

    assert_nil result.representation
    assert_equal "not_supported", result.reason
    assert_empty result.details
    assert_nil result.version
  end

  def test_a_solution_that_nests_too_deeply_still_gets_no_representation
    result = represent("ruby", { "a.rb" => ("[" * 2_000) + ("]" * 2_000) })

    assert_nil result.representation
    assert_equal "too_deep", result.reason
  end
end
