# Finds the language for a track. A track with no language of its own gets
# nil.
module Rosetta::Languages
  def self.register(track_slug, language) = registry[track_slug] = language

  # Given the solution's files, this returns the language that reads them,
  # which can be another track's (see Engine::Language.for_solution).
  def self.for(track_slug, solution_files = nil)
    language = registry[track_slug]
    solution_files && language ? language.for_solution(solution_files) : language
  end

  def self.registry = @registry ||= {}

  # The snippet of the track's language, such as Ruby::Snippet::Spec, or
  # of the language that reads the solution's files. A track with no
  # language of its own gets Engine::VerbatimSnippet.
  def self.snippet_for(track_slug, solution_files = nil)
    self.for(track_slug, solution_files)&.snippet || Rosetta::Engine::VerbatimSnippet
  end

  # Each language's files start with the module inside the language, such
  # as `module Rosetta::Languages::Ruby::Common`, so Ruby asks for the
  # language's own module first. If the language has a folder, this makes
  # the module.
  # Ruby  ->  `languages/ruby/`
  def self.const_missing(name)
    return super unless File.directory?(Rosetta::Engine.folder_named("#{self.name}::#{name}"))

    const_set(name, Module.new)
  end
end

# Each language is a folder, such as `languages/ruby/`. Its common/spec.rb
# defines the language, and Engine::Language loads the rest of the folder.
Dir[File.join(__dir__, "languages", "*", "common", "spec.rb")].each { |file| require file }
