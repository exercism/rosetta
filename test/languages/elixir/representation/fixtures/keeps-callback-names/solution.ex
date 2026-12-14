defmodule Shape do
  @callback area(shape :: term) :: number
  @macrocallback sides(shape :: term) :: Macro.t()
  @optional_callbacks sides: 1
end
