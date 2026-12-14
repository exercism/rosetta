defmodule Greeter do
  def greet(name) do
    unless name do
      "Hello!"
    else
      "Hello, #{name}!"
    end
  end
end
