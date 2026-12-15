require "test_helper"

class ElixirNewPassportAnalysisTest < RosettaTest
  track "elixir"
  exercise "new-passport"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule NewPassport do
        def get_new_passport(now, birthday, form) do
          with {:ok, timestamp} <- enter_building(now),
               {:ok, checksum} <- stamp_form(timestamp, form) do
            {:ok, {timestamp, checksum, birthday}}
          else
            {:error, message} -> {:error, message}
          end
        end
      end
    SOLUTION
  end

  def test_no_with
    assert_comments ["elixir.new-passport.use_with (essential)"], <<~SOLUTION
      defmodule NewPassport do
        def get_new_passport(now, _, _), do: enter_building(now)
      end
    SOLUTION
  end

  def test_with_without_else
    assert_comments ["elixir.new-passport.use_with_else (essential)"], <<~SOLUTION
      defmodule NewPassport do
        def get_new_passport(now, _, form) do
          with {:ok, timestamp} <- enter_building(now) do
            stamp_form(timestamp, form)
          end
        end
      end
    SOLUTION
  end
end
