require "rake/testtask"

Rake::TestTask.new do |task|
  task.libs << "test"

  # The golden data and the fixtures hold students' Ruby files, which aren't
  # ours to run.
  task.test_files = FileList["test/**/*_test.rb"].exclude("test/golden/**/*", "test/languages/*/*/fixtures/**/*")
  task.warning = false
end

task default: :test
