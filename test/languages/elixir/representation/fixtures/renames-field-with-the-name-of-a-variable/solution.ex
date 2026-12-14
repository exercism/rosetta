def tick(clock) do
  minute = clock.minute + 1
  %{clock | minute: minute}
end
