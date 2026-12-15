defmodule Lasagna do

  @minutes_per_layer 2

  @spec expected_minutes_in_oven() :: pos_integer()
  def expected_minutes_in_oven, do: 40

  @spec remaining_minutes_in_oven(non_neg_integer()) :: integer()
  def remaining_minutes_in_oven(minutes) do
    expected_minutes_in_oven() - minutes
  end

  @spec preparation_time_in_minutes(pos_integer()) :: pos_integer()
  def preparation_time_in_minutes(layers), do: layers * @minutes_per_layer
