require "test_helper"

# Runs Go's analysis stages by hand, for the tests of the analysis's commands.
module GoAnalysis
  Go = Rosetta::Languages::Go

  # The tree that the analysis sees (see Engine::Analyse).
  def analysis_tree(source)
    Go::Common::Spec.run_stage(:GenerateAST, Rosetta::Engine::Grammar["go"].parse(Rosetta::Engine.clean(source)))
  end

  # The tree of the expression, as the analysis sees it.
  def expression(code)
    tree = analysis_tree("package p\n\nvar _ = #{code}\n")
    tree.children.last.children.first[:value].named_children.first
  end
end
