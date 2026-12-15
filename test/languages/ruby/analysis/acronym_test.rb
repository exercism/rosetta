require "test_helper"

class RubyAcronymAnalysisTest < RosettaTest
  track "ruby"
  exercise "acronym"

  def test_allows_block_that_indexes_the_word
    assert_comments [], <<~SOLUTION
      module Acronym
        def self.abbreviate(phrase)
          phrase.tr("-", " ").split.map { |word| word[0] }.join.upcase
        end
      end
    SOLUTION
  end

  def test_allows_scan
    assert_comments [], <<~'SOLUTION'
      module Acronym
        def self.abbreviate(phrase)
          phrase.scan(/\b\w/).join.upcase
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      module Acronym
        def self.abbreviate(phrase)
          phrase.tr("-", " ").split.map(&:chr).join.upcase
        end
      end
    SOLUTION
  end

  def test_uses_block_that_calls_chr_in_another_chain
    assert_comments ["ruby.acronym.block_syntax.shorthand (informative)"], <<~SOLUTION
      module Acronym
        def self.abbreviate(phrase)
          phrase.scan(/[A-Za-z']+/).map { |word| word.chr }.join.upcase
        end
      end
    SOLUTION
  end

  def test_uses_block_that_calls_chr
    assert_comments ["ruby.acronym.block_syntax.shorthand (informative)"], <<~SOLUTION
      module Acronym
        def self.abbreviate(phrase)
          phrase.tr("-", " ").split.map { |word| word.chr }.join.upcase
        end
      end
    SOLUTION
  end

  def test_uses_block_with_another_variable_name
    assert_comments ["ruby.acronym.block_syntax.shorthand (informative)"], <<~SOLUTION
      module Acronym
        def self.abbreviate(phrase)
          phrase.tr("-", " ").split(" ").map { |w| w.chr }.join.upcase
        end
      end
    SOLUTION
  end
end
