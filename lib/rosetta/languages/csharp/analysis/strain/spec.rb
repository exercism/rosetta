# docs/analysis.md defines the helpers in this file.
# The tests call Strain.Keep and Strain.Discard on a collection, with a predicate.
module Rosetta::Languages::CSharp::Analysis
  class Strain < Common
    guard_linq!
    guard_general_idioms!
  end
end
