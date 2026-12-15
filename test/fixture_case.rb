require "json"
require_relative "../lib/rosetta"

# A fixture is a realistic solution, where several of a language's rules work
# together, and what Rosetta makes of it. Each one is a folder, named after
# what it shows:
#
#   test/languages/<language>/snippet/fixtures/<name>/
#   test/languages/<language>/representation/fixtures/<name>/
#
# The folder holds the solution, as solution.<ext> or as a solution/ folder of
# files, and the expected output: snippet.<ext> or representation.txt.
# test/fixtures_test.rb checks every fixture, and bin/write-expected writes
# the expected output.
class FixtureCase
  ROOT = File.expand_path("..", __dir__)

  # A language's folder is its track's slug with underscores, such as
  # common_lisp for common-lisp.
  TRACKS = Rosetta::Languages.registry.keys.to_h { |track| [track.tr("-", "_"), track] }

  attr_reader :path, :language, :output, :name

  def self.all
    Dir.glob("test/languages/*/{snippet,representation}/fixtures/*/", base: ROOT).sort.map { |folder| new(folder.chomp("/")) }
  end

  # Every file in a fixtures folder, by its path.
  def self.files
    Dir.glob("test/languages/*/*/fixtures/**/*", base: ROOT).select { |file| File.file?(File.join(ROOT, file)) }
  end

  # The representation, then each placeholder with the name it replaced.
  def self.representation_text(representation, mapping)
    return unless representation

    names = mapping.map { |placeholder, name| "#{placeholder}: #{name}\n" }
    [representation, "\n", *(["\n"] if names.any?), *names].join
  end

  def initialize(path)
    @path = path
    @language, output, _, @name = path.delete_prefix("test/languages/").split("/")
    @output = output.to_sym
  end

  def track = TRACKS.fetch(language)

  # The solution's files by their names. A single file is always called
  # solution.<ext>.
  def solution
    if File.directory?(full("solution"))
      files = Dir.glob("**/*", base: full("solution")).sort.select { |file| File.file?(full("solution/#{file}")) }
      files.to_h { |file| [file, read(full("solution/#{file}"))] }
    else
      file = Dir.glob("solution.*", base: full).first || raise("#{path} has no solution")
      { file => read(full(file)) }
    end
  end

  # The expected output's file and text, or nil if it hasn't been written.
  def expected = File.exist?(full(result_name)) ? read(full(result_name)) : nil

  def actual
    result = Rosetta::Generate.(track, solution, outputs: [output])[output]
    raise "Rosetta returned an error for #{path}:\n#{result[:error]}" if result[:error]

    output == :snippet ? result[:snippet] : self.class.representation_text(result[:representation], result[:mapping])
  end

  # Files that no fixture reads, such as a misspelt snippet file.
  def unknown_files = Dir.children(full) - ["solution", result_name] - Dir.glob("solution.*", base: full)

  def result_name
    output == :snippet ? "snippet#{File.extname(solution.keys.min)}" : "representation.txt"
  end

  def full(name = "") = File.join(ROOT, path, name)

  private
  def read(file) = File.binread(file).force_encoding(Encoding::UTF_8)
end
