# The Docker image sets EXERCISM_ENV to production. Everywhere else,
# Rosetta runs in development, and sends nothing to Sentry.
ENV["EXERCISM_ENV"] ||= "development"

require "json"
require "mandate"
require "exercism-config"
require "sentry-ruby"

module Rosetta
  # The most bytes the solution files may hold in total. Larger solutions
  # can't be represented (reason "too_large").
  MAX_SOLUTION_BYTES = 200_000

  # The most bytes the exercise files may hold in total. With the solution
  # limit, this keeps the request under the load balancer's 1 MB limit.
  MAX_EXERCISE_BYTES = 500_000

  # The deepest a syntax tree may nest. Deeper code can't be represented
  # (reason "too_deep").
  MAX_DEPTH = 1_000

  # The solution can't be represented. The reason is "parse_error",
  # "too_deep", "too_large", "no_source_files" or "not_supported", and the
  # response gives it to the website.
  class CannotRepresent < StandardError
    attr_reader :reason

    def initialize(reason, message)
      @reason = reason
      super(message)
    end
  end

  # A file doesn't parse with its grammar. line and column (from 1) and node
  # say where the grammar first found an error, such as "ERROR" or
  # "MISSING )". Represent adds the file's name.
  class ParseError < CannotRepresent
    attr_reader :line, :column, :node
    attr_accessor :file

    def initialize(message = "The code has a syntax error", line: nil, column: nil, node: nil)
      @line = line
      @column = column
      @node = node
      super("parse_error", message)
    end
  end

  # One of Rosetta's rules raised an error. ReportInternalError sends one of
  # these to Sentry, with the original error's class and backtrace and
  # without its message.
  class InternalError < StandardError; end

  # The request is invalid (400).
  class BadRequest < StandardError; end

  def self.process(event:, context:) = ProcessRequest.(event, context)
end

if Exercism.env.production?
  Sentry.init do |config|
    config.dsn = Exercism.config.sentry_rosetta_dsn
    config.environment = "production"
    config.send_default_pii = false

    # Lambda freezes the process between requests, so send each event before
    # the response goes back.
    config.background_worker_threads = 0
  end
end

require_relative "rosetta/engine/node"
require_relative "rosetta/engine/numbers"
require_relative "rosetta/engine/pattern"
require_relative "rosetta/engine/template"
require_relative "rosetta/engine/blank_comments"
require_relative "rosetta/engine/grammar"
require_relative "rosetta/engine/tree_helpers"
require_relative "rosetta/engine/same_code"
require_relative "rosetta/engine/code_pattern"
require_relative "rosetta/engine/sort_children"
require_relative "rosetta/engine/attach_to_next"
require_relative "rosetta/engine/rewrite_code"
require_relative "rosetta/engine/add_braces"
require_relative "rosetta/engine/attach_to_each_following"
require_relative "rosetta/engine/extract_comments"
require_relative "rosetta/engine/write_numbers_as_values"
require_relative "rosetta/engine/label_list_heads"
require_relative "rosetta/engine/unwrap_brackets"
require_relative "rosetta/engine/strip_tokens"
require_relative "rosetta/engine/inherit_declarations"
require_relative "rosetta/engine/stages"
require_relative "rosetta/engine/drop_imports"
require_relative "rosetta/engine/prepare_file"
require_relative "rosetta/engine/collect_defined_names"
require_relative "rosetta/engine/rename_user_defined_nodes"
require_relative "rosetta/engine/serialize"
require_relative "rosetta/engine/join_files"
require_relative "rosetta/engine/number_placeholders"
require_relative "rosetta/engine/represent"
require_relative "rosetta/engine/find_main_file"
require_relative "rosetta/engine/find_removed_nodes"
require_relative "rosetta/engine/find_skipped_statements"
require_relative "rosetta/engine/cut_ranges"
require_relative "rosetta/engine/skip_lines"
require_relative "rosetta/engine/tidy_lines"
require_relative "rosetta/engine/unindent"
require_relative "rosetta/engine/snippet"
require_relative "rosetta/engine/verbatim_snippet"
require_relative "rosetta/engine/autoload_files"
require_relative "rosetta/engine/representation"
require_relative "rosetta/engine/indented_in_steps"
require_relative "rosetta/engine/exercise_analysis"
require_relative "rosetta/engine/analysis"
require_relative "rosetta/engine/analyse"
require_relative "rosetta/engine/language"
require_relative "rosetta/languages"
require_relative "rosetta/report_parse_error"
require_relative "rosetta/report_internal_error"
require_relative "rosetta/represent_solution"
require_relative "rosetta/generate"
require_relative "rosetta/process_request"
