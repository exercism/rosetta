require "test_helper"

# Runs C#'s analysis stages by hand, for the tests of the analysis's commands.
module CSharpAnalysis
  CSharp = Rosetta::Languages::CSharp

  # The analysis's tree of the source (see Engine::Analyse).
  def analysis_tree(source)
    language = CSharp::Common::Spec
    tree = Rosetta::Engine::Grammar[language.grammar].parse(Rosetta::Engine.clean(source), spans: true, **language.parse_options)
    language.run_stage(:Normalise, language.run_stage(:GenerateAST, tree))
  end

  # The value of the last `return` or `=>` in the tree.
  def last_returned(tree)
    found = nil
    tree.each_descendant do |node|
      found = node.named_children.first if %w[return_statement arrow_expression_clause].include?(node.type)
    end
    found
  end
end
