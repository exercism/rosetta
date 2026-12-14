require "test_helper"
require "fixture_case"
require "open3"
require "tempfile"

# Checks every fixture case (see FixtureCase). A case's test is named after its
# folder, such as test_elixir_analysis_two_fer_no_guard, so these run the cases
# of one language, or of one of its outputs:
#
#   bundle exec ruby -Itest test/fixtures_test.rb -n /test_elixir_/
#   bundle exec ruby -Itest test/fixtures_test.rb -n /test_elixir_analysis_/
class FixturesTest < Minitest::Test
  FixtureCase.all.each do |fixture|
    name = [fixture.language, fixture.output, fixture.exercise, fixture.name].compact.join("_").tr("-", "_")

    define_method("test_#{name}") do
      assert_empty fixture.unknown_files, "#{fixture.path} has files that no case uses"
      check_result(fixture)
      check_same(fixture) if fixture.same
      check_different(fixture) if fixture.different
    end
  end

  private
  def check_result(fixture)
    expected = fixture.expected
    actual = fixture.actual
    if actual["error.json"] && !expected["error.json"]
      flunk "Rosetta returned an error for #{fixture.path}, which has no error.json:\n#{actual['error.json']}"
    end

    (actual.keys | expected.keys).each do |file|
      path = "#{fixture.path}/#{file}"
      assert expected[file], "#{path} is missing. bin/write-expected writes it."
      assert actual[file], "#{path} exists, but Rosetta returned nothing for it"
      assert expected[file] == actual[file],
        -> { "Rosetta's output differs from #{path}:\n#{diff(expected[file], actual[file], path, "Rosetta's output")}" }
    end
  end

  def check_same(fixture)
    refute_equal fixture.solution, fixture.same, "solution and same hold the same code in #{fixture.path}"
    solution = represent(fixture, fixture.solution)
    same = represent(fixture, fixture.same)
    assert solution == same,
      -> { "solution and same get different representations in #{fixture.path}:\n#{diff(solution, same, 'solution', 'same')}" }
  end

  def check_different(fixture)
    assert represent(fixture, fixture.solution) != represent(fixture, fixture.different),
      "solution and different get the same representation in #{fixture.path}"
  end

  def represent(fixture, files)
    result = fixture.generate(files)
    flunk "Rosetta returned an error for a file in #{fixture.path}:\n#{result[:error]}" if result[:error]
    "#{result[:representation]}\n"
  end

  def diff(first, second, *labels)
    Tempfile.create do |file|
      file.write(first)
      file.flush
      Open3.capture2("diff", "-u", "--label", labels[0], "--label", labels[1], file.path, "-", stdin_data: second).first
    end
  end
end
