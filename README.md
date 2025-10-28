# Elixir 编译时信息宏

这个项目演示了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能说明

`CompileTimeInfo.print_and_save_compile_info/1` 宏具有以下功能：

1. 在编译时打印当前上下文的信息（文件、行号、模块、函数等）
2. 将编译时信息保存到随机命名的.ex文件中
3. 随机文件名基于时间戳和随机数生成，确保唯一性

## 宏的特性

- **编译时执行**：宏在编译期间执行，而不是运行时
- **上下文感知**：能够获取调用位置的上下文信息
- **文件生成**：将信息保存到随机命名的文件中
- **信息完整**：包括文件名、行号、模块、函数、消息和时间戳

## 使用方法

```elixir
defmodule ExampleModule do
  require CompileTimeInfo

  # 在模块级别使用宏
  CompileTimeInfo.print_and_save_compile_info("模块级别的编译信息")

  def example_function do
    # 在函数内部使用宏
    CompileTimeInfo.print_and_save_compile_info("函数内部的编译信息")
    "这是一个示例函数"
  end
end
```

## 生成的文件格式

每个生成的文件包含：

- 注释头部，显示生成时间
- 包含所有编译时信息的Elixir映射

示例内容：
```elixir
# 编译时信息保存文件
# 生成时间: 2025-10-28 16:23:00.761018Z

%{
  file: "/workspace/simple_example.ex",
  line: 65,
  module: ExampleModule,
  function: {:example_function, 0},
  message: "函数内部的编译信息",
  timestamp: "2025-10-28 16:23:00.761035Z"
}
```

## 技术细节

- 使用 `__CALLER__` 获取调用上下文信息
- 使用 `System.system_time(:second)` 和 `:rand.uniform(10000)` 生成唯一文件名
- 使用 `File.write/2` 将信息保存到文件
- 使用 `quote` 和 `unquote` 进行代码生成