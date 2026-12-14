module Rosetta
  # Logs an error raised by one of Rosetta's rules while making an output
  # (:representation, :snippet or :analysis). This is a bug in Rosetta, and
  # the website gets the error "internal_error" for that output, with the
  # error's class.
  #
  # An error's message can quote the student's code, such as a KeyError's
  # key, so only the log gets the message and the backtrace.
  class LogInternalError
    include Mandate

    initialize_with :track_slug, :exercise_slug, :output, :error

    def call
      warn "#{track_slug}/#{exercise_slug} #{output}: #{error.class}\n#{error.full_message(highlight: false, order: :top)}"
    end
  end
end
