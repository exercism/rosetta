module Rosetta::Engine
  # Analyses a solution in its language, and returns the comments of
  # the exercise's analysis (see ExerciseAnalysis). An exercise with no
  # analysis gets no comments.
  #
  # The analysis looks at the solution's main file (see FindMainFile). The
  # engine parses it, and runs the language's common GenerateAST and
  # Normalise stages and the analysis's own Normalise stage on it. The
  # analysis keeps the imports, and the student's names.
  #
  # Raises CannotRepresent if the main file is too large, and ParseError,
  # with the file's name, if it doesn't parse.
  class Analyse
    include Mandate

    initialize_with :analysis, :exercise_slug, :solution_files, :exercise_files

    def call
      exercise = analysis.analysis_for(exercise_slug)
      return [] unless exercise

      exercise.(tree, source)
    end

    private
    def tree
      language = analysis.language
      tree = Grammar[language.grammar].parse(source, spans: true, **language.parse_options)
      tree = language.run_stage(:GenerateAST, tree)
      tree = language.run_stage(:Normalise, tree)
      analysis.run_stage(:Normalise, tree)
    rescue Rosetta::ParseError => e
      e.file = file
      raise
    end

    memoize
    def file = FindMainFile.(solution_files, exercise_files)

    memoize
    def source
      source = solution_files.fetch(file)
      if source.bytesize > Rosetta::MAX_SOLUTION_BYTES
        raise Rosetta::CannotRepresent.new("too_large", "The main file is over #{Rosetta::MAX_SOLUTION_BYTES} bytes")
      end

      Rosetta::Engine.clean(source)
    end
  end
end
