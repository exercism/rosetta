require "test_helper"

# Runs J's stages by hand, for the tests of each stage.
module JStages
  J = Rosetta::Languages::J

  def parse(source)
    Rosetta::Engine::Grammar["j"].parse(Rosetta::Engine.clean(source), **J::Common::Spec.parse_options)
  end

  def generate_ast(source) = J::Common::GenerateAST.(parse(source))

  # The tree after GenerateAST and the engine's dropping of imports (see
  # Engine::PrepareFile).
  def prepare(source) = Rosetta::Engine::PrepareFile.(J::Common::Spec, source)

  def normalise(source) = J::Representation::Normalise.(prepare(source))

  def write(tree) = Rosetta::Engine::Serialize.(tree)
end
