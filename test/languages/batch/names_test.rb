require_relative "stage_helper"

# Checks Batch's declarations of which nodes are names and which nodes define
# them (see batch/representation/spec.rb), through the engine's renaming.
class BatchNamesTest < Minitest::Test
  include BatchStages

  def test_renames_variables_labels_and_the_variables_of_loops
    source = <<~BATCH
      set "Name=%~1"
      set /a count=0
      set /p year=Year:
      for %%i in (a b) do set /a count+=1
      call :Greet
      exit /b
      :greet
      echo %name% !COUNT! %year%
    BATCH
    assert_equal %w[count greet i name year], renamed(source)
  end

  def test_renames_every_variable_a_sum_sets
    assert_equal %w[a b], renamed("set /a \"a=1, b=a*2\"\n")
  end

  def test_renames_the_names_of_arrays
    source = <<~BATCH
      set sieve[%j%]=1
      echo !sieve[2]!
    BATCH
    assert_equal %w[sieve sieve], renamed(source, uniq: false)
  end

  def test_keeps_names_the_solution_does_not_define
    source = <<~BATCH
      set /a total=%random% + 1
      echo %total% %cd% !errorlevel!
      goto :eof
    BATCH
    assert_equal %w[total], renamed(source)
  end

  def test_keeps_text_that_looks_like_a_name
    source = <<~BATCH
      set count=1
      echo count
    BATCH
    assert_equal %w[count], renamed(source, uniq: false)
  end

  private
  # The names that the engine renames, sorted.
  def renamed(source, uniq: true)
    tree = prepare(source)
    Rosetta::Engine::RenameUserDefinedNodes.([tree], Batch::Representation::Spec)
    leaves = []
    tree.each_descendant { |node| leaves << node.text if Batch::Representation::Spec.name?(node) && node.renamed }
    uniq ? leaves.uniq.sort : leaves.sort
  end
end
