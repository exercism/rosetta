# The website shows the first lines of each solution on its card. A Delphi
# solution starts the way a Free Pascal one does, so its snippet leaves out
# what Free Pascal's leaves out. docs/snippets.md explains each declaration.
module Rosetta::Languages::Delphi::Snippet
  class Spec < Rosetta::Languages::FreePascal::Snippet::Spec
    # Bump the version whenever the snippet of any solution could change.
    version 1
  end
end
