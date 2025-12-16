defmodule DynamicSup.Worker do
  @moduledoc """
  A GenServer that prints, sleeps, and loops.
  """
  use GenServer

  def start_link(_opts) do
    GenServer.start_link(__MODULE__, :ok, [])
  end

  @impl true
  def init(:ok) do
    Process.flag(:trap_exit, true)
    Process.send_after(self(), :loop, 1000)
    {:ok, %{}}
  end

  @impl true
  def handle_info(:loop, state) do
    IO.puts("Worker #{inspect(self())} is running")

    DynamicSup.WaitNif.wait_10_seconds()
    Process.send_after(self(), :loop, 1000)
    {:noreply, state}
  end

  @impl true
  def handle_info({:EXIT, _from, reason}, state) do
    require Logger
    Logger.info("Worker #{inspect(self())} received EXIT signal with reason: #{inspect(reason)}")
    {:noreply, state}
  end

  @impl true
  def terminate(reason, _state) do
    require Logger
    Logger.info("Worker #{inspect(self())} is terminating. Reason: #{inspect(reason)}")
    :ok
  end
end
