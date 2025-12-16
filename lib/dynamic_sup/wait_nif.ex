defmodule DynamicSup.WaitNif do
  @moduledoc """
  NIF that waits for 10 seconds and returns.
  """

  @on_load :load_nif

  def load_nif do
    priv = priv_dir()
    # Pass base name without extension - Erlang will add .so/.dylib/.dll automatically
    # On macOS, we create a symlink from .so to .dylib
    base_path = Path.join(priv, "wait_nif")

    # Convert to absolute path and charlist
    abs_path = Path.expand(base_path)
    charlist_path = to_charlist(abs_path)

    :erlang.load_nif(charlist_path, 0)
  end

  defp priv_dir do
    case :code.priv_dir(:dynamic_sup) do
      {:error, :bad_name} ->
        # In development, use the project root
        Path.join([__DIR__, "..", "..", "priv"])

      path ->
        path
    end
  end

  def wait_10_seconds do
    raise "NIF wait_10_seconds/0 not implemented"
  end
end
