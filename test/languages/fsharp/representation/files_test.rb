require "test_helper"

class FSharpRepresentationFilesTest < RosettaTest
  track "fsharp"

  def test_joins_files_in_any_order
    solution = { "Helpers.fs" => <<~HELPERS, "Leap.fs" => <<~LEAP }
      module Helpers

      let divisible number divisor = number % divisor = 0
    HELPERS
      module Leap

      let leapYear year = Helpers.divisible year 4
    LEAP
    same = { "Core.fs" => <<~CORE, "Util.fs" => <<~UTIL }
      module Leap

      let leapYear year = Helpers.divisible year 4
    CORE
      module Helpers

      let divisible number divisor = number % divisor = 0
    UTIL
    assert_same_representation solution, same
  end

  def test_keeps_code_from_every_file
    solution = { "Helpers.fs" => <<~HELPERS, "Leap.fs" => <<~LEAP }
      module Helpers

      let divisible number divisor = number % divisor = 0
    HELPERS
      module Leap

      let leapYear year = Helpers.divisible year 4
    LEAP
    different = { "Leap.fs" => <<~LEAP }
      module Leap

      let leapYear year = Helpers.divisible year 4
    LEAP
    refute_same_representation solution, different
  end
end
