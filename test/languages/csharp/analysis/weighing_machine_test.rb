require "test_helper"

class CSharpWeighingMachineAnalysisTest < RosettaTest
  track "csharp"
  exercise "weighing-machine"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      public class WeighingMachine
      {
          private double weight;

          public int Precision { get; }

          public double TareAdjustment { get; set; } = 5.0;
      }
    SOLUTION
  end

  def test_field_that_is_not_private
    assert_comments [["csharp.general.use_private_visibility (actionable)", { name: "weight" }]], <<~SOLUTION
      public class WeighingMachine
      {
          double weight;

          public int Precision { get; }

          public double TareAdjustment { get; set; } = 5.0;
      }
    SOLUTION
  end

  def test_precision_with_a_setter
    assert_comments [["csharp.general.property_use_getter_only (actionable)", { name: "Precision" }]], <<~SOLUTION
      public class WeighingMachine
      {
          private double weight;

          public int Precision { get; set; }

          public double TareAdjustment { get; set; } = 5.0;
      }
    SOLUTION
  end

  def test_property_with_a_body
    assert_comments [["csharp.general.property_is_not_auto_property (actionable)", { name: "TareAdjustment" }]], <<~SOLUTION
      public class WeighingMachine
      {
          private double weight;
          private double tare = 5.0;

          public int Precision { get; }

          public double TareAdjustment
          {
              get => tare;
              set { tare = value; }
          }
      }
    SOLUTION
  end
end
