require "test_helper"

class RubyHighScoresAnalysisTest < RosettaTest
  track "ruby"
  exercise "high-scores"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class HighScores
        attr_reader :scores

        def initialize(scores)
          @scores = scores
        end

        def latest
          scores.last
        end
      end
    SOLUTION
  end

  def test_indents_with_four_spaces_and_uses_attr_accessor
    assert_comments ["ruby.general.incorrect_indentation (actionable)"], <<~SOLUTION
      class HighScores
          attr_accessor :scores

          def initialize(scores)
              @scores = scores
          end
      end
    SOLUTION
  end

  def test_indents_with_tabs
    assert_comments ["ruby.general.incorrect_indentation (actionable)"], <<~SOLUTION
      class HighScores
      	attr_reader :scores

      	def initialize(scores)
      		@scores = scores
      	end
      end
    SOLUTION
  end

  def test_indents_with_three_spaces_and_writes_scores_by_hand
    assert_comments ["ruby.general.incorrect_indentation (actionable)", "ruby.high-scores.attr_reader (actionable)"], <<~SOLUTION
      class HighScores
         def initialize(scores)
            @scores = scores
         end

         def scores
            @scores
         end
      end
    SOLUTION
  end

  def test_indents_with_three_spaces
    assert_comments ["ruby.general.incorrect_indentation (actionable)"], <<~SOLUTION
      class HighScores
         attr_reader :scores

         def initialize(scores)
            @scores = scores
         end
      end
    SOLUTION
  end

  def test_writes_scores_as_an_endless_method
    assert_comments ["ruby.high-scores.attr_reader (actionable)"], <<~SOLUTION
      class HighScores
        def initialize(scores)
          @scores = scores
        end

        def scores = @scores
      end
    SOLUTION
  end

  def test_writes_scores_by_hand_in_another_class_shape
    assert_comments ["ruby.high-scores.attr_reader (actionable)"], <<~SOLUTION
      class HighScores
        def scores
          @scores
        end

        def latest = scores[-1]
      end
    SOLUTION
  end

  def test_writes_scores_by_hand
    assert_comments ["ruby.high-scores.attr_reader (actionable)"], <<~SOLUTION
      class HighScores
        def initialize(scores)
          @scores = scores
        end

        def scores
          @scores
        end
      end
    SOLUTION
  end
end
