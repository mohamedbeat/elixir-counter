defmodule CounterApp.Counter do
  use Agent

  # Client API

  def start_link(initial_value) do
    Agent.start_link(fn -> initial_value end, name: __MODULE__)
  end

  def get do
    Agent.get(__MODULE__, & &1)
  end

  def increment do
    Agent.update(__MODULE__, &(&1 + 1))
  end

  def decrement do
    Agent.update(__MODULE__, &(&1 - 1))
  end

  def reset do
    Agent.update(__MODULE__, fn _ -> 0 end)
  end
end
