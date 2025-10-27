# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时捕获和保存编译信息。

## 功能

- 在编译时捕获各种信息（文件名、模块名、函数名、时间戳等）
- 将信息打印到控制台
- 将信息保存到随机命名的.ex文件中

## 宏定义

宏定义在 `compiler_info_macro.ex` 文件中，包含以下功能：

1. 生成包含时间戳和随机数的唯一文件名
2. 收集编译时信息：
   - 源文件路径
   - 当前模块
   - 当前函数
   - 时间戳
   - 节点信息
   - Elixir版本
   - OTP版本
3. 将信息写入随机命名的.ex文件
4. 在编译时打印信息到控制台

## 使用方法

1. 确保已安装Elixir
2. 编译文件：`elixir -c compiler_info_macro.ex`
3. 宏将在编译时执行并生成随机命名的.ex文件

## 文件说明

- `compiler_info_macro.ex` - 包含宏定义和示例用法的Elixir文件
- 随机命名的.ex文件（如 `compile_info_1234567890_123456.ex`）- 编译时生成的包含编译信息的文件

## 编译信息格式

生成的文件将包含以下格式的信息：

```elixir
# Compile-time Information
# Generated at: 2023-01-01T00:00:00Z

%{
  file: "/path/to/source/file.ex",
  module: TestModule,
  function: {:test_function, 0},
  timestamp: 1234567890,
  node: :nonode@nohost,
  elixir_version: "1.14.0",
  otp_version: "25.0"
}
```