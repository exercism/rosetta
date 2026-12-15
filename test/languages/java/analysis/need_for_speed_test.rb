require "test_helper"

class JavaNeedForSpeedAnalysisTest < RosettaTest
  track "java"
  exercise "need-for-speed"

  def test_allows_a_loop_in_another_method
    assert_comments [], <<~SOLUTION
      class NeedForSpeed {
          void drive() {
              while (!batteryDrained()) {
                  distanceDriven += speed;
              }
          }
      }
    SOLUTION
  end

  def test_allows_an_if_in_another_method
    assert_comments [], <<~SOLUTION
      class NeedForSpeed {
          void drive() {
              if (!batteryDrained()) {
                  distanceDriven += speed;
              }
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class NeedForSpeed {
          boolean batteryDrained() {
              return battery < batteryDrain;
          }
      }

      class RaceTrack {
          boolean canFinishRace(NeedForSpeed car) {
              return car.distancePerCharge() >= distance;
          }
      }
    SOLUTION
  end

  def test_uses_do_while_in_can_finish_race
    assert_comments ["java.need-for-speed.avoid_loops (actionable)"], <<~SOLUTION
      class RaceTrack {
          boolean canFinishRace(NeedForSpeed car) {
              do {
                  car.drive();
              } while (!car.batteryDrained());
              return car.distanceDriven() >= distance;
          }
      }
    SOLUTION
  end

  def test_uses_for_each_in_can_finish_race
    assert_comments ["java.need-for-speed.avoid_loops (actionable)"], <<~SOLUTION
      class RaceTrack {
          boolean canFinishRace(NeedForSpeed car) {
              for (int step : steps) {
                  car.drive();
              }
              return car.distanceDriven() >= distance;
          }
      }
    SOLUTION
  end

  def test_uses_for_in_can_finish_race
    assert_comments ["java.need-for-speed.avoid_loops (actionable)"], <<~SOLUTION
      class RaceTrack {
          boolean canFinishRace(NeedForSpeed car) {
              for (int step = 0; step < steps; step++) {
                  car.drive();
              }
              return car.distanceDriven() >= distance;
          }
      }
    SOLUTION
  end

  def test_uses_if_in_battery_drained
    assert_comments ["java.need-for-speed.avoid_conditional_logic (actionable)"], <<~SOLUTION
      class NeedForSpeed {
          boolean batteryDrained() {
              if (battery < batteryDrain) {
                  return true;
              }
              return false;
          }
      }
    SOLUTION
  end

  def test_uses_ternary_in_battery_drained
    assert_comments ["java.need-for-speed.avoid_conditional_logic (actionable)"], <<~SOLUTION
      class NeedForSpeed {
          boolean batteryDrained() {
              return battery < batteryDrain ? true : false;
          }
      }
    SOLUTION
  end

  def test_uses_while_in_can_finish_race
    assert_comments ["java.need-for-speed.avoid_loops (actionable)"], <<~SOLUTION
      class RaceTrack {
          boolean canFinishRace(NeedForSpeed car) {
              while (!car.batteryDrained()) {
                  car.drive();
              }
              return car.distanceDriven() >= distance;
          }
      }
    SOLUTION
  end
end
