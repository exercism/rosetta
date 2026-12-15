require "test_helper"

class CrystalLibraryOfLutonAnalysisTest < RosettaTest
  track "crystal"
  exercise "library-of-luton"

  def test_does_not_reuse_decrypt_character
    expected = [
      [
        "crystal.general.reuse (actionable)",
        { concept: "function", item_1: "Library.decrypt_text", item_2: "Library.decrypt_character" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      class Library
        def self.decrypt_character(character)
          character.pred
        end

        def self.decrypt_text(text)
          text.chars.map(&.pred).join
        end
      end
    SOLUTION
  end

  def test_does_not_reuse_first_letter
    expected = [
      ["crystal.general.reuse (informative)", { concept: "function", item_1: "Library.initials", item_2: "Library.first_letter" }]
    ]
    assert_comments expected, <<~'SOLUTION'
      class Library
        def self.first_letter(title)
          title[0]
        end

        def self.initials(first, last)
          "#{first[0]}.#{last[0]}"
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      class Library
        def self.first_letter(title)
          title[0]
        end

        def self.initials(first, last)
          "#{first_letter(first)}.#{first_letter(last)}"
        end

        def self.decrypt_character(character)
          character.pred
        end

        def self.decrypt_text(text)
          text.chars.map { |c| decrypt_character(c) }.join
        end
      end
    SOLUTION
  end
end
