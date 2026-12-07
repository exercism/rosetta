module Rosetta::Languages::Batch::Representation
  class Spec < Rosetta::Engine::Representation
    version 2

    # Rename variables, labels and the variables of loops.
    names_are :variable,      # echo %«name»%
              :label_name,    # goto «next»
              :loop_variable  # echo %%«i»

    # Rename the variables that a `set` sets, the labels and the variables
    # of loops (GenerateAST gives each of these names a field).
    names_are_defined_by target: :name,      # set «name»=you
                         label: :name,       # :«next»
                         for: :variable      # for %%«i» in (1 2 3) do echo %%i
  end
end
