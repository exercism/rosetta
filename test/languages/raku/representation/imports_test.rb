require "test_helper"

class RakuRepresentationImportsTest < RosettaTest
  track "raku"

  def test_drops_import_of_modules
    assert_same_representation <<~SOLUTION, <<~SAME
      import Shapes;
      say 1;
    SOLUTION
      say 1;
    SAME
  end

  def test_drops_need_of_modules
    assert_same_representation <<~SOLUTION, <<~SAME
      need Shapes;
      say 1;
    SOLUTION
      say 1;
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      require Shapes;
      say 1;
    SOLUTION
      say 1;
    SAME
  end

  def test_drops_use
    assert_same_representation <<~SOLUTION, <<~SAME
      use JSON::Fast;
      say 1;
    SOLUTION
      say 1;
    SAME
  end

  def test_keeps_lib_pragmas
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      use lib 'lib';
      say 1;
    SOLUTION
      say 1;
    DIFFERENT
  end

  def test_keeps_monkey_pragmas
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      use MONKEY-SEE-NO-EVAL;
      say 1;
    SOLUTION
      say 1;
    DIFFERENT
  end

  def test_keeps_version_pragmas
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      use v6;
      say 1;
    SOLUTION
      say 1;
    DIFFERENT
  end
end
