require "test_helper"

class JRepresentationRemovedTest < RosettaTest
  track "j"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      NB. Adds up the items
      total =: +/ NB. Sum
    SOLUTION
      total =: +/
    SAME
  end

  def test_drops_load
    assert_same_representation <<~SOLUTION, <<~SAME
      load 'helpers.ijs'
      total =: +/
    SOLUTION
      total =: +/
    SAME
  end

  def test_drops_note_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      Note 'Total'
      Adds up the items.
      )
      total =: +/
    SOLUTION
      total =: +/
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      require 'strings'
      total =: +/
    SOLUTION
      total =: +/
    SAME
  end

  def test_drops_shebang
    assert_same_representation <<~SOLUTION, <<~SAME
      #!/usr/bin/ijconsole
      total =: +/
    SOLUTION
      total =: +/
    SAME
  end

  def test_ignores_test_files
    solution = { "leap.ijs" => <<~LEAP }
      leap =: 0 = 4&|
    LEAP
    same = { "leap.ijs" => <<~LEAP, "test.ijs" => <<~TEST }
      leap =: 0 = 4&|
    LEAP
      require 'general/unittest'
      load 'leap.ijs'

      test_leap =: monad define
        assert 1 -: leap 1996
      )
    TEST
    assert_same_representation solution, same
  end
end
