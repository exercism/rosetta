require "open3"
require_relative "../lib/rosetta"

# Works out which tracks' tests a change needs, from the files it touches.
# If every file belongs to a language, those languages' tests and the shared
# ones are enough. Any other file, such as one of the engine's, needs every
# test.
#
# A language can use another's rules, as TypeScript uses JavaScript's. So a
# change to JavaScript's rules needs TypeScript's tests too.
class TracksToTest
  ROOT = File.expand_path("..", __dir__)

  # The folder of a language's rules, by track. It can differ from the track's
  # slug, as 8th's is `eighth`.
  RULES = Rosetta::Languages.registry.transform_values do |language|
    "lib/rosetta/languages/#{File.basename(Rosetta::Engine.folder_of(language.stages))}"
  end

  # Every folder that belongs to one track.
  TRACKS = RULES.flat_map do |track, rules|
    folders = [rules, "transition/#{File.basename(rules)}", "test/languages/#{track.tr('-', '_')}",
               "test/golden/#{track}", "test/fixtures/requests/#{track}"]
    folders.map { |folder| [folder, track] }
  end.to_h

  # The files that differ from where the branch left the base commit. It
  # includes changes that aren't committed yet, and both names of a renamed
  # file. If git can't compare them, it returns no files.
  def self.changed_files(base)
    commands = [%W[diff --name-only --no-renames -z --merge-base #{base}], %w[ls-files --others --exclude-standard -z]]
    commands.flat_map do |command|
      output, status = Open3.capture2("git", "-C", ROOT, *command)
      return [] unless status.success?

      output.split("\0")
    end
  end

  def initialize(files)
    @files = files
  end

  # The slugs of the tracks to test, or none if the change needs every test.
  def tracks = everything? ? [] : reasons.keys.sort

  def explanation
    return "Running every test, because git listed no changed files" if files.empty?
    return "Running every test, because #{shared_files.first} doesn't belong to one language" if everything?

    ["Running the shared tests, and the tests of:", *reasons.sort.map { |track, reason| "  #{track}, because #{reason}" }].join("\n")
  end

  private
  attr_reader :files

  def everything? = files.empty? || shared_files.any?
  def shared_files = @shared_files ||= files.reject { |file| track_of(file) }

  def track_of(file)
    folder = file[%r{\A(lib/rosetta/languages|transition|test/languages|test/golden|test/fixtures/requests)/[^/]+(?=/)}]
    TRACKS[folder]
  end

  # Why each track needs testing.
  def reasons
    @reasons ||= users_of_changed_rules.merge(
      files.group_by { |file| track_of(file) }.transform_values { |changed| "the change touches #{changed.first}" }
    )
  end

  # The tracks that use the changed rules, and the tracks that use theirs in
  # turn.
  def users_of_changed_rules
    reasons = {}
    changed = RULES.keys.select { |track| files.any? { |file| file.start_with?("#{RULES[track]}/") } }
    changed.each do |track|
      users = uses.keys.select { |user| uses[user].include?(track) } - changed
      users.each { |user| reasons[user] = "it uses #{track}'s rules" }
      changed.concat(users)
    end
    reasons
  end

  # The tracks whose rules each track uses.
  def uses = @uses ||= RULES.to_h { |track, rules| [track, tracks_named_in(rules) | other_solutions(track)] }

  # A language's files name another language in full, such as
  # `Rosetta::Languages::JavaScript::Common`. If they use Rosetta::Languages in
  # any other way, such as `Rosetta::Languages.for(track)`, it could be any
  # language, so this returns them all.
  def tracks_named_in(rules)
    code = Dir[File.join(ROOT, rules, "**/*.rb")].map { |file| File.read(file) }.join
    names = code.scan(/\bLanguages\b(?:::(\w+))?/).flatten.uniq
    return RULES.keys if names.include?(nil)

    names.map { |name| TRACKS.fetch("lib/rosetta/languages/#{File.basename(Rosetta::Engine.folder_named(name))}") }
  end

  # The track that reads a language's other solutions, as Bash reads AWK's.
  def other_solutions(track) = Rosetta::Languages.for(track).other_solutions_are&.tracks || []
end
