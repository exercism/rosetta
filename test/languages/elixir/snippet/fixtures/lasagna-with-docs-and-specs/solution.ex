defmodule Lasagna do
  @moduledoc """
  Functions for cooking Lucian's lasagna.

  Every time is in minutes.
  """

  @minutes_per_layer 2

  @doc "The number of minutes the lasagna should be in the oven."
  @spec expected_minutes_in_oven() :: pos_integer()
  def expected_minutes_in_oven, do: 40

  @doc """
  The minutes left in the oven, given the minutes it has already been in.
  """
  @spec remaining_minutes_in_oven(non_neg_integer()) :: integer()
  def remaining_minutes_in_oven(minutes) do
    expected_minutes_in_oven() - minutes
  end


  @doc ~S"""
  The minutes needed to prepare the layers.
  """
  @spec preparation_time_in_minutes(pos_integer()) :: pos_integer()
  def preparation_time_in_minutes(layers), do: layers * @minutes_per_layer

  @doc false
  def total_time_in_minutes(layers, minutes) do
    preparation_time_in_minutes(layers) + minutes
  end

  def alarm, do: "Ding!"
end
