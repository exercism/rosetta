require "rake/testtask"

Rake::TestTask.new do |task|
  task.libs << "test"

  # The golden data holds students' Ruby test files, which aren't ours to run.
  task.test_files = FileList["test/**/*_test.rb"].exclude("test/golden/**/*")
  task.warning = false
end

# The tests that aren't split by track. Some use a real language's rules, so a
# change to one language can break them.
Rake::TestTask.new(:test_shared) do |task|
  task.libs << "test"
  task.test_files = FileList["test/*_test.rb", "test/engine/*_test.rb"].exclude("test/{golden,fuzz}_test.rb")
  task.warning = false
end

task default: :test
