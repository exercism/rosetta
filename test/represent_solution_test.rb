require "test_helper"

class RepresentSolutionTest < Minitest::Test
  include CaptureSentry

  def represent(track_slug, files) = Rosetta::RepresentSolution.(track_slug, files)

  def test_a_solution_that_does_not_parse_gets_no_representation_and_is_reported_to_sentry
    files = { "helper.rb" => "x = 1\n", "two_fer.rb" => "def two_fer(name)\n  name +\nend\n" }
    reports, result = capture_sentry { Rosetta::RepresentSolution.("ruby", files, exercise_slug: "two-fer") }

    assert_nil result.representation
    assert_empty result.mapping
    assert_equal "parse_error", result.reason
    assert_equal Rosetta::Languages::Ruby::Representation::Spec.version, result.version

    assert_equal 1, reports.size
    event = reports.first
    assert_equal "A ruby solution file doesn't parse", event.message
    assert_equal :warning, event.level
    assert_equal({ track: "ruby", exercise: "two-fer" }, event.tags)
    assert_equal({ track: "ruby", exercise: "two-fer", file: "two_fer.rb", line: 1, column: 1, node: "ERROR",
                   message: "The code has a syntax error" }, event.contexts[:parse_error])
    assert_equal %w[parse_error ruby], event.fingerprint
  end

  def test_the_report_says_where_a_token_is_missing
    reports, = capture_sentry { represent("c", { "a.c" => "int f() {\n  return 1\n}\n" }) }
    error = reports.first.contexts[:parse_error]
    assert_equal ["MISSING ;", 2, 11], error.values_at(:node, :line, :column)
  end

  def test_a_track_with_no_language_is_not_supported_and_is_not_reported
    reports, result = capture_sentry { represent("phix", { "a.e" => "x" }) }

    assert_empty reports
    assert_nil result.representation
    assert_equal "not_supported", result.reason
    assert_nil result.version
  end

  def test_a_solution_that_nests_too_deeply_still_gets_no_representation
    result = represent("ruby", { "a.rb" => ("[" * 2_000) + ("]" * 2_000) })

    assert_nil result.representation
    assert_equal "too_deep", result.reason
  end
end
