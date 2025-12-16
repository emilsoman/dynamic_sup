defmodule Mix.Tasks.Compile.Nif do
  use Mix.Task

  @shortdoc "Compiles the NIF library"

  @impl Mix.Task
  def run(_args) do
    if File.exists?("c_src/wait_nif.c") do
      File.mkdir_p!("priv")

      erl_include = Path.join([:code.root_dir(), "usr", "include"])

      # Determine extension and flags based on OS
      {ext, flags} = case :os.type() do
        {:unix, :darwin} -> {"dylib", "-dynamiclib -undefined dynamic_lookup"}
        {:unix, _} -> {"so", "-shared -fPIC"}
        {:win32, _} -> {"dll", "-shared"}
      end

      output_file = "priv/wait_nif.#{ext}"
      cmd = "gcc #{flags} -o #{output_file} c_src/wait_nif.c -I#{erl_include}"

      case System.cmd("sh", ["-c", cmd], stderr_to_stdout: true) do
        {_output, 0} ->
          Mix.shell().info("Compiled NIF successfully")
        {output, status} ->
          Mix.shell().error("Failed to compile NIF: #{output}")
          Mix.raise("NIF compilation failed with status #{status}")
      end
    end
  end
end
