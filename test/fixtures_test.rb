require "test_helper"
require "open3"
require "tempfile"

# Checks every fixture (see FixtureCase). A fixture's test is named after its
# folder, such as test_elixir_snippet_two_fer_with_docs, so this runs the
# fixtures of one language:
#
#   bundle exec ruby -Itest test/fixtures_test.rb -n /test_elixir_/
class FixturesTest < Minitest::Test
  FixtureCase.all.each do |fixture|
    define_method("test_#{[fixture.language, fixture.output, fixture.name].join('_').tr('-', '_')}") do
      assert_empty fixture.unknown_files, "#{fixture.path} has files that no fixture reads"
      expected = fixture.expected
      file = "#{fixture.path}/#{fixture.result_name}"
      assert expected, "#{file} is missing. bin/write-expected writes it."
      assert expected == fixture.actual, -> { "Rosetta's output differs from #{file}:\n#{diff(expected, fixture.actual)}" }
    end
  end

  # A file in the wrong place would otherwise never be tested.
  def test_every_file_in_a_fixtures_folder_belongs_to_a_fixture
    paths = FixtureCase.all.to_set(&:path)
    stray = FixtureCase.files.reject { |file| Pathname(file).ascend.any? { |folder| paths.include?(folder.to_s) } }
    assert_empty stray, "These files belong to no fixture"
  end

  private
  def diff(expected, actual)
    Tempfile.create do |file|
      file.write(expected)
      file.flush
      Open3.capture2("diff", "-u", "--label", "expected", "--label", "Rosetta's output", file.path, "-", stdin_data: actual).first
    end
  end
end
