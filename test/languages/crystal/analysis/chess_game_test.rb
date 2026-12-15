require "test_helper"

class CrystalChessGameAnalysisTest < RosettaTest
  track "crystal"
  exercise "chess-game"

  def test_does_not_reuse_files
    expected = [
      ["crystal.general.reuse (actionable)", { concept: "constant", item_1: "Chess.valid_square?", item_2: "Chess::FILES" }]
    ]
    assert_comments expected, <<~SOLUTION
      module Chess
        RANKS = 1..8
        FILES = 'A'..'H'

        def self.valid_square?(rank, file)
          RANKS.includes?(rank) && ('A'..'H').includes?(file)
        end
      end
    SOLUTION
  end

  def test_does_not_reuse_nickname
    expected = [
      ["crystal.general.reuse (actionable)", { concept: "function", item_1: "Chess.move_message", item_2: "Chess.nickname" }]
    ]
    assert_comments expected, <<~'SOLUTION'
      module Chess
        RANKS = 1..8
        FILES = 'A'..'H'

        def self.valid_square?(rank, file)
          RANKS.includes?(rank) && FILES.includes?(file)
        end

        def self.nickname(first, last)
          (first[...2] + last[-2..]).upcase
        end

        def self.move_message(first, last, square)
          valid_square?(square[1].to_i, square[0]) ? "#{first} moved" : "no"
        end
      end
    SOLUTION
  end

  def test_does_not_reuse_ranks
    expected = [
      ["crystal.general.reuse (actionable)", { concept: "constant", item_1: "Chess.valid_square?", item_2: "Chess::RANKS" }]
    ]
    assert_comments expected, <<~SOLUTION
      module Chess
        RANKS = 1..8
        FILES = 'A'..'H'

        def self.valid_square?(rank, file)
          (1..8).includes?(rank) && FILES.includes?(file)
        end
      end
    SOLUTION
  end

  def test_does_not_reuse_valid_square
    expected = [
      ["crystal.general.reuse (actionable)", { concept: "function", item_1: "Chess.move_message", item_2: "Chess.valid_square?" }]
    ]
    assert_comments expected, <<~'SOLUTION'
      module Chess
        RANKS = 1..8
        FILES = 'A'..'H'

        def self.valid_square?(rank, file)
          RANKS.includes?(rank) && FILES.includes?(file)
        end

        def self.nickname(first, last)
          (first[...2] + last[-2..]).upcase
        end

        def self.move_message(first, last, square)
          "#{nickname(first, last)} moved"
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      module Chess
        RANKS = 1..8
        FILES = 'A'..'H'

        def self.valid_square?(rank, file)
          RANKS.includes?(rank) && FILES.includes?(file)
        end

        def self.nickname(first, last)
          (first[...2] + last[-2..]).upcase
        end

        def self.move_message(first, last, square)
          valid_square?(square[1].to_i, square[0]) ? "#{nickname(first, last)} moved" : "no"
        end
      end
    SOLUTION
  end
end
