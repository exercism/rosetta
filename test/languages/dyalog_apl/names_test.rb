require_relative "stage_helper"

# Checks Dyalog APL's declarations of which nodes are names and which nodes
# define them (see dyalog_apl/representation/spec.rb), through the engine's
# renaming.
class DyalogAplNamesTest < Minitest::Test
  include DyalogAplStages

  def test_renames_functions_and_variables
    source = <<~APL
      Double←{2×⍵}
      Total←{
          sum←+/⍵
          Double sum
      }
    APL
    assert_equal %w[Double Total sum], renamed(source)
  end

  def test_renames_every_name_an_assignment_gives
    assert_equal %w[a b c d e], renamed("a b←1 2\n(c (d e))←x\n")
    assert_equal %w[total], renamed("total+←x\n")
    assert_equal %w[grid], renamed("grid[i;j]←x\n")
  end

  def test_renames_the_names_in_the_header_of_a_traditional_function
    source = <<~APL
      r←{left} Add (first second);sum;⎕IO
      sum←first+second
      r←sum
    APL
    assert_equal %w[Add first left r second sum], renamed(source)
    assert_equal %w[Twice f r x], renamed(" r←(f Twice) x\n r←f f x\n")
    assert_equal %w[Then f g r x], renamed(" r←(f Then g) x\n r←g f x\n")
  end

  def test_renames_the_variables_of_loops_and_labels
    source = <<~APL
       r←Count items
       r←0
       :For item :In items
           r+←item
       :EndFor
      again: →(r<10)/again
    APL
    assert_equal %w[Count again item items r], renamed(source)
  end

  def test_renames_namespaces_and_the_members_of_a_namespace
    assert_equal %w[HighScores Latest], renamed(":Namespace HighScores\n    Latest←{⊃⌽⍵}\n:EndNamespace\n")
    assert_equal %w[age name person], renamed("person←(name:'Ada' ⋄ age:36)\n⎕←person.name\n")
  end

  def test_keeps_names_the_solution_does_not_define
    assert_equal %w[F x], renamed("F←{x←Other ⍵ ⋄ x}\n")
    assert_equal %w[F], renamed("F←{#.Leap ⎕IO}\n")
  end

  def test_keeps_the_names_that_apl_gives
    assert_equal %w[F], renamed("F←{⍺←0 ⋄ ⎕←⍵ ⋄ ⍞←⍺ ⋄ ⎕IO←0 ⋄ ∇ ⍵}\n")
  end

  private
  # The names that the engine renames, sorted.
  def renamed(source)
    tree = prepare(source)
    Rosetta::Engine::RenameUserDefinedNodes.([tree], DyalogApl::Representation::Spec)
    leaves = []
    tree.each_descendant { |node| leaves << node.text if DyalogApl::Representation::Spec.name?(node) && node.renamed }
    leaves.uniq.sort
  end
end
