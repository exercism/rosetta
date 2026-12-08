module Rosetta
  # Tells Sentry that one of Rosetta's rules raised an error while making an
  # output (:representation, :snippet or :analysis). This is a bug in
  # Rosetta, and the website gets the error "internal_error" for that
  # output. The log gets the whole error.
  #
  # The report holds the error's class and backtrace, with the track, the
  # exercise and the output as tags. An error's message can quote the
  # student's code, such as a KeyError's key, so the report leaves it out.
  #
  # Outside production, Sentry isn't set up, so nothing is sent.
  class ReportInternalError
    include Mandate

    initialize_with :track_slug, :exercise_slug, :output, :error

    def call
      warn "#{track_slug}/#{exercise_slug} #{output}: #{error.class}: #{error.message}\n#{error.backtrace&.first(5)&.join("\n")}"
      Sentry.capture_exception(report, tags: { track: track_slug, exercise: exercise_slug.to_s, output: output.to_s })
    end

    private
    def report = InternalError.new("#{error.class} in the #{output}").tap { |report| report.set_backtrace(error.backtrace) }
  end
end
