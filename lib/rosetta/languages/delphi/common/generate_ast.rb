# Delphi's parser gives the same tree as Free Pascal's for the code that
# both dialects share, so Delphi's tree starts with every step in Free
# Pascal's.
module Rosetta::Languages::Delphi::Common
  class GenerateAST < Rosetta::Languages::FreePascal::Common::GenerateAST
  end
end
