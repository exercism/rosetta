require "test_helper"

# Runs Objective-C's stages by hand, for the tests of each stage.
module ObjectiveCStages
  ObjectiveC = Rosetta::Languages::ObjectiveC

  def parse(source)
    Rosetta::Engine::Grammar["objc"].parse(Rosetta::Engine.clean(source), **ObjectiveC::Common::Spec.parse_options)
  end

  # GenerateAST's tree for the source, with the brackets that only group
  # unwrapped, as the representation sees it (see Engine::PrepareFile).
  def generate_ast(source) = ObjectiveC::Common::Spec.unwrap_brackets(ObjectiveC::Common::GenerateAST.(parse(source)))

  # The tree after GenerateAST and the engine's dropping of imports (see
  # Engine::PrepareFile).
  def prepare(source) = Rosetta::Engine::PrepareFile.(ObjectiveC::Common::Spec, source)

  def write(tree) = Rosetta::Engine::Serialize.(tree)
end
