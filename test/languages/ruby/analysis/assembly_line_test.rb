require "test_helper"

class RubyAssemblyLineAnalysisTest < RosettaTest
  track "ruby"
  exercise "assembly-line"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class AssemblyLine
        CARS_PER_HOUR = 221

        def initialize(speed)
          @speed = speed
        end

        def production_rate_per_hour
          @speed * CARS_PER_HOUR
        end

        def working_items_per_minute
          (production_rate_per_hour / 60).to_i
        end
      end
    SOLUTION
  end

  def test_repeats_the_production_rate
    expected = [
      ["ruby.general.reuse_method (actionable)", { method: "working_items_per_minute", helper: "production_rate_per_hour" }]
    ]
    assert_comments expected, <<~SOLUTION
      class AssemblyLine
        CARS_PER_HOUR = 221

        def initialize(speed)
          @speed = speed
        end

        def production_rate_per_hour
          @speed * CARS_PER_HOUR
        end

        def working_items_per_minute
          (@speed * CARS_PER_HOUR / 60).to_i
        end
      end
    SOLUTION
  end

  def test_uses_a_number_and_repeats_the_production_rate
    expected = [
      ["ruby.general.reuse_method (actionable)", { method: "working_items_per_minute", helper: "production_rate_per_hour" }],
      ["ruby.general.magic_number (actionable)", { number: 221 }]
    ]
    assert_comments expected, <<~SOLUTION
      class AssemblyLine
        def initialize(speed)
          @speed = speed
        end

        def production_rate_per_hour
          @speed * CARS_PER_HOUR
        end

        def working_items_per_minute
          (@speed * 221 / 60).floor
        end
      end
    SOLUTION
  end

  def test_uses_a_number_for_the_cars_per_hour
    assert_comments [["ruby.general.magic_number (actionable)", { number: 221 }]], <<~SOLUTION
      class AssemblyLine
        def initialize(speed)
          @speed = speed
        end

        def production_rate_per_hour
          @speed * 221
        end
      end
    SOLUTION
  end

  def test_uses_a_number_in_the_minute_rate
    assert_comments [["ruby.general.magic_number (actionable)", { number: 221 }]], <<~SOLUTION
      class AssemblyLine
        def initialize(speed)
          @speed = speed
        end

        def production_rate_per_hour
          @speed * CARS_PER_HOUR
        end

        def working_items_per_minute
          (production_rate_per_hour / 60 * 221).to_i
        end
      end
    SOLUTION
  end
end
