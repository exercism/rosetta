defmodule RemoteControlCar do
  def new, do: new("none")
  def new(nickname), do: %RemoteControlCar{nickname: nickname}
end
