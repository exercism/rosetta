require "test_helper"

class CrystalSieveAnalysisTest < RosettaTest
  track "crystal"
  exercise "sieve"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      module Primes
        def self.sieve(limit)
          marks = Array.new(limit + 1, true)
          (2..limit).step(2) { |i| marks[i] = false }
          marks
        end
      end
    SOLUTION
  end

  def test_uses_division
    assert_comments ["crystal.sieve.do_not_use_div_rem (essential)"], <<~SOLUTION
      module Primes
        def self.sieve(limit)
          limit / 2
        end
      end
    SOLUTION
  end

  def test_uses_floor_division
    assert_comments ["crystal.sieve.do_not_use_div_rem (essential)"], <<~SOLUTION
      module Primes
        def self.sieve(limit)
          limit // 2
        end
      end
    SOLUTION
  end

  def test_uses_modulo
    assert_comments ["crystal.sieve.do_not_use_div_rem (essential)"], <<~SOLUTION
      module Primes
        def self.sieve(limit)
          (2..limit).select { |i| (2...i).none? { |d| i % d == 0 } }
        end
      end
    SOLUTION
  end
end
