require "test_helper"

# Runs Dyalog APL's stages by hand, for the tests of each stage.
module DyalogAplStages
  DyalogApl = Rosetta::Languages::DyalogApl

  def parse(source)
    Rosetta::Engine::Grammar["apl"].parse(Rosetta::Engine.clean(source), **DyalogApl::Common::Spec.parse_options)
  end

  def generate_ast(source) = DyalogApl::Common::GenerateAST.(parse(source))

  # The tree after GenerateAST and the engine's dropping of imports (see
  # Engine::PrepareFile).
  def prepare(source) = Rosetta::Engine::PrepareFile.(DyalogApl::Common::Spec, source)

  def normalise(source) = DyalogApl::Representation::Normalise.(prepare(source))

  def write(tree) = Rosetta::Engine::Serialize.(tree)
end
