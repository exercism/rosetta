module Rosetta
  # Represents a solution with its track's language.
  #
  # A solution that a language can't represent (it doesn't parse, nests
  # too deeply, is too large, or has no source file) gets no
  # representation: the result has a nil representation, an empty mapping,
  # the language's version and an error. So does a solution that makes a rule
  # raise an error (type "internal_error"). A track with no language of its
  # own gets the type "not_supported" and no version.
  #
  # Every solution passes its tests, so a file that doesn't parse shows a
  # gap in the grammar. The result's error gives the file's name and where
  # the grammar first found an error, so it can be fixed. For an error raised
  # by a rule, it gives the error's class.
  class RepresentSolution
    include Mandate

    # trees holds the files already parsed by the snippet, by filename. The
    # language starts from them instead of parsing the files again.
    initialize_with :track_slug, :solution_files, exercise_slug: nil, trees: {}

    def call
      raise CannotRepresent.new("not_supported", "The #{track_slug} track has no representation rules yet") unless language
      raise CannotRepresent.new("too_large", "The solution is over #{MAX_SOLUTION_BYTES} bytes") if too_large?

      represent
    rescue CannotRepresent => e
      unrepresentable(**e.details)
    rescue SystemStackError
      # A language's rules recurse into the tree, and a tree nested close to
      # MAX_DEPTH can still overflow the stack.
      unrepresentable(type: "too_deep", message: "The code nests too deeply")
    rescue StandardError => e
      # A bug in a rule must never fail the request, so the website marks the
      # solution as unrepresentable, and the log gets the error.
      LogInternalError.(track_slug, exercise_slug, :representation, e)
      unrepresentable(type: "internal_error", message: "One of Rosetta's rules raised an error", class: e.class.name)
    end

    private
    def language = Languages.for(track_slug)
    def too_large? = solution_files.sum { |name, source| name.bytesize + source.bytesize } > MAX_SOLUTION_BYTES

    # The result keeps the track's version when another track's language
    # reads the solution (see Engine::Language.other_solutions_are).
    def represent
      Languages.for(track_slug, solution_files).(solution_files, trees:).tap { |result| result.version = language.version }
    end

    def unrepresentable(**error)
      Engine::Result.new(representation: nil, mapping: {}, version: language&.version, language: language, error:)
    end
  end
end
