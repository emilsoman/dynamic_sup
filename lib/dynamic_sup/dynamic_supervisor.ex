defmodule DynamicSup.DynamicSupervisor do
  @moduledoc """
  Dynamic supervisor for managing GenServer workers.
  """
  use DynamicSupervisor

  def start_link(init_arg) do
    DynamicSupervisor.start_link(__MODULE__, init_arg, name: __MODULE__)
  end

  @impl true
  def init(_init_arg) do
    DynamicSupervisor.init(strategy: :one_for_one)
  end

  def start_child do
    spec = {DynamicSup.Worker, []}
    DynamicSupervisor.start_child(__MODULE__, spec)
  end
end
