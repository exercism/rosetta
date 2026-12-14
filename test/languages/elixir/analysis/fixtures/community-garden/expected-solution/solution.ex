defmodule CommunityGarden do
  def register(pid, name), do: Agent.get_and_update(pid, &add(&1, name))
end
