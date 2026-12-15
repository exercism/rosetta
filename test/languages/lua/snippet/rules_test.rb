require "test_helper"

class LuaSnippetRulesTest < RosettaTest
  track "lua"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      local dashes = "-- not a comment"
    SOLUTION
      local dashes = "-- not a comment"
    SNIPPET
  end

  def test_keeps_requires
    assert_snippet <<~SOLUTION, <<~SNIPPET
      local inspect = require("inspect")

      local function double(number)
        return number * 2
      end
    SOLUTION
      local inspect = require("inspect")

      local function double(number)
        return number * 2
      end
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      --[[ Doubles
      a number ]]
      local function double(number)
        return number * 2
      end
    SOLUTION
      local function double(number)
        return number * 2
      end
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      local function double(number)
        return number * 2 -- twice
      end
    SOLUTION
      local function double(number)
        return number * 2
      end
    SNIPPET
  end

  def test_removes_comments_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      local function double(number)
        -- twice
        return number * 2
      end
    SOLUTION
      local function double(number)
        return number * 2
      end
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Doubles a number
      local function double(number)
        return number * 2
      end
    SOLUTION
      local function double(number)
        return number * 2
      end
    SNIPPET
  end

  def test_removes_shebang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env lua
      local function double(number)
        return number * 2
      end
    SOLUTION
      local function double(number)
        return number * 2
      end
    SNIPPET
  end

  def test_cleans_a_module_with_a_shebang_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env lua
      -- Leap years

      --[[
      A year is a leap year if it divides by 4,
      unless it is a century that does not divide by 400.
      ]]
      local Leap = {}

      function Leap.is_leap_year(year) -- the public function
        if year % 4 ~= 0 then
          return false
        end



        return year % 100 ~= 0 or year % 400 == 0
      end

      return Leap
    SOLUTION
      local Leap = {}

      function Leap.is_leap_year(year)
        if year % 4 ~= 0 then
          return false
        end

        return year % 100 ~= 0 or year % 400 == 0
      end

      return Leap
    SNIPPET
  end

  def test_cleans_a_function_with_requires_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Two fer
      local inspect = require("inspect")
      local string_utils = require("string_utils") -- helper

      --[=[ Builds the sentence. ]=]
      local function two_fer(name)
        name = name or "you" -- default

        -- The classic line
        return "One for " .. name .. ", one for me."
      end

      return two_fer
    SOLUTION
      local inspect = require("inspect")
      local string_utils = require("string_utils")

      local function two_fer(name)
        name = name or "you"

        return "One for " .. name .. ", one for me."
      end

      return two_fer
    SNIPPET
  end

  def test_cleans_a_class_with_a_shebang_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env lua

      local Counter = {}
      Counter.__index = Counter

      -- Makes a counter
      function Counter.new()
        return setmetatable({ count = 0 }, Counter) -- starts at zero
      end

      --[[ Adds one ]]
      function Counter:increment()
        self.count = self.count + 1 -- the new total
        return self.count
      end

      return Counter
    SOLUTION
      local Counter = {}
      Counter.__index = Counter

      function Counter.new()
        return setmetatable({ count = 0 }, Counter)
      end

      function Counter:increment()
        self.count = self.count + 1
        return self.count
      end

      return Counter
    SNIPPET
  end

  def test_removes_a_shebang_before_a_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env lua
      -- Leap
      local M = {}

      function M.size(x) return #x end

      return M
    SOLUTION
      local M = {}

      function M.size(x) return #x end

      return M
    SNIPPET
  end
end
