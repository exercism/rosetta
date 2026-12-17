# docs/analysis.md defines the helpers in this file.
# The tests call AccumulateExtensions.Accumulate on a collection, with a function.
module Rosetta::Languages::CSharp::Analysis
  class Accumulate < Common
    guard_linq!
    guard_general_idioms!
  end
end
