module Rosetta
  # Tells Sentry that a solution file doesn't parse with its track's
  # grammar. Every solution passes its tests, so this shows a gap in the
  # grammar. The report says where the grammar first found an error, so the
  # gap can be found and fixed, and never holds the student's code. Each
  # track gets an issue of its own.
  #
  # Outside production, Sentry isn't set up, so nothing is sent.
  class ReportParseError
    include Mandate

    initialize_with :track_slug, :exercise_slug, :error

    def call
      Sentry.capture_message("A #{track_slug} solution file doesn't parse", level: :warning,
        tags: { track: track_slug, exercise: exercise_slug.to_s }, contexts: { parse_error: context },
        fingerprint: ["parse_error", track_slug])
    end

    private
    def context
      { track: track_slug, exercise: exercise_slug, file: error.file, line: error.line, column: error.column, node: error.node,
        message: error.message }
    end
  end
end
