defmodule CompilerInfoMacro do
  defmacro print_compile_time_info do
    # 获取当前时间戳作为编译时信息
    compile_time = DateTime.utc_now()
    file_name = generate_random_filename()
    
    # 使用Macro.escape来正确处理DateTime结构
    escaped_compile_time = Macro.escape(compile_time)
    module_name = __CALLER__.module
    source_file = __ENV__.file
    compile_time_str = DateTime.to_string(compile_time)
    
    quote do
      # 打印编译时信息
      IO.puts("Compiling at: #{unquote(compile_time_str)}")
      IO.puts("Random file name: #{unquote(file_name)}")
      
      # 创建包含编译信息的随机命名文件
      info_content = 
        "# This file was generated at compile time\n" <>
        "# Compile time: #{unquote(compile_time_str)}\n" <>
        "# Module: #{inspect(unquote(module_name))}\n" <>
        "# File: #{inspect(unquote(source_file))}\n" <>
        "\n" <>
        "defmodule GeneratedInfo do\n" <>
        "  def compile_time, do: #{inspect(unquote(escaped_compile_time))}\n" <>
        "  def source_file, do: #{inspect(unquote(source_file))}\n" <>
        "  def module_name, do: #{inspect(unquote(module_name))}\n" <>
        "end\n"
      
      # 写入随机命名的文件
      File.write!(unquote(file_name), info_content)
      IO.puts("Saved compile-time info to: #{unquote(file_name)}")
    end
  end
  
  defp generate_random_filename do
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    "random_#{random_suffix}.ex"
  end
end

# 使用示例
defmodule ExampleModule do
  require CompilerInfoMacro
  
  # 使用宏来打印编译时信息并保存到随机命名的.ex文件
  CompilerInfoMacro.print_compile_time_info()
  
  def hello do
    "Hello from ExampleModule"
  end
end