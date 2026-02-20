defmodule CounterApp.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do

    CounterApp.CounterSupervisor.start_link([])
  end
end
