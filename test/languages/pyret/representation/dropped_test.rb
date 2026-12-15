require "test_helper"

class PyretRepresentationDroppedTest < RosettaTest
  track "pyret"

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      #| Doubles a number |#
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Doubles a number
      fun double(number):
        number * 2 # the answer
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_imports_from
    assert_same_representation <<~SOLUTION, <<~SAME
      import map from lists
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import lists as L
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_include_from
    assert_same_representation <<~SOLUTION, <<~SAME
      include from lists: map end
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      include string-dict
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_provide_star
    assert_same_representation <<~SOLUTION, <<~SAME
      provide *
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_provide_types_star
    assert_same_representation <<~SOLUTION, <<~SAME
      provide-types *
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_provide_with_braces
    assert_same_representation <<~SOLUTION, <<~SAME
      provide { double: double } end
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_provide
    assert_same_representation <<~SOLUTION, <<~SAME
      provide: double end
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end

  def test_drops_use_context
    assert_same_representation <<~SOLUTION, <<~SAME
      use context essentials2020
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(number):
        number * 2
      end
    SAME
  end
end
