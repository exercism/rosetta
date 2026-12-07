require "test_helper"

# Runs Batch's stages by hand, for the tests of each stage.
module BatchStages
  Batch = Rosetta::Languages::Batch

  def parse(source)
    Rosetta::Engine::Grammar["batch"].parse(Rosetta::Engine.clean(source), **Batch::Common::Spec.parse_options)
  end

  def generate_ast(source) = Batch::Common::GenerateAST.(parse(source))

  # The tree after GenerateAST and the engine's dropping of imports (see
  # Engine::PrepareFile).
  def prepare(source) = Rosetta::Engine::PrepareFile.(Batch::Common::Spec, source)

  def write(tree) = Rosetta::Engine::Serialize.(tree)
end
