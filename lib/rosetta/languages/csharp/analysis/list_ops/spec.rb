# docs/analysis.md defines the helpers in this file.
# The tests call each ListOps method with lists.
module Rosetta::Languages::CSharp::Analysis
  class ListOps < Common
    guard_linq!
    guard_general_idioms!
  end
end
