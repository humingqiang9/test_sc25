# Elixir 编译时信息宏

这个项目定义了一个名为 `print_compilation_info` 的 Elixir 宏，它具有以下功能：

## 功能

1. **打印编译时信息**：在编译期间打印模块、函数、文件、行号、时间戳等信息
2. **保存到随机命名的文件**：将编译时信息保存到一个随机命名的 `.ex` 文件中

## 宏功能详情

`print_compilation_info(message)` 宏会收集以下信息：

- 传入的消息
- 当前模块名称
- 当前函数信息
- 文件路径
- 行号
- 时间戳
- 节点信息
- Elixir 版本
- OTP 版本

## 使用方法

```elixir
defmodule MyModule do
  import CompilerInfoMacro

  def my_function do
    print_compilation_info("This is my compilation message")
    # 你的代码
  end
end
```

## 输出

宏会在编译时打印信息到控制台，并生成一个格式为 `compilation_info_[随机字符].ex` 的文件，内容如下：

```elixir
# Compilation Info File
# Generated at: 2025-10-28T13:08:10.914870Z

%{
  message: "This is my compilation message",
  module: MyModule,
  function: {:my_function, 0},
  file: "/path/to/file.ex",
  line: 5,
  timestamp: "2025-10-28T13:08:10.914870Z",
  node: :nonode@nohost,
  elixir_version: "1.14.0",
  otp_version: "25"
}
```

## 文件

- `compiler_info_macro.ex` - 定义宏的文件
- `test_macro.ex` - 测试宏的示例
- `demo.exs` - 演示宏使用的脚本
- `compilation_info_*.ex` - 生成的随机命名文件

## 实现细节

宏使用了 Elixir 的 `__CALLER__` 机制来获取编译时上下文信息，并使用 `:crypto.strong_rand_bytes/1` 生成随机文件名后缀。