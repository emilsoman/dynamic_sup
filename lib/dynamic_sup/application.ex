defmodule DynamicSup.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application
  require Logger

  @impl true
  def start(_type, _args) do
    IO.puts(System.pid())

    children = [
      {DynamicSupervisor, name: MyDynamicSupervisor, strategy: :one_for_one}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: DynamicSup.Supervisor]

    case Supervisor.start_link(children, opts) do
      {:ok, pid} ->
        # Start two workers in the dynamic supervisor
        DynamicSupervisor.start_child(MyDynamicSupervisor, worker_spec())
        DynamicSupervisor.start_child(MyDynamicSupervisor, worker_spec())

        {:ok, pid}

      error ->
        error
    end
  end

  @impl true
  def prep_stop(_state) do
    timestamp = DateTime.utc_now() |> DateTime.to_unix(:millisecond)
    Logger.info("Pre-stop hook called - #{timestamp}")
    timestamp
  end

  @impl true
  def stop(state) do
    timestamp = DateTime.utc_now() |> DateTime.to_unix(:millisecond)
    Logger.info("Stop hook called - #{timestamp}")
    IO.inspect(timestamp - state, label: "timestamp - state")
  end

  defp worker_spec do
    %{
      id: DynamicSup.Worker,
      start: {DynamicSup.Worker, :start_link, [nil]},
      shutdown: 1000
    }
  end
end
