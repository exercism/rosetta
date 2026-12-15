require "test_helper"

class ElixirRemoteControlCarAnalysisTest < RosettaTest
  track "elixir"
  exercise "remote-control-car"

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      defmodule RemoteControlCar do
        def new(nickname \\ "none"), do: %RemoteControlCar{nickname: nickname}
      end
    SOLUTION
  end

  def test_no_default_argument
    assert_comments ["elixir.remote-control-car.use_default_argument (actionable)"], <<~SOLUTION
      defmodule RemoteControlCar do
        def new, do: new("none")
        def new(nickname), do: %RemoteControlCar{nickname: nickname}
      end
    SOLUTION
  end
end
