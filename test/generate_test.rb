require "test_helper"

class GenerateTest < Minitest::Test
  include CaptureSentry

  def generate(outputs, solution_files = { "a.rb" => "x = 1" }, **options)
    Rosetta::Generate.("ruby", solution_files, outputs:, **options)
  end

  def test_returns_the_outputs_asked_for_in_order
    assert_equal %i[snippet representation], generate(%i[snippet representation]).keys
    assert_equal %i[representation], generate(%i[representation representation]).keys
  end

  def test_the_representation_has_its_mapping_and_version
    output = generate(%i[representation], { "a.rb" => "def f(x) = x" })[:representation]
    assert_equal({ "PLACEHOLDER_1" => "f", "PLACEHOLDER_2" => "x" }, output[:mapping])
    assert_equal Rosetta::Languages::Ruby::Representation::Spec.version, output[:version]
    refute_nil output[:representation]
  end

  def test_a_solution_that_cant_be_represented_gets_an_error_with_the_version
    output = generate(%i[representation], { "a.rb" => ("[" * 2_000) + ("]" * 2_000) })[:representation]
    assert_equal({ error: "too_deep", message: "The code nests too deeply",
                   version: Rosetta::Languages::Ruby::Representation::Spec.version }, output)
  end

  def test_the_exercise_files_make_no_difference_to_the_representation
    solution = { "two_fer.rb" => "class TwoFer\n  def self.two_fer(who) = who\nend" }
    tests = { "two_fer_test.rb" => "class TwoFerTest\n  def test_x = assert_equal('x', TwoFer.two_fer('x'))\nend" }
    assert_equal generate(%i[representation], solution), generate(%i[representation], solution, exercise_files: tests)
  end

  def test_exercise_files_over_their_limit_make_the_representation_too_large
    tests = { "t.rb" => "x" * (Rosetta::MAX_EXERCISE_BYTES + 1) }
    assert_equal "too_large", generate(%i[representation], exercise_files: tests)[:representation][:error]
  end

  def test_the_analysis_has_the_exercises_comments_and_its_version
    solution = { "leap.rb" => "class Year\n  def self.leap?(year) = Date.leap?(year)\nend\n" }
    assert_equal({ comments: [{ comment: "ruby.leap.std_lib", type: "actionable" }],
                   version: Rosetta::Languages::Ruby::Analysis::Spec.version },
      generate(%i[analysis], solution, exercise_slug: "leap")[:analysis])
  end

  def test_an_analysis_that_cant_parse_its_main_file_gets_an_error_with_the_version
    output = generate(%i[analysis], { "leap.rb" => "def x(" }, exercise_slug: "leap")[:analysis]
    assert_equal({ error: "parse_error", message: "The code has a syntax error",
                   version: Rosetta::Languages::Ruby::Analysis::Spec.version }, output)
  end

  def test_the_analysis_and_representation_each_get_their_own_tree
    solution = { "leap.rb" => "class Year\n  def self.leap?(year) = Date.leap?(year)\nend\n" }
    outputs = generate(%i[representation analysis], solution, exercise_slug: "leap")
    assert_equal(["ruby.leap.std_lib"], outputs[:analysis][:comments].map { |comment| comment[:comment] })
    refute_nil outputs[:representation][:representation]
  end

  def test_a_solution_read_by_another_tracks_language_keeps_its_tracks_versions
    files = { "basics.sh" => "#!/bin/sh\n# Task 1\nawk '{ print $1 }' ./passwd\n" }
    config = { ".meta/config.json" => '{"files": {"solution": ["basics.sh"]}}' }
    output = Rosetta::Generate.("awk", files, outputs: %i[representation snippet analysis], exercise_files: config)
    assert_equal Rosetta::Languages::Awk::Representation::Spec.version, output[:representation][:version]
    assert_equal({ snippet: "awk '{ print $1 }' ./passwd\n", version: Rosetta::Languages::Awk::Snippet::Spec.version },
      output[:snippet])
    assert_equal "not_supported", output[:analysis][:error]
  end

  def test_a_track_without_analysis_rules_gets_not_supported
    output = Rosetta::Generate.("haskell", { "a.hs" => "x = 1" }, outputs: %i[analysis])[:analysis]
    assert_equal "not_supported", output[:error]
  end

  def test_an_error_in_the_representation_is_reported_to_sentry
    event, output = report_of_error_in(Rosetta::Engine::Represent, :representation)
    assert_equal "internal_error", output[:error]
    assert_report event, :representation
  end

  def test_an_error_in_the_snippet_is_reported_to_sentry
    event, output = report_of_error_in(Rosetta::Languages::Ruby::Snippet::Spec, :snippet)
    assert_equal "internal_error", output[:error]
    assert_report event, :snippet
  end

  def test_an_error_in_the_analysis_is_reported_to_sentry
    event, output = report_of_error_in(Rosetta::Engine::Analyse, :analysis)
    assert_equal "internal_error", output[:error]
    assert_report event, :analysis
  end

  def test_unknown_outputs_raise
    assert_raises(ArgumentError) { generate(%i[summary]) }
  end

  def test_outputs_are_required
    assert_raises(ArgumentError) { Rosetta::Generate.("ruby", { "a.rb" => "x = 1" }) }
  end

  private
  # Makes the command raise an error that quotes the student's code, as a
  # KeyError's message can, and generates the output. Returns the event sent
  # to Sentry and the output.
  def report_of_error_in(command, output)
    raising = Module.new { def call(*, **) = raise(KeyError, "key not found: \"secret_name\"") }
    command.singleton_class.prepend(raising)
    events = outputs = nil
    _, log = capture_io do
      events, outputs = capture_sentry { generate([output], { "leap.rb" => "secret_name = 1\n" }, exercise_slug: "leap") }
    end
    assert_includes log, "ruby/leap #{output}: KeyError"
    assert_equal 1, events.size
    [events.first, outputs[output]]
  ensure
    raising&.send(:remove_method, :call)
  end

  def assert_report(event, output)
    assert_equal({ track: "ruby", exercise: "leap", output: output.to_s }, event.tags)
    assert_equal 1, event.exception.values.size
    exception = event.exception.values.first
    assert_equal "Rosetta::InternalError", exception.type
    assert_equal "KeyError in the #{output} (Rosetta::InternalError)", exception.value
    refute_empty exception.stacktrace.frames
  end
end
