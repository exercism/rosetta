defmodule Counter do
  @behaviour Shape
  @compile {:inline, area: 1}
  @dialyzer {:nowarn_function, area: 1}

  @impl true
  @deprecated "Use size/1"
  def area(size), do: size
end
