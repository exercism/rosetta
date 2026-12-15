require "test_helper"

class RubyGeneralAnalysisTest < RosettaTest
  track "ruby"

  def test_allows_a_module_beside_the_class
    assert_comments [], <<~SOLUTION
      module Prices
      end

      class Shop
        def total(prices)
          prices.sum
        end
      end
    SOLUTION
  end

  def test_allows_comment_that_mentions_raise
    assert_comments [], <<~SOLUTION
      class Shop
        def total(prices)
          # This will never raise an error
          prices.sum
        end
      end
    SOLUTION
  end

  def test_allows_early_return
    assert_comments [], <<~SOLUTION
      class Shop
        def total(prices)
          return 0 if prices.empty?

          prices.sum
        end
      end
    SOLUTION
  end

  def test_allows_require_relative
    assert_comments [], <<~SOLUTION
      require_relative "prices"

      class Shop
        def total(prices)
          prices.sum
        end
      end
    SOLUTION
  end

  def test_allows_require
    assert_comments [], <<~SOLUTION
      require "set"

      class Shop
        def total(prices)
          prices.to_set.sum
        end
      end
    SOLUTION
  end

  def test_allows_self_before_a_setter
    assert_comments [], <<~SOLUTION
      class Shop
        def reset(prices)
          self.prices = prices
        end
      end
    SOLUTION
  end

  def test_allows_self_class
    assert_comments [], <<~SOLUTION
      class Shop
        def kind
          self.class.name
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Shop
        def total(prices)
          prices.sum
        end
      end
    SOLUTION
  end

  def test_leaves_in_code_below_the_class
    assert_comments ["ruby.general.leftover_scaffolding (actionable)"], <<~SOLUTION
      class Shop
        def total(prices)
          prices.sum
        end
      end

      puts Shop.new.total([1, 2])
    SOLUTION
  end

  def test_leaves_in_debug_call
    assert_comments ["ruby.general.leftover_scaffolding (actionable)"], <<~SOLUTION
      class Shop
        def total(prices)
          debug prices
          prices.sum
        end
      end
    SOLUTION
  end

  def test_leaves_in_raise_comment
    assert_comments ["ruby.general.leftover_scaffolding (actionable)"], <<~SOLUTION
      class Shop
        def total(prices)
          # raise "Please implement the Shop#total method"
          prices.sum
        end
      end
    SOLUTION
  end

  def test_uses_explicit_return_in_a_singleton_method
    assert_comments ["ruby.general.explicit_return (actionable)"], <<~SOLUTION
      class Shop
        def self.total(prices)
          return prices.sum
        end
      end
    SOLUTION
  end

  def test_uses_explicit_return_in_each_branch
    assert_comments ["ruby.general.explicit_return (actionable)"], <<~SOLUTION
      class Shop
        def total(prices)
          if prices.empty?
            return 0
          else
            return prices.sum
          end
        end
      end
    SOLUTION
  end

  def test_uses_explicit_return_in_each_case
    assert_comments ["ruby.general.explicit_return (actionable)"], <<~SOLUTION
      class Shop
        def total(prices)
          case prices.size
          when 0
            return 0
          else
            return prices.sum
          end
        end
      end
    SOLUTION
  end

  def test_uses_explicit_return
    assert_comments ["ruby.general.explicit_return (actionable)"], <<~SOLUTION
      class Shop
        def total(prices)
          return prices.sum
        end
      end
    SOLUTION
  end

  def test_uses_self_before_a_method_call_without_brackets
    assert_comments ["ruby.general.self_before_method_call (informative)"], <<~SOLUTION
      class Shop
        def total(prices)
          self.subtotal
        end

        def subtotal
          1
        end
      end
    SOLUTION
  end

  def test_uses_self_before_a_method_call
    assert_comments ["ruby.general.self_before_method_call (informative)"], <<~SOLUTION
      class Shop
        def total(prices)
          self.subtotal(prices)
        end

        def subtotal(prices)
          prices.sum
        end
      end
    SOLUTION
  end
end
