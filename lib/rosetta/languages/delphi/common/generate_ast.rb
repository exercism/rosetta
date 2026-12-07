# Delphi's parser gives the same tree as Free Pascal's for the code that
# both dialects share, so Delphi's tree starts with every step in Free
# Pascal's.
module Rosetta::Languages::Delphi::Common
  class GenerateAST < Rosetta::Languages::FreePascal::Common::GenerateAST
    # Write each number as its value. Delphi also reads `_` in a number as a
    # digit separator.
    # 1_000  ->  1000
    numbers_are integer: :literalNumber,
                decimal: :literalNumber,
                prefixes: { "$" => 16, "%" => 2, "&" => 8 }
  end
end
