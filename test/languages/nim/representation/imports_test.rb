require "test_helper"

class NimRepresentationImportsTest < RosettaTest
  track "nim"

  def test_drops_exports
    assert_same_representation <<~SOLUTION, <<~SAME
      export sqrt
      let count = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_drops_from_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      from math import sqrt
      let count = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_drops_imports_from_folders
    assert_same_representation <<~SOLUTION, <<~SAME
      import std/[strutils, sequtils]
      let count = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_drops_imports_with_except
    assert_same_representation <<~SOLUTION, <<~SAME
      import strutils except toUpper
      let count = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import strutils, algorithm
      let count = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      include helpers
      let count = 1
    SOLUTION
      let count = 1
    SAME
  end
end
