require "test_helper"

class EuphoriaRepresentationCommentsAndIncludesTest < RosettaTest
  track "euphoria"

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* Says one */
      function one()
          return 1 /* the answer */
      end function
    SOLUTION
      function one()
          return 1
      end function
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      -- Says one
      function one()
          return 1 -- the answer
      end function
    SOLUTION
      function one()
          return 1
      end function
    SAME
  end

  def test_drops_export_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      export include std/math.e

      integer count = 1
    SOLUTION
      integer count = 1
    SAME
  end

  def test_drops_global_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      global include std/math.e

      integer count = 1
    SOLUTION
      integer count = 1
    SAME
  end

  def test_drops_includes_with_namespaces
    assert_same_representation <<~SOLUTION, <<~SAME
      include std/math.e as math

      integer count = 1
    SOLUTION
      integer count = 1
    SAME
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      include std/math.e

      integer count = 1
    SOLUTION
      integer count = 1
    SAME
  end

  def test_drops_public_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      public include std/math.e

      integer count = 1
    SOLUTION
      integer count = 1
    SAME
  end

  def test_drops_shebang
    assert_same_representation <<~SOLUTION, <<~SAME
      #!/usr/bin/env eui
      function one()
          return 1
      end function
    SOLUTION
      function one()
          return 1
      end function
    SAME
  end
end
