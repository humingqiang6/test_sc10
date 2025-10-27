defmodule CompilerInfo do
  defmacro print_and_save_compile_info do
    # 获取当前时间戳
    timestamp = System.system_time(:second)
    # 生成随机文件名
    random_suffix = :rand.uniform(1000000) |> Integer.to_string()
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 获取编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      timestamp: timestamp,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }
    
    # 将信息写入随机命名的文件
    File.write!(filename, """
    # Compile-time Information
    # Generated at: #{DateTime.utc_now() |> DateTime.to_string()}
    
    %{
      file: #{inspect(compile_info.file)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      timestamp: #{compile_info.timestamp},
      node: #{inspect(compile_info.node)},
      elixir_version: #{inspect(compile_info.elixir_version)},
      otp_version: #{inspect(compile_info.otp_version)}
    }
    """)
    
    # 在编译时打印信息
    IO.puts("Compiled at: #{DateTime.utc_now() |> DateTime.to_string()}")
    IO.puts("Source file: #{compile_info.file}")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("Function: #{inspect(compile_info.function)}")
    IO.puts("Elixir version: #{compile_info.elixir_version}")
    IO.puts("OTP version: #{compile_info.otp_version}")
    IO.puts("Info saved to: #{filename}")
    
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 示例使用
defmodule TestModule do
  import CompilerInfo
  
  def test_function do
    print_and_save_compile_info()
  end
end