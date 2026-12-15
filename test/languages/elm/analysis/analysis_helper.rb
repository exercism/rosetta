require "test_helper"

# Runs Elm's stages by hand, for the tests of the analysis's commands.
module ElmAnalysis
  Elm = Rosetta::Languages::Elm

  # The tree after GenerateAST, the engine's dropping of imports and
  # Normalise (see Engine::PrepareFile).
  def prepare(source) = Rosetta::Engine::PrepareFile.(Elm::Common::Spec, source)

  # The code as the body of a function in a module.
  def wrap(body) = "module M exposing (f)\n\nf x y =\n#{body.gsub(/^/, '    ')}\n"
end
