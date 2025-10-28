# This file was generated at compile time
# Compile time: #{DateTime.to_string(unquote(escaped_compile_time))}
# Module: #{__MODULE__}
# File: #{__ENV__.file}

defmodule GeneratedInfo do
  def compile_time, do: unquote(escaped_compile_time)
  def source_file, do: #{inspect(__ENV__.file)}
  def module_name, do: #{inspect(__MODULE__)}
end
