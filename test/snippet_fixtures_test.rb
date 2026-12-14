require "test_helper"
require "open3"

# Runs every language's snippet tests. Each one checks one thing, is named
# after it, and lives in test/languages/<language>/snippet/fixtures/<what it
# checks>/:
#
# - solution.<ext>: the student's code.
# - snippet.<ext>: the expected snippet.
class SnippetFixturesTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__)

  # A language's folder is its track's slug with underscores, such as
  # common_lisp for common-lisp.
  TRACKS = Rosetta::Languages.registry.keys.to_h { |track| [track.tr("-", "_"), track] }

  Dir.glob("test/languages/*/snippet/fixtures/*/", base: ROOT).sort.each do |dir|
    language, name = dir.match(%r{languages/(.+)/snippet/fixtures/(.+)/}).captures
    track = TRACKS.fetch(language)

    define_method("test_#{language}_#{name.tr('-', '_')}") { check(track, dir) }
  end

  private
  def check(track, dir)
    solution = Dir[File.join(ROOT, dir, "solution.*")].first
    flunk "#{dir} has no solution file" unless solution

    filename = File.basename(solution)
    output = Rosetta::Generate.(track, { filename => File.read(solution) }, outputs: [:snippet])[:snippet]

    # A solution that doesn't parse gets its own code back, so a typo in one
    # could otherwise pass a test that checks what the snippet keeps.
    assert_nil output[:error], "#{dir}#{filename} gets an error"

    expected = "#{dir}snippet#{File.extname(filename)}"
    assert output[:snippet] == File.read(File.join(ROOT, expected)), -> { diff(expected, output[:snippet]) }
  end

  def diff(expected, snippet)
    lines, = Open3.capture2("diff", "-u", "--label", expected, "--label", "Rosetta's snippet", expected, "-",
      stdin_data: snippet, chdir: ROOT)
    "Rosetta's snippet differs from #{expected}:\n#{lines}"
  end
end
