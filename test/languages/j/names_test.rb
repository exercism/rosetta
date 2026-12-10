require_relative "stage_helper"

# Checks J's declarations of which nodes are names and which nodes define
# them (see j/representation/spec.rb), through the engine's renaming.
class JNamesTest < Minitest::Test
  include JStages

  def test_renames_verbs_and_nouns
    source = <<~IJS
      double =: +:
      total =: {{
        sum =. +/ y
        double sum
      }}
    IJS
    assert_equal %w[double sum total], renamed(source)
  end

  def test_renames_every_name_an_assignment_to_a_string_gives
    assert_equal %w[hi lo], renamed("'lo hi' =. 1 2\n")
    assert_equal %w[f g], renamed("'`f g' =: +`-\n")
  end

  def test_renames_the_name_and_the_index_of_a_loop
    source = <<~IJS
      f =: {{
        for_item. y do.
          item * item_index
        end.
      }}
    IJS
    assert_equal %w[f item], renamed(source)
    assert_equal "(loop_index item)", write(prepare(source))[/\(loop_index \w+\)/]
  end

  def test_renames_labels
    assert_equal %w[again f], renamed("f =: {{\n  label_again.\n  goto_again.\n}}\n")
  end

  def test_keeps_the_names_of_arguments_and_operands
    assert_equal %w[f], renamed("f =: {{ y =. x + y }}\n")
    assert_equal %w[f lo], renamed("f =: {{ 'lo y' =. y }}\n")
    assert_equal %w[f], renamed("f =: 1 : 0\n  u y\n)\n")
    assert_equal %w[x], renamed("x =: 5\n")
  end

  def test_keeps_names_the_solution_does_not_define
    assert_equal %w[f], renamed("f =: toupper@joinstring\n")
  end

  private
  # The names that the engine renames, sorted.
  def renamed(source)
    tree = prepare(source)
    Rosetta::Engine::RenameUserDefinedNodes.([tree], J::Representation::Spec)
    leaves = []
    tree.each_descendant { |node| leaves << node.text if J::Representation::Spec.name?(node) && node.renamed }
    leaves.uniq.sort
  end
end
