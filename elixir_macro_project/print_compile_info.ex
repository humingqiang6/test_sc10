defmodule PrintCompileInfo do
  @moduledoc """
  模块包含一个宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 生成随机文件名
    random_filename = generate_random_filename()
    
    # 获取编译时信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      message: message,
      timestamp: DateTime.utc_now() |> DateTime.to_string()
    }
    
    # 将信息保存到随机命名的文件中
    save_compile_info_to_file(random_filename, compile_info)
    
    # 在编译时打印信息
    IO.puts("Compile-time info: #{inspect(compile_info)}")
    
    quote do
      IO.puts("Runtime: #{unquote(message)}")
    end
  end

  defp generate_random_filename do
    # 生成随机字符串作为文件名
    random_string = 
      :crypto.strong_rand_bytes(10)
      |> Base.encode16(case: :lower)
    
    "/workspace/elixir_macro_project/compile_info_#{random_string}.ex"
  end

  defp save_compile_info_to_file(filename, compile_info) do
    content = """
    # 编译时信息保存文件
    # 生成时间: #{compile_info.timestamp}
    
    %{
      file: #{inspect(compile_info.file)},
      line: #{inspect(compile_info.line)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      message: #{inspect(compile_info.message)}
    }
    """
    
    File.write!(filename, content)
    IO.puts("已将编译时信息保存到文件: #{filename}")
  end
end

# 使用示例
defmodule TestModule do
  require PrintCompileInfo
  
  PrintCompileInfo.print_compile_info("这是一个测试消息")
  
  def test_function do
    IO.puts("这是测试函数")
  end
end