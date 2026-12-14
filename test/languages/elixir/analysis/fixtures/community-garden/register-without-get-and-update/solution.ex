defmodule CommunityGarden do
  def register(pid, name) do
    Agent.update(pid, &add(&1, name))
    Agent.get(pid, &hd/1)
  end
end
