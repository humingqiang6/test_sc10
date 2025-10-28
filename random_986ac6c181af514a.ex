# This file was generated at compile time
# Compile time: #{compile_time_str}
# Module: #{unquote(module_name)}
# File: #{unquote(source_file)}

defmodule GeneratedInfo do
  def compile_time, do: unquote(escaped_compile_time)
  def source_file, do: unquote(source_file)
  def module_name, do: unquote(module_name)
end
