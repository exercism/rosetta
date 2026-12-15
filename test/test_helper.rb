$LOAD_PATH.unshift(File.expand_path("../lib", __dir__))

require "rosetta"
require "minitest/autorun"
require "minitest/pride" if $stdout.tty?

class RosettaTest < Minitest::Test
  # Every language's test sets this, and the helpers below use it.
  def self.track(slug = nil) = slug ? @track = slug : @track
  def track = self.class.track

  # An analysis's test class names its exercise. Without one, the language's
  # general analysis runs.
  def self.exercise(slug = nil) = slug ? @exercise = slug : @exercise
  def exercise = self.class.exercise

  # The code is one file's text, or a hash of files by their names.
  def represent(code, filename: default_filename) = Rosetta::RepresentSolution.(track, files(code, filename))

  def files(code, filename = default_filename) = code.is_a?(Hash) ? code : { filename => code }

  # A solution file with the language's first extension, as the engine
  # ignores files with other extensions.
  def default_filename
    language = Rosetta::Languages.for(track)
    language.respond_to?(:extensions) ? "solution#{language.extensions.first}" : "solution"
  end

  def assert_same_representation(code, other, **options)
    assert_equal represent(code, **options).representation, represent(other, **options).representation
  end

  # Both solutions must get a representation, so a syntax error in one of
  # them can't pass the test.
  def refute_same_representation(code, other, **options)
    representations = [code, other].map { |source| represent(source, **options).representation }
    representations.each { |representation| refute_nil representation }
    refute_equal(*representations)
  end

  # The expected text is the representation, then a blank line and each
  # placeholder with the name it replaced, such as "PLACEHOLDER_1: Maths".
  def assert_representation(code, expected)
    result = represent(code)
    refute_nil result.representation, "The solution got no representation: #{result.reason}"
    names = result.mapping.map { |placeholder, name| "#{placeholder}: #{name}\n" }
    assert_equal expected, [result.representation, "\n", *(["\n"] if names.any?), *names].join
  end

  # placeholders lists every name that gets a placeholder, in the order of the
  # placeholders. Each name in unchanged must appear in the representation as written.
  def assert_names(code, placeholders:, unchanged:)
    result = represent(code)
    refute_nil result.representation, "The solution got no representation: #{result.reason}"
    assert_equal placeholders, result.mapping.values, "The names renamed differ"
    unchanged.each do |name|
      assert_match(/(?<![\w@?!])#{Regexp.escape(name)}(?![\w?!])/, result.representation, "#{name} should keep its name")
    end
  end

  def assert_snippet(code, expected)
    assert_equal expected, generate(code, :snippet)[:snippet]
  end

  # Each comment is its key and type, such as "elixir.two-fer.use_guards (actionable)",
  # or that and its params if it has any.
  def assert_comments(expected, code)
    comments = generate(code, :analysis).fetch(:comments).map do |comment|
      label = "#{comment[:comment]} (#{comment[:type]})"
      comment[:params] ? [label, comment[:params]] : label
    end
    assert_equal expected, comments
  end

  def generate(code, output)
    result = Rosetta::Generate.(track, files(code), outputs: [output], exercise_slug: exercise)[output]
    flunk "Rosetta returned an error:\n#{result[:error]}" if result[:error] && output != :snippet
    result
  end

  # Checks that the solution gets no representation, with this reason.
  def assert_unrepresentable(code, reason)
    result = represent(code)
    assert_nil result.representation
    assert_empty result.mapping
    assert_equal reason, result.reason
    assert_equal Rosetta::Languages.for(track).version, result.version
  end

  # Checks that the solution doesn't parse, so it gets no representation.
  def assert_parse_error(code) = assert_unrepresentable(code, "parse_error")
end
