# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

- `print_compile_time_info/1` 宏在编译时捕获以下信息：
  - 消息内容
  - 文件路径
  - 行号
  - 模块名
  - 函数信息
  - 时间戳

## 实现细节

- 使用 `__CALLER__` 获取上下文信息
- 生成随机文件名使用 `:crypto.strong_rand_bytes/1` 和 `Base.encode16/1`
- 将信息保存到以 `compile_info_` 开头的随机命名的 `.ex` 文件中

## 使用方法

```elixir
defmodule ExampleModule do
  import MacroDebug

  def example_function do
    print_compile_time_info("This is a test message")
    :ok
  end
end
```

每次调用宏时，都会：
1. 打印编译时信息到控制台
2. 将相同信息保存到一个新的随机命名文件中

## 示例输出

运行示例后，会生成类似以下格式的文件：

```
Compile-time info:
Message: "First test message"
File: /workspace/example_usage.ex
Line: 63
Module: Elixir.ExampleModule
Function: {:example_function, 0}
Timestamp: 2025-10-29 10:14:03.558424Z
```

## 文件

- `macro_debug.ex` - 定义宏的原始文件
- `example_usage.ex` - 宏的使用示例
- `compile_info_*.ex` - 由宏生成的随机命名文件