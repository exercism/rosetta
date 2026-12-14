require "json"
require_relative "../lib/rosetta"

# A fixture case shows some code and what Rosetta makes of it. Each case is a
# folder, named after the one thing it checks (CONTRIBUTING.md explains how to
# write one):
#
#   test/languages/<language>/snippet/fixtures/<case>/
#   test/languages/<language>/representation/fixtures/<case>/
#   test/languages/<language>/analysis/fixtures/<exercise>/<case>/
#
# test/fixtures_test.rb checks every case, and bin/write-expected writes the
# files that Rosetta's output is compared with.
class FixtureCase
  ROOT = File.expand_path("..", __dir__)

  # A language's folder is its track's slug with underscores, such as
  # common_lisp for common-lisp.
  TRACKS = Rosetta::Languages.registry.keys.to_h { |track| [track.tr("-", "_"), track] }

  attr_reader :path, :language, :output, :exercise, :name

  def self.all
    folders = ["test/languages/*/{snippet,representation}/fixtures/*/", "test/languages/*/analysis/fixtures/*/*/"]
    Dir.glob(folders, base: ROOT).sort.map { |folder| new(folder.chomp("/")) }
  end

  def initialize(path)
    @path = path
    @language, output, _, *exercise, @name = path.delete_prefix("test/languages/").split("/")
    @output = output.to_sym
    @exercise = exercise.first
  end

  def track = TRACKS.fetch(language)

  # The code's files. `solution` is one file, such as solution.ex, or a folder
  # of files. `same` and `different` take the same form, and are nil if the
  # case doesn't have them.
  def solution = code("solution") || raise("#{path} has no solution")
  def same = code("same")
  def different = code("different")

  # The files that say what Rosetta should return, and their text.
  def expected = expected_names.select { |name| File.exist?(full(name)) }.to_h { |name| [name, read(full(name))] }

  # The text of the same files for what Rosetta does return. A snippet can
  # come with an error, and the other outputs have one or the other.
  def actual
    result = generate(solution)
    { result_name => text(result), "error.json" => json(result[:error]) }.compact
  end

  # What Rosetta returns for the code, without its version.
  def generate(files)
    Rosetta::Generate.(track, files, outputs: [output], exercise_slug: exercise)[output].except(:version)
  end

  # Files that no case has, such as a misspelt diferent.ex.
  def unknown_files
    codes = output == :representation ? %w[solution same different] : %w[solution]
    Dir.children(full).reject { |file| codes.include?(file.split(".").first) || expected_names.include?(file) }
  end

  def full(name = "") = File.join(ROOT, path, name)

  private
  def expected_names = [result_name, "error.json"]

  def result_name
    case output
    when :snippet then "snippet#{File.extname(solution.keys.min)}"
    when :representation then "representation.txt"
    when :analysis then "comments.json"
    end
  end

  def text(result)
    case output
    when :snippet then result[:snippet]
    when :representation then representation_text(result)
    when :analysis then json(result[:comments])
    end
  end

  # The representation, and then the name behind each placeholder.
  def representation_text(result)
    return unless result[:representation]

    names = result[:mapping].map { |placeholder, name| "#{placeholder}: #{name}\n" }
    [result[:representation], "\n", *(["\n"] if names.any?), *names].join
  end

  def json(value) = value && "#{JSON.pretty_generate(value)}\n"

  # A single file is always called solution, so same.ex and different.ex
  # differ from solution.ex only in their code.
  def code(name)
    if File.directory?(full(name))
      files = Dir.glob("**/*", base: full(name)).sort.select { |file| File.file?(full("#{name}/#{file}")) }
      files.to_h { |file| [file, read(full("#{name}/#{file}"))] }
    else
      file = Dir.glob("#{name}.*", base: full).first
      file && { "solution#{file.delete_prefix(name)}" => read(full(file)) }
    end
  end

  def read(file) = File.binread(file).force_encoding(Encoding::UTF_8)
end
