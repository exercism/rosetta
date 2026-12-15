require "test_helper"

class CrystalWeighingMachineAnalysisTest < RosettaTest
  track "crystal"
  exercise "weighing-machine"

  def test_allows_macros_with_types_and_defaults
    assert_comments [], <<~SOLUTION
      class WeighingMachine
        getter precision : Int32 = 0
        setter metric : Bool = true
        property weight : Float64 = 0.0
      end
    SOLUTION
  end

  def test_allows_macros_without_types
    assert_comments [], <<~SOLUTION
      class WeighingMachine
        getter precision
        setter metric
        property weight
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class WeighingMachine
        getter precision : Int32
        setter metric : Bool = true
        property weight = 0.0
      end
    SOLUTION
  end

  def test_writes_getter_by_hand
    assert_comments [["crystal.weighing-machine.missing_method (essential)", { method_name: "getter" }]], <<~SOLUTION
      class WeighingMachine
        def precision
          @precision
        end

        setter metric
        property weight : Float64
      end
    SOLUTION
  end

  def test_writes_property_by_hand
    assert_comments [["crystal.weighing-machine.missing_method (essential)", { method_name: "property" }]], <<~SOLUTION
      class WeighingMachine
        getter precision
        setter metric
        getter weight
        setter weight
      end
    SOLUTION
  end

  def test_writes_setter_by_hand
    assert_comments [["crystal.weighing-machine.missing_method (essential)", { method_name: "setter" }]], <<~SOLUTION
      class WeighingMachine
        getter precision

        def metric=(@metric)
        end

        property weight
      end
    SOLUTION
  end
end
